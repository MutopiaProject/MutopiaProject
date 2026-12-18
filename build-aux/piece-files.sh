# shellcheck shell=bash
# Functions that find the LilyPond files, versions, and scores of a piece
# and engrave a score again when LilyPond compresses its pages, which
# build-aux/engrave-piece.sh, build-aux/engrave-book.sh, and the piece
# command of the flake source, so that they engrave the same scores in the
# same way.  It only defines functions, the paddings of engrave_spaced, and
# the pattern of a \version statement.

bom=$'\xef\xbb\xbf'
version_re="^(${bom})?[[:space:]]*\\\\version[[:space:]]*\"([0-9]+(\\.[0-9]+)*)\""

# Series of a version, such as 2.26 for 2.26.0
series_of() {
  [[ $1 =~ ^[0-9]+\.[0-9]+ ]] && printf '%s\n' "${BASH_REMATCH[0]}"
}

# LilyPond files under a path, without hidden and backup files, in the
# same order in every locale
sources_under() {
  find "$1" -type f \( -name '*.ly' -o -name '*.ily' -o -name '*.lyi' \) ! -name '.*' | LC_ALL=C sort
}

# First version that a file declares
version_of() {
  sed --quiet --regexp-extended "/${version_re}/{s/${version_re}.*/\\2/p;q}" "$1"
}

# Versions that the files under a directory declare, lowest first
versions_of() {
  sources_under "$1" |
    xargs --no-run-if-empty --delimiter='\n' sed --quiet --regexp-extended "s/${version_re}.*/\\2/p" |
    sort --unique --version-sort
}

# Files that LilyPond runs on: X/X.ly or X/X-lys/X.ly for a piece
# directory X unless another file of the piece includes it, or else each
# .ly file at the top of the piece or of its -lys directory that no file
# of the piece includes, other than a header such as Mutopia-Header.ly, in
# the same order in every locale
entries_of() {
  local dir=$1 base=${1##*/} included file entry
  included=$(sources_under "$dir" |
    xargs --no-run-if-empty --delimiter='\n' \
      grep --only-matching --no-filename --extended-regexp '\\include[[:space:]]+"[^"]+"' |
    sed --regexp-extended 's/.*"([^"]+)"$/\1/; s#.*/##' | LC_ALL=C sort --unique) || true
  for file in "$dir/$base.ly" "$dir/$base-lys/$base.ly"; do
    if [[ -f $file ]] && ! grep --quiet --line-regexp --fixed-strings -- "$base.ly" <<<"$included"; then
      printf '%s\n' "$file"
      return 0
    fi
  done
  while IFS= read -r file; do
    entry=${file##*/}
    if [[ -f $file && ${entry,,} != *header* ]] &&
      ! grep --quiet --line-regexp --fixed-strings -- "$entry" <<<"$included"; then
      printf '%s\n' "$file"
    fi
  done < <(printf '%s\n' "$dir"/*.ly "$dir"/*-lys/*.ly | LC_ALL=C sort)
}

# Scores of a piece, as the comment at the top of build-aux/engrave-piece.sh
# describes them, one per line with tabs between the directory that
# LilyPond runs in, the file, the output name, the key of the seed of the
# PDF, and the options
scores_of() {
  local dir=$1 lys=$1/${1##*/}-lys file output options
  if [[ -f $dir/scores ]]; then
    # Last line too, even without a newline
    while read -r file output options || [[ -n $file ]]; do
      [[ -n $file && $file != '#'* ]] || continue
      output=${output:-${file%.ly}}
      printf '%s\t%s\t%s\t%s\t%s\n' "$lys" "$file" "$output" "${lys#"$dir"/}/$file $output" "$options"
    done <"$dir/scores"
  else
    entries_of "$dir" | while IFS= read -r file; do
      output=${file##*/}
      printf '%s\t%s\t%s\t%s\t\n' "${file%/*}" "${file##*/}" "${output%.ly}" "${file#"$dir"/}"
    done
  fi
}

# Whether a listed score writes only into the output directory: an output
# name that neither is absolute nor goes up, and only -d options
contained() {
  local output=$1 option
  shift
  [[ $output != /* && /$output/ != */../* ]] || return 1
  for option; do
    [[ $option == -d?* ]] || return 1
  done
}

# LilyPond chooses the page breaks of a score from an estimate of the
# height of each system, then lays out each page with the real heights.
# The estimate puts a slur half a staff space above its highest note head,
# leaves out tuplet brackets and numbers, and can leave out note columns,
# so that a page can get more systems than fit, which LilyPond then
# compresses with the warning "compressing over-full page".  LilyPond
# merge request 3310
# <https://gitlab.com/lilypond/lilypond/-/merge_requests/3310> estimates
# tuplets and note columns, but not slurs.  Until a release of LilyPond
# estimates them better, a score whose pages it compresses is engraved
# again with the padding of page-breaking-system-system-spacing, which
# only the page breaks follow, raised from the padding of 1 of
# system-system-spacing to each of page_paddings in turn, until no page is
# compressed.  The run with the fewest compressed pages, the earliest of a
# tie, is kept.
page_paddings=(2 3 4 6 8)

# Runs COMMAND with ARGUMENTS, which runs LilyPond on one score and passes
# on further options to it, and runs it again while LilyPond compresses
# pages, as the comment above describes.  It appends the messages of the
# run that it keeps to LOG, and a line that names the padding of that run
# after LABEL when it is not the default, and fails when a run fails.
engrave_spaced() {
  local log=$1 label=$2 tmp padding count fewest='' best='' status=0
  shift 2
  tmp=$(mktemp --directory)
  for padding in '' "${page_paddings[@]}"; do
    spaced_run "$tmp" "$padding" "$@" || {
      status=$?
      break
    }
    count=$(grep --count 'has been compressed' -- "$tmp/messages") || true
    if [[ -z $fewest ]] || ((count < fewest)); then
      fewest=$count best=$padding
    fi
    ((count > 0)) || break
  done
  # Kept run again, unless it was the last
  if ((status == 0)) && [[ $best != "$padding" ]]; then
    spaced_run "$tmp" "$best" "$@" || status=$?
  fi
  cat -- "$tmp/messages" >>"$log"
  if ((status == 0)) && [[ -n $best ]]; then
    printf '%s: engraved again with page-breaking-system-system-spacing.padding = %s for compressed pages\n' \
      "$label" "$best" >>"$log"
  fi
  rm --recursive --force -- "$tmp"
  return "$status"
}

# COMMAND with ARGUMENTS and, unless PADDING is empty, the option that
# includes a file setting the padding of page-breaking-system-system-spacing
# to PADDING, with its messages in TMP/messages
spaced_run() {
  local tmp=$1 padding=$2 hint=()
  shift 2
  if [[ -n $padding ]]; then
    printf '\\paper { page-breaking-system-system-spacing.padding = #%s }\n' "$padding" >"$tmp/padding.ily"
    hint=(--define-default=include-settings="$tmp/padding.ily")
  fi
  "$@" "${hint[@]}" 2>"$tmp/messages"
}
