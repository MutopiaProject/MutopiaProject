#!/usr/bin/env bash
# Engraving and upgrade of the pieces of the Mutopia Project with the
# LilyPond of the development shell.  The flake sets LILYPOND_VERSION to the
# version of that LilyPond and PIECE_FILES to build-aux/piece-files.sh, and
# puts the programs that piece runs on the PATH.

set -o errexit -o nounset -o pipefail

usage() {
  cat <<EOF
Usage: piece engrave [--output=DIR] PATH...
       piece engrave [--output=DIR] --changed=BASE
       piece build [--output=DIR] PATH...
       piece build [--output=DIR] --changed=BASE
       piece upgrade [--output=DIR] PATH...

A PATH is a piece directory, a LilyPond file of a piece, or a directory
under ftp/ such as a composer or an opus, which stands for every piece
under it.

engrave  Engrave each piece with LilyPond into DIR, which defaults to
         engraved/ at the root of the repository, with the footer of the
         Mutopia Project and the composers and typesetters of the catalog
         as make gives them, but at the default paper size and without
         converting the files.  With --changed, the pieces are those
         whose LilyPond files, or the files that their symbolic links
         lead to, differ from where the work tree branched from BASE,
         counting uncommitted and untracked files, and a piece that
         does not declare LilyPond $series is reported and skipped.
build    Engrave each piece as engrave does, but with nix build in the Nix
         sandbox, as GitHub Actions does.  Nix sees only files that Git
         tracks.
upgrade  Convert the LilyPond files of each piece to LilyPond $series with
         convert-ly, format them with ly reformat, then engrave the piece.
EOF
}

# Functions that find the LilyPond files, versions, and scores of a piece,
# and whether it sets a composer, as build-aux/engrave-piece.sh finds them
# shellcheck source=build-aux/piece-files.sh
source "$PIECE_FILES"

series=$(series_of "$LILYPOND_VERSION")

# Message on standard error, or under GitHub Actions a workflow command on
# standard output, which it shows as an annotation
report() {
  if [[ ${GITHUB_ACTIONS:-} == true ]]; then
    printf '::%s::%s\n' "$1" "$2"
  else
    printf '%s\n' "$2" >&2
  fi
}

# Piece directories of the files on standard input.  The piece directory of
# a file is the directory above its -lys directory, if it has one, or else
# the directory of the file.
to_pieces() {
  sed --regexp-extended 's#/[^/]*$##; s#(^|/)[^/]*-lys(/.*)?$##' | sort --unique
}

# LilyPond files under ftp/ that differ from where the work tree branched
# from a commit, counting uncommitted and untracked files, with a moved
# file under both its old and its new name.  It fails when Git does, as
# for a commit that Git does not know.
changed_files() {
  local committed untracked
  committed=$(git diff -z --name-only --no-renames --merge-base "$1" -- ftp | tr '\0' '\n') || return
  untracked=$(git ls-files -z --others --exclude-standard -- ftp | tr '\0' '\n') || return
  printf '%s\n%s\n' "$committed" "$untracked" |
    { grep --extended-regexp '\.(ly|ily|lyi)$' || true; }
}

