#!/usr/bin/env bash
# Usage: engrave-piece.sh PIECE OUTDIR META LOG
#
# Engraves the piece at ftp/PIECE and writes the files that the Mutopia
# Project publishes for it into OUTDIR, replacing what was there:
#
#   NAME-a4.pdf, NAME-let.pdf   scores, or NAME-a4-pdfs.zip and
#                               NAME-let-pdfs.zip when there are several
#   NAME.mid                    MIDI, or NAME-mids.zip when there are several
#   NAME.ly                     source, or NAME-lys.zip with every file of
#                               the piece when it has more than one
#   NAME-preview.png            first system of the first printed score, or
#   NAME-preview.svg            the preview.png or preview.svg of the piece
#
# NAME is the last component of PIECE.  PostScript is no longer published.
#
# The scores of the piece are the files that LilyPond runs on, each in its
# own directory and named by its file name without .ly: X/X.ly or
# X/X-lys/X.ly for a piece directory X unless another file of the piece
# includes it, or else each .ly file at the top of the piece or of its -lys
# directory that no file of the piece includes, other than a header such as
# Mutopia-Header.ly.  A piece that this rule does not fit lists its scores
# in a file named scores in the piece directory, one per line: a LilyPond
# file relative to the -lys directory of the piece, which LilyPond runs in,
# then optionally the name of the output, by default the file without .ly,
# and options of the form -dNAME=VALUE, as in
#
#   Lully/Opera/LWV56Psyche/part.ly LWV56Psyche-voix -dpart=voix
#
# Empty lines and lines that begin with # are left out.  An output name
# with a directory, such as 1/score, keeps it in the archives.
#
# It then writes the metadata of the piece as JSON to META and the messages
# of LilyPond to LOG.  A piece whose files declare a LilyPond version of an
# older series is converted with convert-ly in a scratch copy first, and the
# published source stays as it is in the repository.  When LilyPond fails,
# META records the failure and OUTDIR is left out, and the script still
# succeeds, so that make goes on to the next piece and does not retry a
# failed piece until its files change.

set -o errexit -o nounset -o pipefail

