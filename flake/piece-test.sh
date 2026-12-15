#!/usr/bin/env bash
# Tests of piece in a scratch repository, which checks.piece runs with piece,
# git, and ly on the PATH, and SERIES set to the series of LilyPond,
# such as 2.24

set -o errexit -o nounset -o pipefail

fail() {
  printf 'FAIL: %s\n' "$*" >&2
  exit 1
}

has() {
  grep --quiet --fixed-strings -- "$2" "$1" || fail "$1 lacks: $2"
}

has_current_version() {
  grep --quiet --extended-regexp "^\\\\version \"${SERIES//./\\.}\\." "$1" ||
    fail "$1 does not declare LilyPond $SERIES"
}

git init --quiet repo
cd repo
git config user.name Test
git config user.email test@example.invalid
git config commit.gpgsign false

# Piece in one file at 2.16, with the property syntax that 2.17 replaced, an
# indentation that ly reformat changes, and no final newline
mkdir --parents ftp/Test/flat
cat >ftp/Test/flat/flat.ly <<'EOF'
\version "2.16.0"
\header { title = "Flat" }
{ \override NoteHead #'color = #red
      c'4 d' e' f' }
EOF
truncate --size=-1 ftp/Test/flat/flat.ly

# Piece of a score and a part, neither named after the piece, which share an
# include without a \version statement and with blank lines at the end, and a
# header
mkdir --parents ftp/Test/multi/multi-lys
printf '\\header { title = "Multi" }\n' >ftp/Test/multi/multi-lys/Mutopia-Header.ly
printf '\\version "2.18.2"\n' >ftp/Test/multi/multi-lys/version.ily
cat >ftp/Test/multi/multi-lys/notes.ily <<'EOF'
notes = { \override NoteHead #'color = #red c'4 d' e' f' }
EOF
printf '\n\n' >>ftp/Test/multi/multi-lys/notes.ily
for name in score part; do
  cat >"ftp/Test/multi/multi-lys/$name.ly" <<'EOF'
\include "version.ily"
\include "notes.ily"
\score { \notes \layout { } }
EOF
done
git add --all
git commit --quiet --message=old

echo '== upgrade of every piece under a directory'
piece upgrade --output="$TMPDIR/upgraded" ftp/Test
has_current_version ftp/Test/flat/flat.ly
has ftp/Test/flat/flat.ly 'NoteHead.color'
cp ftp/Test/flat/flat.ly "$TMPDIR/formatted.ly"
ly -d backup-suffix= --in-place reformat -- "$TMPDIR/formatted.ly"
cmp --silent ftp/Test/flat/flat.ly "$TMPDIR/formatted.ly" || fail 'flat.ly is not formatted'
[[ -z $(tail --bytes=1 ftp/Test/flat/flat.ly) ]] ||
  fail 'flat.ly does not end with a newline'
has_current_version ftp/Test/multi/multi-lys/version.ily
has ftp/Test/multi/multi-lys/notes.ily 'NoteHead.color'
! grep --quiet --fixed-strings '\version' ftp/Test/multi/multi-lys/notes.ily ||
  fail 'notes.ily was given a \version statement'
[[ -n $(tail --lines=1 ftp/Test/multi/multi-lys/notes.ily) ]] ||
  fail 'notes.ily ends with a blank line'
for output in flat/flat multi/score multi/part; do
  [[ -s $TMPDIR/upgraded/Test/$output.pdf ]] || fail "no $output.pdf"
done
for output in notes Mutopia-Header; do
  [[ ! -e $TMPDIR/upgraded/Test/multi/$output.pdf ]] || fail "$output was engraved"
done

echo '== second upgrade, which changes nothing'
git add --all
git commit --quiet --message=upgraded
piece upgrade --output="$TMPDIR/again" ftp/Test/flat ftp/Test/multi/multi-lys/score.ly
git diff --quiet || fail 'the second upgrade changed files'

echo '== changed pieces'
git tag base
printf '%% Comment\n' >>ftp/Test/flat/flat.ly
mkdir --parents ftp/Test/legacy ftp/Test/broken
printf '\\version "2.18.2"\n{ c4 }\n' >ftp/Test/legacy/legacy.ly
printf '\\version "%s.0"\n{ c4 \\undefined }\n' "$SERIES" >ftp/Test/broken/broken.ly
git add --all
git commit --quiet --message=changed
if piece engrave --output="$TMPDIR/changed" --changed base >log 2>&1; then
  cat log
  fail 'a piece that LilyPond cannot engrave passed'
fi
cat log
has log 'engraved ftp/Test/flat'
has log "ftp/Test/legacy: declares LilyPond 2.18.2, not $SERIES, so it is skipped"
has log 'ftp/Test/broken: LilyPond failed'
[[ ! -e $TMPDIR/changed/Test/multi ]] || fail 'an unchanged piece was engraved'

git rm --quiet -r ftp/Test/broken
git commit --quiet --message=fixed
mkdir --parents ftp/Test/new
printf '\\version "%s.0"\n{ c4 }\n' "$SERIES" >ftp/Test/new/new.ly
piece engrave --output="$TMPDIR/fixed" --changed base >log 2>&1 || {
  cat log
  fail 'engraving failed once the broken piece was removed'
}
cat log
has log 'engraved ftp/Test/new'

echo '== nothing changed'
git add --all
git commit --quiet --message=new
piece engrave --output="$TMPDIR/none" --changed=HEAD 2>log
has log 'no piece differs from HEAD'
if piece engrave --output="$TMPDIR/none" --changed=unknown 2>log; then
  fail 'a base that Git does not know passed'
fi
has log 'piece: cannot compare the work tree with unknown'

echo '== pieces that share files through a link'
mkdir --parents ftp/Test/shared/shared-lys ftp/Test/linked
printf '\\version "%s.0"\n{ c4 }\n' "$SERIES" >ftp/Test/shared/shared-lys/shared.ly
printf '\\version "%s.0"\n{ d4 }\n' "$SERIES" >ftp/Test/shared/shared-lys/linked.ly
ln --symbolic ../shared/shared-lys ftp/Test/linked/linked-lys
git add --all
git commit --quiet --message=shared
printf '%% Comment\n' >>ftp/Test/shared/shared-lys/linked.ly
piece engrave --output="$TMPDIR/linked" --changed=HEAD >log 2>&1 || {
  cat log
  fail 'engraving the pieces that share files failed'
}
cat log
has log 'engraved ftp/Test/shared'
has log 'engraved ftp/Test/linked'
piece engrave --output="$TMPDIR/through" ftp/Test/linked/linked-lys/linked.ly >log 2>&1 || {
  cat log
  fail 'engraving a file through a link failed'
}
cat log
has log 'engraved ftp/Test/linked'
! grep --quiet --fixed-strings 'engraved ftp/Test/shared' log ||
  fail 'a file through a link engraved the piece that the link leads to'
git commit --quiet --all --message=linked

echo '== file moved from one piece to another'
mkdir --parents ftp/Test/giver ftp/Test/taker
printf '\\version "%s.0"\n\\include "part.ily"\n{ \\part }\n' "$SERIES" >ftp/Test/giver/giver.ly
printf 'part = { c4 }\n' >ftp/Test/giver/part.ily
printf '\\version "%s.0"\n{ d4 }\n' "$SERIES" >ftp/Test/taker/taker.ly
git add --all
git commit --quiet --message=giver
git mv ftp/Test/giver/part.ily ftp/Test/taker/part.ily
if piece engrave --output="$TMPDIR/moved" --changed=HEAD >log 2>&1; then
  cat log
  fail 'the piece that a file moved out of passed'
fi
cat log
has log 'ftp/Test/giver: LilyPond failed'
has log 'engraved ftp/Test/taker'
git reset --quiet --hard HEAD

echo '== scores that a piece lists'
mkdir --parents ftp/Test/listed/listed-lys/1 ftp/Test/escape/escape-lys
printf '\\version "%s.0"\n{ c4 }\n' "$SERIES" >ftp/Test/listed/listed-lys/1/score.ly
# Last line without a newline
printf '# Comment\n\n1/score.ly listed\n1/score.ly 1/again -dno-point-and-click' >ftp/Test/listed/scores
piece engrave --output="$TMPDIR/listed" ftp/Test/listed
for output in listed 1/again; do
  [[ -s $TMPDIR/listed/Test/listed/$output.pdf ]] || fail "no $output.pdf"
done
[[ ! -e $TMPDIR/listed/Test/listed/1/score.pdf ]] || fail 'score.ly was engraved under its own name'
printf '\\version "%s.0"\n{ c4 }\n' "$SERIES" >ftp/Test/escape/escape-lys/escape.ly
printf 'escape.ly ../escape\n' >ftp/Test/escape/scores
if piece engrave --output="$TMPDIR/listed" ftp/Test/escape 2>log; then
  fail 'a score with an output outside the output directory was engraved'
fi
has log 'the output name must be relative without ..'
rm --recursive -- ftp/Test/escape
git add ftp/Test/listed
git commit --quiet --message=listed
printf '1/score.ly listed\n' >ftp/Test/listed/scores
piece engrave --output="$TMPDIR/rescored" --changed=HEAD >log 2>&1 || {
  cat log
  fail 'engraving a piece whose scores file changed failed'
}
cat log
has log 'engraved ftp/Test/listed'
git commit --quiet --all --message=rescored

echo '== build, with a stand-in for nix that records its arguments'
mkdir --parents ftp/Test/op.1 "$TMPDIR/bin"
printf '\\version "%s.0"\n{ c4 }\n' "$SERIES" >ftp/Test/op.1/op.1.ly
git add --all
git commit --quiet --message=dotted
cat >"$TMPDIR/bin/nix" <<EOF
#!$BASH
printf '%s\\n' "\$*" >>"$TMPDIR/nix.log"
out=\$(mktemp --directory)
touch "\$out/built.pdf"
printf '%s\\n' "\$out"
EOF
chmod +x "$TMPDIR/bin/nix"
PATH=$TMPDIR/bin:$PATH piece build --output="$TMPDIR/built" ftp/Test/flat ftp/Test/op.1
has "$TMPDIR/nix.log" 'build --no-link --print-out-paths --print-build-logs .#ftp.Test.flat'
has "$TMPDIR/nix.log" '.#ftp.Test."op.1"'
[[ -e $TMPDIR/built/Test/op.1/built.pdf ]] || fail 'the result of nix build was not copied'
mkdir --parents ftp/Test/untracked
printf '\\version "%s.0"\n{ c4 }\n' "$SERIES" >ftp/Test/untracked/untracked.ly
if PATH=$TMPDIR/bin:$PATH piece build --output="$TMPDIR/built" ftp/Test/untracked 2>log; then
  fail 'a piece with untracked files was built'
fi
has log 'has files that Git does not track'