# Paths through the symbolic links under ftp/ of the files on standard
# input that a link leads to, as the -lys directories of HaydnFJ/O76/op76-n2
# to op76-n6 lead to that of op76-n1
linked_files() {
  local files link target file
  files=$(cat)
  while IFS= read -r -d '' link; do
    target=$(realpath --relative-to=. -- "$link") || continue
    while IFS= read -r file; do
      if [[ $file == "$target" || $file == "$target"/* ]]; then
        printf '%s\n' "$link${file#"$target"}"
      fi
    done <<<"$files"
  done < <(find ftp -type l -print0)
}

# Pieces whose LilyPond files differ from where the work tree branched
# from a commit, counting uncommitted and untracked files, and the pieces
# whose symbolic links lead to such files
changed_pieces() {
  local files
  files=$(changed_files "$1") || return
  [[ -n $files ]] || return 0
  {
    printf '%s\n' "$files"
    linked_files <<<"$files"
  } | to_pieces
}

# Whether every version that a piece declares is of the series of the shell
is_current() {
  local versions version
  versions=$(versions_of "$1")
  [[ -n $versions ]] || return 1
  while IFS= read -r version; do
    [[ $(series_of "$version") == "$series" ]] || return 1
  done <<<"$versions"
}

# Attribute of a piece in the flake, with each directory name that contains
# a dot quoted
attr_of() {
  local segment attr='' segments
  IFS=/ read -ra segments <<<"$1"
  for segment in "${segments[@]}"; do
    if [[ $segment == *.* ]]; then
      segment=\"$segment\"
    fi
    attr+=${attr:+.}$segment
  done
  printf '%s\n' "$attr"
}

# Engraving of a piece by nix build, into its directory under the output
# directory
build_piece() {
  local piece=$1 out=$outdir/${1#ftp/} result
  if [[ -n $(git ls-files --others --exclude-standard -- "$piece") ]]; then
    report error "$piece: has files that Git does not track, which Nix does not see.  Add them with: git add $piece"
    return 1
  fi
  if ! result=$(nix build --no-link --print-out-paths --print-build-logs ".#$(attr_of "$piece")" </dev/null); then
    report error "$piece: nix build failed"
    return 1
  fi
  if ! mkdir --parents -- "$out" ||
    ! cp --recursive --no-preserve=mode -- "$result"/. "$out"/; then
    report error "$piece: cannot copy the result to $out"
    return 1
  fi
  printf 'built %s\n' "$piece"
}

# Engraving of a piece into its directory under the output directory, at
# the default paper size and without converting the files.  As make does,
# LilyPond includes catalog/footer.ily before each score, so that it prints
# the footer of the Mutopia Project, catalog/typesetters.ily, so that a
# header that gives the keys of its typesetters prints their names, and
# catalog/composers.ily before each score of a piece whose files set no
# composer, so that a header that gives only the key of its composer
# prints the name, each when the checkout has it and by its full path.
engrave_piece() {
  local piece=$1 out=$outdir/${1#ftp/} scores duplicates dir file output status=0
  local -a catalog=()
  if [[ -f $root/catalog/footer.ily ]]; then
    catalog+=(--define-default=include-settings="$root/catalog/footer.ily")
  fi
  if [[ -f $root/catalog/typesetters.ily ]]; then
    catalog+=(--include="$root/catalog" --define-default=include-settings="$root/catalog/typesetters.ily")
  fi
  if [[ -f $root/catalog/composers.ily ]] && ! sets_composer "$piece"; then
    catalog+=(--include="$root/catalog" --define-default=include-settings="$root/catalog/composers.ily")
  fi
  scores=$(scores_of "$piece")
  if [[ -z $scores ]]; then
    report error "$piece: no file to engrave"
    return 1
  fi
  duplicates=$(cut --fields=3 <<<"$scores" | LC_ALL=C sort | uniq --repeated)
  if [[ -n $duplicates ]]; then
    report error "$piece: scores with the same name: ${duplicates//$'\n'/ }"
    return 1
  fi
  if ! mkdir --parents -- "$out"; then
    report error "$piece: cannot make $out"
    return 1
  fi
  while IFS=$'\t' read -r dir file output _; do
    if ! (cd -- "$dir" &&
      lilypond --loglevel=WARNING "${catalog[@]}" --output="$out/$output" "$file" </dev/null); then
      status=1
    fi
  done <<<"$scores"
  if ((status)); then
    report error "$piece: LilyPond failed"
  else
    printf 'engraved %s\n' "$piece"
  fi
  return "$status"
}

# Conversion of the files of a piece to the series of the shell.  A file
# without a \version statement, such as an include, converts from the
# lowest version in the piece and is given none.  Each converted file is
# formatted with ly reformat and ends with a newline, as treefmt formats it.
upgrade_piece() {
  local piece=$1 versions lowest file version from tmp line status=0
  versions=$(versions_of "$piece")
  if [[ -z $versions ]]; then
    report error "$piece: no \\version statement to convert from"
    return 1
  fi
  lowest=${versions%%$'\n'*}
  tmp=$(mktemp --suffix=.ly)
  while IFS= read -r file; do
    version=$(version_of "$file")
    from=()
    if [[ -z $version ]]; then
      version=$lowest
      from=(--from="$lowest" --no-version)
    fi
    if [[ $(series_of "$version") == "$series" ]]; then
      continue
    fi
    if ! convert-ly --loglevel=WARN "${from[@]}" "$file" >"$tmp" 2>"$tmp.err" </dev/null; then
      report error "$file: convert-ly failed"
      status=1
    elif ! ly -d backup-suffix= --in-place reformat -- "$tmp" 2>>"$tmp.err" </dev/null; then
      report error "$file: ly reformat failed"
      status=1
    else
      # Blank lines at the end removed and a final newline, as nix fmt does
      sed --in-place --expression=':a' --expression='/^[[:space:]]*$/{$d;N;ba' \
        --expression='}' --expression="\$a\\" -- "$tmp"
      if ! cmp --silent -- "$tmp" "$file"; then
        if cat "$tmp" >"$file"; then
          printf 'converted %s from %s\n' "$file" "$version"
        else
          report error "$file: cannot write the converted file"
          status=1
        fi
      fi
    fi
    while IFS= read -r line; do
      printf '%s: %s\n' "$file" "$line" >&2
    done <"$tmp.err"
  done < <(sources_under "$piece")
  rm --force -- "$tmp" "$tmp.err"
  return "$status"
}

command=${1:-}
if [[ $command != engrave && $command != build && $command != upgrade ]]; then
  usage >&2
  exit 2
fi
shift
outdir=
base=
while (($#)); do
  case $1 in
  --output=* | --changed=*)
    set -- "${1%%=*}" "${1#*=}" "${@:2}"
    continue
    ;;
  --output | --changed)
    if (($# < 2)); then
      usage >&2
      exit 2
    fi
    if [[ $1 == --changed ]]; then base=$2; else outdir=$2; fi
    shift 2
    ;;
  -h | --help)
    usage
    exit 0
    ;;
  --)
    shift
    break
    ;;
  -*)
    usage >&2
    exit 2
    ;;
  *) break ;;
  esac
done
if [[ -n $base && ($command == upgrade || $# -gt 0) ]] || [[ -z $base && $# -eq 0 ]]; then
  usage >&2
  exit 2
fi

# Root of the repository, or of the repository of the first path outside
# one, or else the current directory, as in the Nix sandbox
root=$(git rev-parse --show-toplevel 2>/dev/null ||
  { (($#)) && git -C "$(dirname -- "$1")" rev-parse --show-toplevel 2>/dev/null; } ||
  pwd)
outdir=$(realpath --canonicalize-missing -- "${outdir:-$root/engraved}")

# Path of a file relative to the root, which keeps the symbolic links
# under the root, but not those above it, such as a link to the
# repository
relative_path() {
  local prefix rest=
  prefix=$(realpath --no-symlinks -- "$1")
  until [[ $(realpath -- "$prefix") == "$root" ]]; do
    [[ $prefix != / ]] || return 1
    rest=/${prefix##*/}$rest
    prefix=$(dirname -- "$prefix")
  done
  printf '%s\n' "${rest#/}"
}

paths=()
for path in "$@"; do
  if [[ ! -e $path ]]; then
    printf 'piece: %s does not exist\n' "$path" >&2
    exit 2
  fi
  relative=$(relative_path "$path") || relative=
  if [[ $relative != ftp && $relative != ftp/* ]]; then
    printf 'piece: %s is not under ftp/\n' "$path" >&2
    exit 2
  fi
  paths+=("$relative")
done
cd -- "$root"

if [[ -n $base ]]; then
  if ! pieces=$(changed_pieces "$base"); then
    printf 'piece: cannot compare the work tree with %s\n' "$base" >&2
    exit 2
  fi
else
  pieces=$(for path in "${paths[@]}"; do sources_under "$path"; done | to_pieces)
fi
if [[ -z $pieces ]]; then
  if [[ -n $base ]]; then
    printf 'piece: no piece differs from %s\n' "$base" >&2
    exit 0
  fi
  printf 'piece: no LilyPond files under %s\n' "$*" >&2
  exit 2
fi

failed=0
while IFS= read -r piece; do
  if [[ -z $piece || ! -d $piece ]]; then
    continue
  fi
  if [[ $command == upgrade ]]; then
    if ! upgrade_piece "$piece" || ! engrave_piece "$piece"; then
      failed=$((failed + 1))
    fi
    continue
  fi
  if ! is_current "$piece"; then
    declared=$(versions_of "$piece" | paste --serial --delimiters=' ' -)
    if [[ -n $base ]]; then
      report notice "$piece: declares LilyPond ${declared:-no version}, not $series, so it is skipped.  Upgrade it with: piece upgrade $piece"
      continue
    fi
    report notice "$piece: declares LilyPond ${declared:-no version}, which LilyPond $series may not engrave as published"
  fi
  if ! "${command}_piece" "$piece"; then
    failed=$((failed + 1))
  fi
done <<<"$pieces"

if [[ -d $outdir ]]; then
  printf 'Output is in %s\n' "$outdir"
fi
if ((failed)); then
  printf '%s piece(s) failed\n' "$failed" >&2
  exit 1
fi
