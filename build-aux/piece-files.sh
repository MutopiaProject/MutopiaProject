# shellcheck shell=bash
# Functions that find the LilyPond files, versions, and scores of a piece,
# and whether it sets a composer, which build-aux/engrave-piece.sh and the
# piece command of the flake source, so that both engrave the same scores
# in the same way.  It only defines functions and the pattern of a
# \version statement.

bom=$'\xef\xbb\xbf'
version_re="^(${bom})?[[:space:]]*\\\\version[[:space:]]*\"([0-9]+(\\.[0-9]+)*)\""

# Series of a version, such as 2.26 for 2.26.0
series_of() {
  [[ $1 =~ ^[0-9]+\.[0-9]+ ]] && printf '%s\n' "${BASH_REMATCH[0]}"
}

# LilyPond files under a path, without hidden and backup files, in the
# same order in every locale
sources_under() {
  find -L "$1" -type f \( -name '*.ly' -o -name '*.ily' -o -name '*.lyi' \) ! -name '.*' | LC_ALL=C sort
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
      # Options right after the file, without an output name
      if [[ $output == -* ]]; then
        options="$output${options:+ $options}"
        output=
      fi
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

# Whether a file of a piece sets composer on a line that is not
# commented out, as in the \header of a \bookpart.  Such a piece is
# engraved without the catalog of composers.
sets_composer() {
  grep --dereference-recursive --quiet --extended-regexp --include='*.ly' --include='*.ily' \
    --include='*.lyi' --exclude='.*' -- '^([^%]*[{[:space:]])?composer[[:space:]]*=' "$1"
}

# Whether a listed score has an output name that stays in the output
# directory, neither absolute nor going up, and only -d options
contained() {
  local output=$1 option
  shift
  [[ $output != /* && /$output/ != */../* ]] || return 1
  for option; do
    [[ $option == -d?* ]] || return 1
  done
}
