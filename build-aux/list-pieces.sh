#!/usr/bin/env bash
# Usage: list-pieces.sh STAMPDIR [SHARD]
#
# Prints the pieces under ftp/, one path relative to ftp/ per line, and
# writes a stamp file STAMPDIR/PIECE.stamp for each piece.  A stamp lists
# the SHA-256 of every file of the piece, the LilyPond version, and the
# hashes of the lilypond on the PATH, of the engraving script, and of the
# catalog of composers, and it is rewritten only when that list changes.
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
# a LilyPond file, as piece finds them.

set -o errexit -o nounset -o pipefail

stampdir=${1:?usage: list-pieces.sh STAMPDIR [SHARD]}
shard=${2:-1/1}
if [[ ! $shard =~ ^([0-9]+)/([0-9]+)$ ]] ||
  ((BASH_REMATCH[1] < 1 || BASH_REMATCH[1] > BASH_REMATCH[2])); then
  printf 'list-pieces: SHARD must be K/N with 1 <= K <= N, not %s\n' "$shard" >&2
  exit 2
fi
here=$(dirname -- "${BASH_SOURCE[0]}")

# Inputs of every piece: LilyPond, the engraving recipe, and the catalog,
# which gives each score its composer
common="lilypond ${LILYPOND_VERSION:?is not set; run the script from make}
${LILYPOND_HASH:?is not set; run the script from make}  lilypond
$(sha256sum <"$here/engrave-piece.sh" | cut -d' ' -f1)  build-aux/engrave-piece.sh
$(sha256sum -- catalog/schema.scm catalog/composers.scm catalog/composers.ily)"

# Hash of every file under ftp/ but hidden files, sorted by path, so that
# the files of each piece come together.  find follows symbolic links, as
# the -lys directories of HaydnFJ/O76/op76-n2 to op76-n6, which link to that
# of op76-n1, so that each piece lists the files it shares.
find -L ftp -type f ! -name '.*' -print0 |
  LC_ALL=C sort -z |
  xargs -0 -r sha256sum |
  LC_ALL=C awk -v stampdir="$stampdir" -v common="$common" -v shard="$shard" '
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
      if (old != body common "\n") {
        dir = path
        sub(/\/[^\/]*$/, "", dir)
        system("mkdir -p \047" dir "\047")
        printf "%s%s\n", body, common > path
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
  '
