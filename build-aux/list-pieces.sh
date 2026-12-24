#!/usr/bin/env bash
# Usage: list-pieces.sh STAMPDIR [SHARD]
#
# Prints the pieces under ftp/, one path relative to ftp/ per line, and
# writes a stamp file STAMPDIR/PIECE.stamp for each piece.  A stamp lists
# the SHA-256 of every file of the piece, the name that
# catalog/composers.scm gives each composer key in a mutopiacomposer field
# of the piece and that catalog/typesetters.scm gives each typesetter key
# in a mutopiamaintainer field, the LilyPond version, and the hashes of the
# lilypond on the PATH, of the engraving script and the functions that it
# sources, and of catalog/composers.ily, catalog/typesetters.ily, the
# catalog/schema.scm that they load, and catalog/footer.ily, and it is
# rewritten only when that list changes.
# A piece's output depends on its stamp alone, so make rebuilds exactly the
# pieces whose inputs changed, whatever the modification times of the
# sources, which Git sets to the time of the checkout.
#
# SHARD, of the form K/N with 1 <= K <= N, keeps the pieces whose path
# hashes to K among N, to split a full build over N machines.  A piece stays
# in its shard when others are added or removed, so each shard can cache
# its outputs.  Only the stamps of the shard's pieces are written, so the
# stamps and outputs of the shards merge without one shard's stamp being
# newer than another shard's output.
#
# A piece is the directory above a -lys directory, or else the directory of
# a LilyPond file, and its files are the files under its directory.
# Pieces do not nest: the script fails when a piece is under the directory
# of another.  It also fails when the path of a piece has a character
# other than an ASCII letter, a digit, a full stop, an underscore, a
# hyphen, or a slash, which make or the shell would split or misread,
# and when a symbolic link under ftp/ leads nowhere, since
# engrave-piece.sh could not copy its piece.

set -o errexit -o nounset -o pipefail

stampdir=${1:?usage: list-pieces.sh STAMPDIR [SHARD]}
shard=${2:-1/1}
if [[ ! $shard =~ ^([0-9]+)/([0-9]+)$ ]] ||
  ((BASH_REMATCH[1] < 1 || BASH_REMATCH[1] > BASH_REMATCH[2])); then
  printf 'list-pieces: SHARD must be K/N with 1 <= K <= N, not %s\n' "$shard" >&2
  exit 2
fi
here=$(dirname -- "${BASH_SOURCE[0]}")

# Inputs of every piece: LilyPond, the engraving recipe, and the files that
# give each score its composer and typesetters from the catalog and its
# footer
common="lilypond ${LILYPOND_VERSION:?is not set; run the script from make}
${LILYPOND_HASH:?is not set; run the script from make}  lilypond
$(sha256sum <"$here/engrave-piece.sh" | cut --delimiter=' ' --fields=1)  build-aux/engrave-piece.sh
$(sha256sum <"$here/piece-files.sh" | cut --delimiter=' ' --fields=1)  build-aux/piece-files.sh
$(sha256sum -- catalog/composers.ily catalog/typesetters.ily catalog/schema.scm catalog/footer.ily)"

# Name of each composer and typesetter, as lines of composer or
# typesetter, a space, the key, a tab, and the name as
# catalog/composers.scm or catalog/typesetters.scm writes it, which is on
# the line of the key
names() {
  sed --quiet --regexp-extended \
    's/^\((composer|typesetter) ([^ ]+) ("([^"\\]|\\.)*").*/\1 \2\t\3/p' \
    catalog/composers.scm catalog/typesetters.scm
}

