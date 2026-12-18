#!/usr/bin/env bash
# Usage: engrave-book.sh KEY OUTDIR META LOG LYDIR
#
# Engraves the book of the collection KEY, collections/KEY/book.ly, which
# collections/book.ily describes, and writes its PDFs into OUTDIR,
# replacing what was there:
#
#   KEY-a4.pdf, KEY-let.pdf   A4 and US letter
#
# LilyPond takes the score files that the book names from LYDIR, where
# engrave-piece.sh keeps the copy of each piece that it compiled, and
# includes catalog/composers.ily, with the options of engrave-piece.sh, so
# that a piece comes out in the book as in its own PDFs.  A book whose
# pages LilyPond compresses is engraved again as engrave-piece.sh engraves
# such a score.
#
# It then writes the metadata of the book to META and the messages of
# LilyPond to LOG.  The metadata is an association list for Guile's read,
# with the key and status of the book, the files and their sizes, the
# number of warnings, and the seconds that it took, each on a line of its
# own.  When a score file is missing from LYDIR, since its piece did not
# engrave, or LilyPond fails, META records the failure and OUTDIR is left
# out, and the script still succeeds, as engrave-piece.sh does.

set -o errexit -o nounset -o pipefail

if (($# != 5)); then
  printf 'Usage: engrave-book.sh KEY OUTDIR META LOG LYDIR\n' >&2
  exit 2
fi
key=$1
outdir=$2
meta=$3
log=$4
lydir=$(realpath --canonicalize-missing -- "$5")
book=collections/$key/book.ly

# Time of the PDFs through SOURCE_DATE_EPOCH, as in engrave-piece.sh
epoch=315532800
catalog=$PWD/catalog

# TEXT as a string for Guile's read
scheme_string() {
  local text=${1//\\/\\\\}
  printf '"%s"' "${text//\"/\\\"}"
}

# Function that engraves a book again when LilyPond compresses its pages,
# as engrave-piece.sh engraves a score
# shellcheck source=build-aux/piece-files.sh
source "$(dirname -- "${BASH_SOURCE[0]}")/piece-files.sh"

# LilyPond on the book for the paper size of the loop below, with the
# options OPTION... too, as engrave_spaced runs it
engrave_book() (
  cd -- "collections/$key" &&
    SOURCE_DATE_EPOCH=$epoch TMPDIR=$work/tmp \
      lilypond --loglevel=WARNING --define-default=no-point-and-click \
      --define-default=random-seed="$seed" --define-default=paper-size="$paper" "$@" \
      --include="$lydir" --include="$catalog" --define-default=include-settings=composers.ily \
      --output="$work/$tag/$key" book.ly </dev/null
)

work=$(mktemp --directory)
trap 'rm --recursive --force -- "$work"' EXIT
mkdir --parents -- "$work/out" "$work/tmp" "$(dirname -- "$meta")" "$(dirname -- "$log")"
start=$SECONDS
status=ok
: >"$log"

# Score files that the book names
while IFS= read -r score; do
  if [[ ! -f $lydir/$score ]]; then
    printf '%s: no %s: its piece did not engrave or has no such file\n' "$book" "$lydir/$score" >>"$log"
    status=failed
  fi
done < <(sed --quiet --regexp-extended 's/^[[:space:]]*\\piece[[:space:]]+"([^"]*)".*/\1/p' -- "$book")

files=()
if [[ $status == ok ]]; then
  for paper in a4 letter; do
    tag=${paper/letter/let}
    # Seed of the ID of the PDF, as in engrave-piece.sh, and own TMPDIR,
    # so that books and pieces engraved in parallel share no file
    seed=$(printf '%s %s\n' "$book" "$paper" | cksum | cut --delimiter=' ' --fields=1)
    # Directory of its own, since LilyPond writes the MIDI files of the
    # scores beside the PDF
    mkdir -- "$work/$tag"
    if ! engrave_spaced "$log" "$key ($paper)" engrave_book; then
      status=failed
      break
    fi
    if [[ ! -f $work/$tag/$key.pdf ]]; then
      printf 'LilyPond wrote no PDF\n' >>"$log"
      status=failed
      break
    fi
    mv -- "$work/$tag/$key.pdf" "$work/out/$key-$tag.pdf"
    files+=("$paper=$key-$tag.pdf")
  done
fi

{
  printf '((key . %s)\n' "$(scheme_string "$key")"
  printf ' (status . %s)\n' "$status"
  printf ' (files'
  if [[ $status == ok ]]; then
    for file in "${files[@]}"; do
      printf ' (%s . %s)' "${file%%=*}" "$(scheme_string "${file#*=}")"
    done
  fi
  printf ')\n (sizes'
  if [[ $status == ok ]]; then
    for file in "${files[@]}"; do
      printf ' (%s . %d)' "${file%%=*}" "$(stat --format=%s -- "$work/out/${file#*=}")"
    done
  fi
  printf ')\n (warnings . %d)\n (seconds . %d))\n' \
    "$(grep --count 'warning:' "$log" || true)" "$((SECONDS - start))"
} >"$meta.tmp"

rm --recursive --force -- "$outdir"
if [[ $status == ok ]]; then
  mkdir --parents -- "$(dirname -- "$outdir")"
  mv -- "$work/out" "$outdir"
  printf 'engraved book %s\n' "$key"
else
  printf 'FAILED book %s, see %s\n' "$key" "$log" >&2
fi
mv -- "$meta.tmp" "$meta"