if (($# != 4)); then
  printf 'Usage: engrave-piece.sh PIECE OUTDIR META LOG\n' >&2
  exit 2
fi
piece=${1#ftp/}
piece=${piece%/}
outdir=$2
meta=$3
log=$4
name=${piece##*/}
src=ftp/$piece

series_of() {
  [[ $1 =~ ^[0-9]+\.[0-9]+ ]] && printf '%s\n' "${BASH_REMATCH[0]}"
}

series=$(series_of "${LILYPOND_VERSION:?is not set; run the script from make}")
bom=$'\xef\xbb\xbf'
version_re="^(${bom})?[[:space:]]*\\\\version[[:space:]]*\"([0-9]+(\\.[0-9]+)*)\""

# Time of the files in the archives, and of the PDFs through
# SOURCE_DATE_EPOCH: 1980-01-01, the earliest time that zip records
epoch=315532800

# Header fields that the site reads.  A field mutopiaX takes the place of X.
fields=(title subtitle composer opus poet lyricist instrument style source
  license licence copyright date metre meter arranger maintainer
  maintainerEmail maintainerWeb moreInfo lastupdated footer)
mutopia_fields=(title composer opus poet lyricist instrument style source
  license copyright date metre meter arranger maintainer maintainerEmail
  maintainerWeb moreInfo)

# Scheme that LilyPond evaluates to write the header fields named with
# --header as text.  It replaces output-scopes, which writes any value with
# display, so that a markup comes out as (#<procedure ...> ...).  A string
# is written as it is, a number in decimal, and a markup as markup->string
# gives it for the metadata of a PDF, with each run of spaces made one.
# Any other value is left out, such as the music meter = { \tempo 4 = 140 }
# that LilyPond finds among the variables outside \header.
header_text=$(
  cat <<'EOF'
(module-set!
 (resolve-module '(lily)) 'output-scopes
 (lambda (scopes fields basename)
   (define (text-of value)
     (cond ((string? value) value)
           ((number? value) (number->string value))
           ((markup? value)
            (string-join
             (string-tokenize
              (markup->string value
                              #:props (headers-property-alist-chain scopes))
              (char-set-complement char-set:whitespace))
             " "))
           (else #f)))
   (for-each
    (lambda (field)
      (let ((text (text-of (ly:modules-lookup scopes field #f))))
        (if text
            (call-with-output-file (format #f "~a.~a" basename field)
              (lambda (port) (display text port))
              #:encoding "UTF-8"))))
    fields)))
EOF
)

# LilyPond files of the piece, without hidden and backup files
sources_under() {
  find "$1" -type f \( -name '*.ly' -o -name '*.ily' -o -name '*.lyi' \) ! -name '.*' | sort
}

# First version that a file declares
version_of() {
  sed -nE "/${version_re}/{s/${version_re}.*/\\2/p;q}" "$1"
}

# Files that LilyPond runs on, as piece finds them: X/X.ly or X/X-lys/X.ly
# for a piece directory X unless another file of the piece includes it, or
# else each .ly file at the top of the piece or of its -lys directory that
# no file of the piece includes, other than a header such as
# Mutopia-Header.ly
entries_of() {
  local dir=$1 base=${1##*/} included file entry
  included=$(sources_under "$dir" |
    xargs -r -d '\n' grep -ohE '\\include[[:space:]]+"[^"]+"' |
    sed -E 's/.*"([^"]+)"$/\1/; s#.*/##' | sort -u) || true
  for file in "$dir/$base.ly" "$dir/$base-lys/$base.ly"; do
    if [[ -f $file ]] && ! grep -qxF -- "$base.ly" <<<"$included"; then
      printf '%s\n' "$file"
      return 0
    fi
  done
  for file in "$dir"/*.ly "$dir"/*-lys/*.ly; do
    entry=${file##*/}
    if [[ -f $file && ${entry,,} != *header* ]] &&
      ! grep -qxF -- "$entry" <<<"$included"; then
      printf '%s\n' "$file"
    fi
  done
}

# Scores of the piece, as in the comment at the top, one per line with tabs
# between the directory that LilyPond runs in, the file, the output name,
# the key of the seed of the PDF, and the options
scores_of() {
  local dir=$1 lys=$1/${1##*/}-lys file output options
  if [[ -f $dir/scores ]]; then
    while read -r file output options; do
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

# Conversion of every LilyPond file of a directory from its version, or from
# the lowest version of the piece for a file that declares none, as piece
# upgrade does it
convert_tree() {
  local dir=$1 lowest=$2 file version from
  while IFS= read -r file; do
    version=$(version_of "$file")
    from=()
    if [[ -z $version ]]; then
      version=$lowest
      from=(--from="$lowest" --no-version)
    fi
    if [[ $(series_of "$version") != "$series" ]]; then
      convert-ly --loglevel=WARN --edit "${from[@]}" "$file" </dev/null
    fi
  done < <(sources_under "$dir")
}

# One file of the directory DIR copied to the output as NAME-SUFFIX, or
# several zipped into NAME-ZIPSUFFIX with their paths under DIR, printing
# the name of what it wrote
publish() {
  local indir=$1 suffix=$2 zipsuffix=$3
  shift 3
  if (($# == 1)); then
    cp -- "$indir/$1" "$out/$name$suffix"
    printf '%s\n' "$name$suffix"
  elif (($# > 1)); then
    # zip records the time of each file
    (cd -- "$indir" && touch --date=@"$epoch" -- "$@" &&
      zip --quiet -X "$out/$name$zipsuffix" "$@")
    printf '%s\n' "$name$zipsuffix"
  fi
}

work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
mkdir -p -- "$work/src" "$work/ly" "$work/out" "$work/tmp" "$(dirname -- "$meta")" "$(dirname -- "$log")"
out=$work/out
start=$SECONDS

# Scratch copy, with a fixed modification time so that the archive of the
# sources is the same on every machine, and with the files that symbolic
# links point to
cp --recursive --dereference -- "$src" "$work/src/$name"
find "$work/src" -exec touch --no-dereference --date=@"$epoch" {} +
cp -r -- "$work/src/$name" "$work/ly/$name"
dir=$work/ly/$name

declared=$(sources_under "$dir" | xargs -r -d '\n' sed -nE "s/${version_re}.*/\\2/p" | sort -uV)
lowest=${declared%%$'\n'*}
converted=false
status=ok
: >"$log"

if [[ -z $declared ]]; then
  printf 'no \\version statement\n' >>"$log"
  status=failed
elif [[ $(series_of "$lowest") != "$series" || $(series_of "${declared##*$'\n'}") != "$series" ]]; then
  converted=true
  if ! convert_tree "$dir" "$lowest" 2>>"$log"; then
    status=failed
  fi
fi

mapfile -t scores < <(scores_of "$dir")
if ((${#scores[@]} == 0)); then
  printf 'no file to engrave\n' >>"$log"
  status=failed
fi

headers=(--evaluate="$header_text")
for field in "${fields[@]}"; do headers+=(--header="$field"); done
for field in "${mutopia_fields[@]}"; do headers+=(--header="mutopia${field,,}"); done

# First score that LilyPond writes a PDF of, or else the first score,
# which gives the preview and the header fields
first=
earliest=
if [[ $status == ok ]]; then
  for score in "${scores[@]}"; do
    IFS=$'\t' read -r root file output key options <<<"$score"
    read -ra extra <<<"$options"
    if ! contained "$output" "${extra[@]}"; then
      printf 'scores: %s %s %s: the output name must be relative without .., and the options -d options\n' "$file" "$output" "$options" >>"$log"
      status=failed
      break
    fi
    for paper in a4 letter; do
      # Seed of the name of the temporary file of LilyPond, from which and
      # SOURCE_DATE_EPOCH Ghostscript derives the ID of the PDF: the same on
      # every build, and different for each piece, score, and paper size
      seed=$(printf '%s %s %s\n' "$piece" "$key" "$paper" | cksum | cut --delimiter=' ' --fields=1)
      opts=(--loglevel=WARNING -dno-point-and-click -drandom-seed="$seed" -dpaper-size="$paper")
      if [[ $paper == a4 && -z $first ]]; then
        opts+=(-dpreview "${headers[@]}")
      fi
      tag=${paper/letter/let}
      mkdir -p -- "$(dirname -- "$work/$tag/$output")"
      # Own TMPDIR, so that pieces engraved in parallel share no temporary file
      if ! (cd -- "$root" &&
        SOURCE_DATE_EPOCH=$epoch TMPDIR=$work/tmp \
          lilypond "${opts[@]}" "${extra[@]}" --output="$work/$tag/$output" "$file" </dev/null) 2>>"$log"; then
        status=failed
        break 2
      fi
    done
    [[ -n $first || ! -f $work/a4/$output.pdf ]] || first=$output
    earliest=${earliest:-$output}
  done
  first=${first:-$earliest}
fi

files=()
if [[ $status == ok ]]; then
  # PDFs without the previews, MIDI from the A4 run, then the sources, each
  # with its path under the directory of its paper size
  mapfile -t a4 < <(find "$work/a4" -name '*.pdf' ! -name '*.preview.pdf' -printf '%P\n' | LC_ALL=C sort)
  mapfile -t let < <(find "$work/let" -name '*.pdf' ! -name '*.preview.pdf' -printf '%P\n' | LC_ALL=C sort)
  while IFS= read -r midi; do
    mv -- "$midi" "${midi%.midi}.mid"
  done < <(find "$work/a4" -name '*.midi')
  mapfile -t mids < <(find "$work/a4" -type f -name '*.mid' -printf '%P\n' | LC_ALL=C sort)
  if ((${#a4[@]} == 0 || ${#let[@]} == 0)); then
    printf 'LilyPond wrote no PDF\n' >>"$log"
    status=failed
  else
    files+=("a4=$(publish "$work/a4" -a4.pdf -a4-pdfs.zip "${a4[@]}")")
    files+=("letter=$(publish "$work/let" -let.pdf -let-pdfs.zip "${let[@]}")")
    ((${#mids[@]} == 0)) || files+=("midi=$(publish "$work/a4" .mid -mids.zip "${mids[@]}")")
    if [[ $(find "$work/src/$name" -type f | wc -l) == 1 && -f $work/src/$name/$name.ly ]]; then
      cp -- "$work/src/$name/$name.ly" "$out/$name.ly"
      files+=("source=$name.ly")
    else
      (cd -- "$work/src" && find "$name" -type f | LC_ALL=C sort |
        zip --quiet -X --names-stdin "$out/$name-lys.zip")
      files+=("source=$name-lys.zip")
    fi
    # Preview drawn by hand, as mupub takes it, or else LilyPond's
    premade=$(find "$work/src/$name" -type f \( -name preview.svg -o -name preview.png \) | LC_ALL=C sort | head -n 1)
    if [[ -n $premade ]]; then
      cp -- "$premade" "$out/$name-preview.${premade##*.}"
      files+=("preview=$name-preview.${premade##*.}")
    elif [[ -f $work/a4/$first.preview.png ]]; then
      cp -- "$work/a4/$first.preview.png" "$out/$name-preview.png"
      files+=("preview=$name-preview.png")
    fi
  fi
fi

# Header field of the first score as LilyPond wrote it, or nothing
header() {
  local file=$work/a4/$first.$1
  [[ -n $first && -f $file ]] && cat -- "$file"
}

# Metadata as JSON, with each mutopiaX field in the place of X
args=(--arg path "$piece" --arg name "$name" --arg status "$status"
  --arg declared "${declared//$'\n'/ }" --arg engraved "$LILYPOND_VERSION"
  --argjson converted "$converted" --argjson seconds "$((SECONDS - start))"
  --argjson warnings "$(grep -c 'warning:' "$log" || true)")
for field in "${fields[@]}"; do
  value=$(header "mutopia${field,,}" || true)
  [[ -n $value ]] || value=$(header "$field" || true)
  args+=(--arg "h_$field" "$value")
done
for file in "${files[@]}"; do
  args+=(--arg "f_${file%%=*}" "${file#*=}")
  args+=(--argjson "s_${file%%=*}" "$(stat --format=%s -- "$out/${file#*=}")")
done
jq --null-input --sort-keys "${args[@]}" '
  def h(fields): first(fields | $ARGS.named["h_" + .] | select(. != "")) // "";
  def nonempty: with_entries(select(.value != "" and .value != null));
  (h("footer") | capture("Mutopia-(?<y>[0-9]{4})/(?<m>[0-9]{2})/(?<d>[0-9]{2})-(?<id>[0-9]+)") // {}) as $f
  | {
      path: $path, name: $name, status: $status,
      id: ($f.id | if . then tonumber else null end),
      published: (if $f.y then "\($f.y)-\($f.m)-\($f.d)" else null end),
      title: h("title"), subtitle: h("subtitle"), composer: h("composer"),
      opus: h("opus"), lyricist: h("lyricist", "poet"),
      instrument: h("instrument"), style: h("style"), source: h("source"),
      license: h("license", "licence", "copyright"),
      date: h("date"), metre: h("metre", "meter"),
      arranger: h("arranger"), maintainer: h("maintainer"),
      maintainerEmail: h("maintainerEmail"), maintainerWeb: h("maintainerWeb"),
      moreInfo: h("moreInfo"), lastupdated: h("lastupdated"), footer: h("footer"),
      lilypond: {declared: $declared, engraved: $engraved, converted: $converted},
      files: ($ARGS.named | with_entries(select(.key | startswith("f_")) | .key |= ltrimstr("f_"))),
      sizes: ($ARGS.named | with_entries(select(.key | startswith("s_")) | .key |= ltrimstr("s_"))),
      warnings: $warnings, seconds: $seconds
    }
  | nonempty
' >"$meta.tmp"

if [[ $status == ok ]]; then
  mkdir -p -- "$(dirname -- "$outdir")"
  rm -rf -- "$outdir"
  mv -- "$out" "$outdir"
  printf 'engraved %s%s\n' "$piece" "$([[ $converted == true ]] && printf ' (converted from %s)' "$lowest")"
else
  rm -rf -- "$outdir"
  printf 'FAILED %s, see %s\n' "$piece" "$log" >&2
fi
mv -- "$meta.tmp" "$meta"
