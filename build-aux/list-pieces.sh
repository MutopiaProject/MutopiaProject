#!/usr/bin/env bash
# Usage: list-pieces.sh STAMPDIR [SHARD]
#
# Prints the pieces under ftp/, one path relative to ftp/ per line, and
# writes a stamp file STAMPDIR/PIECE.stamp for each piece.  A stamp lists
# the SHA-256 of every file of the piece, the name that
# catalog/composers.scm gives each composer key in a mutopiacomposer field
# of the piece, the LilyPond version, and the hashes of the lilypond on the
# PATH, of the engraving script and the functions that it sources, and of
# catalog/composers.ily, and it is rewritten only when that list changes.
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
# a LilyPond file.

set -o errexit -o nounset -o pipefail

stampdir=${1:?usage: list-pieces.sh STAMPDIR [SHARD]}
shard=${2:-1/1}
if [[ ! $shard =~ ^([0-9]+)/([0-9]+)$ ]] ||
  ((BASH_REMATCH[1] < 1 || BASH_REMATCH[1] > BASH_REMATCH[2])); then
  printf 'list-pieces: SHARD must be K/N with 1 <= K <= N, not %s\n' "$shard" >&2
  exit 2
fi
here=$(dirname -- "${BASH_SOURCE[0]}")

# Inputs of every piece: LilyPond, the engraving recipe, and the file that
# gives each score its composer from the catalog
common="lilypond ${LILYPOND_VERSION:?is not set; run the script from make}
${LILYPOND_HASH:?is not set; run the script from make}  lilypond
$(sha256sum <"$here/engrave-piece.sh" | cut --delimiter=' ' --fields=1)  build-aux/engrave-piece.sh
$(sha256sum <"$here/piece-files.sh" | cut --delimiter=' ' --fields=1)  build-aux/piece-files.sh
$(sha256sum -- catalog/composers.ily)"

# Name of each composer, as lines of the key, a tab, and the name as
# catalog/composers.scm writes it, which is on the line of the key
names() {
  sed --quiet --regexp-extended \
    's/^\(composer ([^ ]+) ("([^"\\]|\\.)*").*/\1\t\2/p' catalog/composers.scm
}

# Composer key of each mutopiacomposer field under ftp/, as lines of the
# file, a tab, and the key, following symbolic links as find does below
keys() {
  grep --dereference-recursive --only-matching --with-filename \
    --extended-regexp 'mutopiacomposer[[:space:]]*=[[:space:]]*"[^"]*"' \
    --include='*.ly' --include='*.ily' --include='*.lyi' -- ftp |
    sed --regexp-extended 's/^([^:]*):.*"([^"]*)"$/\1\t\2/' || true
}

# Hash of every file under ftp/ but hidden files, sorted by path, so that
# the files of each piece come together.  find follows symbolic links, as
# the -lys directories of HaydnFJ/O76/op76-n2 to op76-n6, which link to that
# of op76-n1, so that each piece lists the files it shares.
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
    function flush(   path, old, line) {
      if (piece == "" || !lilypond)
        return
      # Pieces of other shards, whose stamps those shards write
      if (shard_of(piece) != k)
        return
      print piece
      path = stampdir "/" piece ".stamp"
      old = ""
      while ((getline line < path) > 0)
        old = old line "\n"
      close(path)
      if (old != body composers[piece] common "\n") {
        dir = path
        sub(/\/[^\/]*$/, "", dir)
        system("mkdir --parents \047" dir "\047")
        printf "%s%s%s\n", body, composers[piece], common > path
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
    # Name of each key
    FILENAME == ARGV[1] {
      split($0, f, "\t")
      name[f[1]] = f[2]
      next
    }
    # Keys of each piece with their names, each once in the order of the
    # files
    FILENAME == ARGV[2] {
      split($0, f, "\t")
      p = piece_of(f[1])
      if (!((p, f[2]) in seen)) {
        seen[p, f[2]] = 1
        composers[p] = composers[p] "composer " f[2] " " name[f[2]] "\n"
      }
      next
    }
    {
      file = substr($0, 67)
      p = piece_of(file)
      # Files outside the pieces, such as a README beside the composers
      if (p == "")
        next
      if (p != piece) {
        flush()
        piece = p
        body = ""
        lilypond = 0
      }
      body = body $0 "\n"
      if (file ~ /\.(ly|ily|lyi)$/)
        lilypond = 1
    }
    END { flush() }
  ' <(names) <(keys) -
