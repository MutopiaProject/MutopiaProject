# Engraving and upgrade of the pieces of the Mutopia Project with the
# LilyPond of the development shell.  The flake sets LILYPOND_VERSION to the
# version of that LilyPond, and PATH to the programs below.

usage() {
  cat <<EOF
Usage: piece engrave [-o DIR] PATH...
       piece engrave [-o DIR] --changed BASE
       piece build [-o DIR] PATH...
       piece build [-o DIR] --changed BASE
       piece upgrade [-o DIR] PATH...

A PATH is a piece directory, a file of a piece, or a directory such as a
composer or an opus, which stands for every piece under it.

engrave  Engrave each piece with LilyPond into DIR, which defaults to
         engraved/ at the root of the repository.  With --changed, the
         pieces are those whose LilyPond files differ from where the work
         tree branched from BASE, counting uncommitted and untracked files,
         and a piece that does not declare LilyPond $series is reported and
         skipped.
build    Engrave each piece as engrave does, but with nix build in the Nix
         sandbox, as GitHub Actions does.  Nix sees only files that Git
         tracks.
upgrade  Convert the LilyPond files of each piece to LilyPond $series with
         convert-ly, then engrave the piece.
EOF
}

series_of() {
  [[ $1 =~ ^[0-9]+\.[0-9]+ ]] && printf '%s\n' "${BASH_REMATCH[0]}"
}

series=$(series_of "$LILYPOND_VERSION")
bom=$'\xef\xbb\xbf'
version_re="^(${bom})?[[:space:]]*\\\\version[[:space:]]*\"([0-9]+(\\.[0-9]+)*)\""

# Message on standard error, which GitHub Actions shows as an annotation
report() {
  if [[ ${GITHUB_ACTIONS:-} == true ]]; then
    printf '::%s::%s\n' "$1" "$2"
  else
    printf '%s\n' "$2" >&2
  fi
}

# LilyPond files under a path, without hidden and backup files
sources_under() {
  find "$1" -type f \( -name '*.ly' -o -name '*.ily' -o -name '*.lyi' \
    -o -name '*.lyp' -o -name '*.ily2' \) ! -name '.*' | sort
}

# Piece directories of the files on standard input.  The piece directory of
# a file is the directory above its -lys directory, if it has one, or else
# the directory of the file.
to_pieces() {
  sed -E 's#/[^/]*$##; s#(^|/)[^/]*-lys(/.*)?$##' | sort -u
}

# Pieces whose LilyPond files differ from where the work tree branched from
# a commit, counting uncommitted and untracked files
changed_pieces() {
  {
    git diff -z --name-only --merge-base "$1" -- ftp
    git ls-files -z --others --exclude-standard -- ftp
  } | tr '\0' '\n' | { grep -E '\.(ly|ily|lyi|lyp|ily2)$' || true; } | to_pieces
}

# First version that a file declares
version_of() {
  sed -nE "/${version_re}/{s/${version_re}.*/\\2/p;q}" "$1"
}

# Versions that the files of a piece declare, lowest first
versions_of() {
  sources_under "$1" | xargs -r -d '\n' sed -nE "s/${version_re}.*/\\2/p" |
    sort -uV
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

# Files that LilyPond runs on.  Mutopia builds X/X.ly or X/X-lys/X.ly for a
# piece directory X.  A piece without either is a set of scores and parts,
# each a .ly file that no file of the piece includes, other than a header
# such as Mutopia-Header.ly, which mupub reads but LilyPond does not run on.
entries_of() {
  local piece=$1 base=${1##*/} included file name
  for file in "$piece/$base.ly" "$piece/$base-lys/$base.ly"; do
    if [[ -f $file ]]; then
      printf '%s\n' "$file"
      return 0
    fi
  done
  included=$(sources_under "$piece" |
    xargs -r -d '\n' grep -ohE '\\include[[:space:]]+"[^"]+"' |
    sed -E 's/.*"([^"]+)"$/\1/; s#.*/##' | sort -u) || true
  for file in "$piece"/*.ly "$piece"/*-lys/*.ly; do
    name=${file##*/}
    if [[ -f $file && ${name,,} != *header* ]] &&
      ! grep -qxF -- "$name" <<<"$included"; then
      printf '%s\n' "$file"
    fi
  done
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
  mkdir -p -- "$out"
  cp -r --no-preserve=mode -- "$result"/. "$out"/
  printf 'built %s\n' "$piece"
}

# Engraving of a piece into its directory under the output directory
engrave_piece() {
  local piece=$1 out=$outdir/${1#ftp/} entries entry name status=0
  entries=$(entries_of "$piece")
  if [[ -z $entries ]]; then
    report error "$piece: no file to engrave"
    return 1
  fi
  mkdir -p -- "$out"
  while IFS= read -r entry; do
    name=${entry##*/}
    if ! (cd -- "${entry%/*}" &&
      lilypond --loglevel=WARNING --output="$out/${name%.ly}" "$name" </dev/null); then
      status=1
    fi
  done <<<"$entries"
  if ((status)); then
    report error "$piece: LilyPond failed"
  else
    printf 'engraved %s\n' "$piece"
  fi
  return "$status"
}

# Conversion of the files of a piece to the series of the shell.  A file
# without a \version statement, such as an include, converts from the
# lowest version in the piece and is given none.  convert-ly writes LF line
# endings, so a file whose lines mostly ended in CRLF gets CRLF back.
upgrade_piece() {
  local piece=$1 versions lowest file version from tmp line crlf status=0
  versions=$(versions_of "$piece")
  if [[ -z $versions ]]; then
    report error "$piece: no \\version statement to convert from"
    return 1
  fi
  lowest=${versions%%$'\n'*}
  tmp=$(mktemp)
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
    if convert-ly --loglevel=WARN "${from[@]}" "$file" >"$tmp" 2>"$tmp.err" </dev/null; then
      crlf=$(grep -c $'\r$' "$file" || true)
      if ((crlf * 2 > $(wc -l <"$file"))); then
        unix2dos -q "$tmp"
      fi
      if ! cmp -s "$tmp" "$file"; then
        cat "$tmp" >"$file"
        printf 'converted %s from %s\n' "$file" "$version"
      fi
    else
      report error "$file: convert-ly failed"
      status=1
    fi
    while IFS= read -r line; do
      printf '%s: %s\n' "$file" "$line" >&2
    done <"$tmp.err"
  done < <(sources_under "$piece")
  rm -f -- "$tmp" "$tmp.err"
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
  -o | --changed)
    if (($# < 2)); then
      usage >&2
      exit 2
    fi
    if [[ $1 == -o ]]; then outdir=$2; else base=$2; fi
    shift 2
    ;;
  -h | --help)
    usage
    exit 0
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

# Root of the repository, or the current directory outside one, as in the
# Nix sandbox
root=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
outdir=$(realpath -m -- "${outdir:-$root/engraved}")
paths=()
for path in "$@"; do
  if [[ ! -e $path ]]; then
    printf 'piece: %s does not exist\n' "$path" >&2
    exit 2
  fi
  paths+=("$(realpath --relative-to="$root" -- "$path")")
done
cd -- "$root"

if [[ -n $base ]]; then
  pieces=$(changed_pieces "$base")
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
    declared=$(versions_of "$piece" | paste -sd ' ' -)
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