# Key of the composer of each mutopiacomposer field and of each typesetter
# of each mutopiamaintainer field under ftp/, which separates them with
# commas, as lines of the file, a tab, composer or typesetter, a space, and
# the key, sorted by file, following symbolic links as find does below
keys() {
  { grep --dereference-recursive --text --only-matching --with-filename \
    --extended-regexp 'mutopia(composer|maintainer)[[:space:]]*=[[:space:]]*"[^"]*"' \
    --include='*.ly' --include='*.ily' --include='*.lyi' -- ftp || true; } |
    awk '
      match($0, /:mutopia(composer|maintainer)/) {
        file = substr($0, 1, RSTART - 1)
        kind = substr($0, RSTART + 8, RLENGTH - 8) == "composer" ? "composer" : "typesetter"
        value = $0
        sub(/"$/, "", value)
        sub(/.*"/, "", value)
        n = split(value, keys, ",")
        for (i = 1; i <= n; i++) {
          gsub(/^[[:space:]]+|[[:space:]]+$/, "", keys[i])
          printf "%s\t%s %s\n", file, kind, keys[i]
        }
      }
    ' |
    LC_ALL=C sort --stable --field-separator=$'\t' --key=1,1
}

# Symbolic links that lead nowhere, which find leaves out below
broken=$(find -L ftp -type l -printf 'list-pieces: symbolic link that leads nowhere: %p\n')
if [[ -n $broken ]]; then
  printf '%s\n' "$broken" >&2
  exit 1
fi

# Hash of every file under ftp/ but hidden files, sorted by path.  find
# follows symbolic links, as the -lys directories of HaydnFJ/O76/op76-n2 to
# op76-n6, which link to that of op76-n1, so that each piece lists the
# files it shares.
find -L ftp -type f ! -name '.*' -print0 |
  LC_ALL=C sort --zero-terminated |
  xargs --null --no-run-if-empty sha256sum |
  LC_ALL=C awk --assign=stampdir="$stampdir" --assign=common="$common" --assign=shard="$shard" '
    # Piece of a file: the directory above its -lys directory, if any, or
    # else its directory
    function piece_of(file, dir) {
      dir = file
      sub(/\/[^\/]*$/, "", dir)
      if (match(dir, /(^|\/)[^\/]*-lys(\/|$)/))
        dir = substr(dir, 1, RSTART - 1)
      sub(/^ftp\/?/, "", dir)
      return dir
    }
    # Shard of a piece, from a hash of its path
    function shard_of(s,   h, i) {
      h = 0
      for (i = 1; i <= length(s); i++)
        h = (h * 31 + ord[substr(s, i, 1)]) % 2147483647
      return h % n + 1
    }
    function flush(piece,   path, old, line, dir) {
      # Pieces of other shards, whose stamps those shards write
      if (shard_of(piece) != k)
        return
      print piece
      path = stampdir "/" piece ".stamp"
      old = ""
      while ((getline line < path) > 0)
        old = old line "\n"
      close(path)
      if (old != body[piece] entries[piece] common "\n") {
        dir = path
        sub(/\/[^\/]*$/, "", dir)
        system("mkdir --parents \047" dir "\047")
        printf "%s%s%s\n", body[piece], entries[piece], common > path
        close(path)
      }
    }
    BEGIN {
      split(shard, s, "/")
      k = s[1]
      n = s[2]
      for (i = 0; i < 256; i++)
        ord[sprintf("%c", i)] = i
    }
    # Name of each composer and typesetter key
    FILENAME == ARGV[1] {
      split($0, f, "\t")
      name[f[1]] = f[2]
      next
    }
    # Composer and typesetter keys of each piece with their names, each
    # once in the order of the files
    FILENAME == ARGV[2] {
      split($0, f, "\t")
      p = piece_of(f[1])
      if (!((p, f[2]) in seen)) {
        seen[p, f[2]] = 1
        entries[p] = entries[p] f[2] " " name[f[2]] "\n"
      }
      next
    }
    # Name with a backslash or a newline, which sha256sum escapes on a
    # line that starts with a backslash
    /^\\/ {
      printf "list-pieces: file name with a backslash or a newline: %s\n", substr($0, 68) > "/dev/stderr"
      failed = 1
      exit 1
    }
    # Hash of each file, kept with the directory of the piece that it would
    # make
    {
      file = substr($0, 67)
      p = piece_of(file)
      # Files outside the composers, such as a README in ftp/
      if (p == "")
        next
      hashes[++nfiles] = $0
      dirs[nfiles] = p
      if (file ~ /\.(ly|ily|lyi)$/)
        pieces[p] = 1
    }
    END {
      if (failed)
        exit 1
      # Paths that make or the shell would split or misread, of any
      # shard
      for (p in pieces)
        if (p !~ /^[A-Za-z0-9._\/-]+$/) {
          printf "list-pieces: path of piece %s with a character other than an ASCII letter, a digit, or one of . _ - /\n", p > "/dev/stderr"
          failed = 1
        }
      if (failed)
        exit 1
      # Files of each piece, which the closest piece above a file that
      # makes none takes, in the order of their paths.  Files above every
      # piece, such as a README beside the pieces of a composer, have none.
      for (i = 1; i <= nfiles; i++) {
        p = dirs[i]
        while (!(p in pieces) && sub(/\/[^\/]*$/, "", p))
          ;
        if (!(p in pieces))
          continue
        if (!(p in body))
          order[++npieces] = p
        body[p] = body[p] hashes[i] "\n"
      }
      for (i = 1; i <= npieces; i++)
        flush(order[i])
      # Pieces under the directory of another, of any shard
      for (p in pieces) {
        dir = p
        while (sub(/\/[^\/]*$/, "", dir))
          if (dir in pieces) {
            printf "list-pieces: piece %s is under the directory of piece %s\n", p, dir > "/dev/stderr"
            failed = 1
          }
      }
      if (failed)
        exit 1
    }
  ' <(names) <(keys) -
