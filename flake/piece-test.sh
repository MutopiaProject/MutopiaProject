# Tests of piece in a scratch repository, which checks.piece runs with piece,
# git, and unix2dos on the PATH, and SERIES set to the series of LilyPond,
# such as 2.24

set -euo pipefail

fail() {
  printf 'FAIL: %s\n' "$*" >&2
  exit 1
}

has() {
  grep -qF -- "$2" "$1" || fail "$1 lacks: $2"
}

has_current_version() {
  grep -qE "^\\\\version \"${SERIES//./\\.}\\." "$1" ||
    fail "$1 does not declare LilyPond $SERIES"
}

git init -q repo
cd repo
git config user.name Test
git config user.email test@example.invalid
git config commit.gpgsign false

# Piece in one file at 2.16, with CRLF line endings and the property syntax
# that 2.17 replaced
mkdir -p ftp/Test/flat
cat >ftp/Test/flat/flat.ly <<'EOF'
\version "2.16.0"
\header { title = "Flat" }
{ \override NoteHead #'color = #red c'4 d' e' f' }
EOF
unix2dos -q ftp/Test/flat/flat.ly

# Piece of a score and a part, neither named after the piece, which share an
# include without a \version statement, and a header that mupub reads
mkdir -p ftp/Test/multi/multi-lys
printf '\\header { title = "Multi" }\n' >ftp/Test/multi/multi-lys/Mutopia-Header.ly
printf '\\version "2.18.2"\n' >ftp/Test/multi/multi-lys/version.ily
cat >ftp/Test/multi/multi-lys/notes.ily <<'EOF'
notes = { \override NoteHead #'color = #red c'4 d' e' f' }
EOF
for name in score part; do
  cat >"ftp/Test/multi/multi-lys/$name.ly" <<'EOF'
\include "version.ily"
\include "notes.ily"
\score { \notes \layout { } }
EOF
done
git add -A
git commit -qm old

echo '== upgrade of every piece under a directory'
piece upgrade -o "$TMPDIR/upgraded" ftp/Test
has_current_version ftp/Test/flat/flat.ly
has ftp/Test/flat/flat.ly 'NoteHead.color'
[[ $(grep -c $'\r$' ftp/Test/flat/flat.ly) -eq $(wc -l <ftp/Test/flat/flat.ly) ]] ||
  fail 'flat.ly lost its CRLF line endings'
has_current_version ftp/Test/multi/multi-lys/version.ily
has ftp/Test/multi/multi-lys/notes.ily 'NoteHead.color'
! grep -qF '\version' ftp/Test/multi/multi-lys/notes.ily ||
  fail 'notes.ily was given a \version statement'
for output in flat/flat multi/score multi/part; do
  [[ -s $TMPDIR/upgraded/Test/$output.pdf ]] || fail "no $output.pdf"
done
for output in notes Mutopia-Header; do
  [[ ! -e $TMPDIR/upgraded/Test/multi/$output.pdf ]] || fail "$output was engraved"
done

echo '== second upgrade, which changes nothing'
git add -A
git commit -qm upgraded
piece upgrade -o "$TMPDIR/again" ftp/Test/flat ftp/Test/multi/multi-lys/score.ly
git diff --quiet || fail 'the second upgrade changed files'

echo '== changed pieces'
git tag base
printf '%% Comment\r\n' >>ftp/Test/flat/flat.ly
mkdir -p ftp/Test/legacy ftp/Test/broken
printf '\\version "2.18.2"\n{ c4 }\n' >ftp/Test/legacy/legacy.ly
printf '\\version "%s.0"\n{ c4 \\undefined }\n' "$SERIES" >ftp/Test/broken/broken.ly
git add -A
git commit -qm changed
if piece engrave -o "$TMPDIR/changed" --changed base >log 2>&1; then
  cat log
  fail 'a piece that LilyPond cannot engrave passed'
fi
cat log
has log 'engraved ftp/Test/flat'
has log "ftp/Test/legacy: declares LilyPond 2.18.2, not $SERIES, so it is skipped"
has log 'ftp/Test/broken: LilyPond failed'
[[ ! -e $TMPDIR/changed/Test/multi ]] || fail 'an unchanged piece was engraved'

git rm -qr ftp/Test/broken
git commit -qm fixed
mkdir -p ftp/Test/new
printf '\\version "%s.0"\n{ c4 }\n' "$SERIES" >ftp/Test/new/new.ly
piece engrave -o "$TMPDIR/fixed" --changed base >log 2>&1 || {
  cat log
  fail 'engraving failed once the broken piece was removed'
}
cat log
has log 'engraved ftp/Test/new'

echo '== nothing changed'
git add -A
git commit -qm new
piece engrave -o "$TMPDIR/none" --changed HEAD 2>log
has log 'no piece differs from HEAD'

echo '== build, with a stand-in for nix that records its arguments'
mkdir -p ftp/Test/op.1 "$TMPDIR/bin"
printf '\\version "%s.0"\n{ c4 }\n' "$SERIES" >ftp/Test/op.1/op.1.ly
git add -A
git commit -qm dotted
cat >"$TMPDIR/bin/nix" <<EOF
#!$BASH
printf '%s\\n' "\$*" >>"$TMPDIR/nix.log"
out=\$(mktemp -d)
touch "\$out/built.pdf"
printf '%s\\n' "\$out"
EOF
chmod +x "$TMPDIR/bin/nix"
PATH=$TMPDIR/bin:$PATH piece build -o "$TMPDIR/built" ftp/Test/flat ftp/Test/op.1
has "$TMPDIR/nix.log" 'build --no-link --print-out-paths --print-build-logs .#ftp.Test.flat'
has "$TMPDIR/nix.log" '.#ftp.Test."op.1"'
[[ -e $TMPDIR/built/Test/op.1/built.pdf ]] || fail 'the result of nix build was not copied'
mkdir -p ftp/Test/untracked
printf '\\version "%s.0"\n{ c4 }\n' "$SERIES" >ftp/Test/untracked/untracked.ly
if PATH=$TMPDIR/bin:$PATH piece build -o "$TMPDIR/built" ftp/Test/untracked 2>log; then
  fail 'a piece with untracked files was built'
fi
has log 'has files that Git does not track'
