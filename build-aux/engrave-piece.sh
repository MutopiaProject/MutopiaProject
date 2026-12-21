#!/usr/bin/env bash
# Usage: engrave-piece.sh PIECE OUTDIR META LOG LYDIR
#
# Engraves the piece at ftp/PIECE and writes the files that the Mutopia
# Project publishes for it into OUTDIR, replacing what was there:
#
#   NAME-a4.pdf, NAME-let.pdf   scores, or NAME-a4-pdfs.zip and
#                               NAME-let-pdfs.zip when there are several
#   NAME.mid                    MIDI, or NAME-mids.zip when there are several
#   NAME.ly                     source, when it is the only file of the
#                               piece, or else NAME-lys.zip with every
#                               file of the piece
#   NAME-preview.png            first system of the first printed score, or
#   NAME-preview.svg            the preview.png or preview.svg of the piece
#
# NAME is the last component of PIECE.  PostScript is no longer published.
#
# The scores of the piece are the files that LilyPond runs on, each named
# by its file name without .ly: each .ly file at the top of the piece or
# of its -lys directory, or in the parts directory of either, whose name
# no \include of the piece gives, other than a header such as
# Mutopia-Header.ly.  LilyPond runs on each in its own directory.  X/X.ly
# or X/X-lys/X.ly for a piece directory X comes first, then the files at
# the top, then those in parts, so that the main score gives the preview
# and the header fields.  Two scores with the same name fail the piece.
#
# For a piece whose files set no composer, LilyPond includes
# catalog/composers.ily before each score, which gives each header the
# name of the composer whose key its mutopiacomposer field holds, from
# catalog/composers.scm.  A piece that sets composer, as in the \header of
# a \bookpart, keeps a header that it leaves without one, such as that of
# a cover page, as it is.  The published source leaves out each line that
# sets a field mutopiaX to a string, since only the archive and the
# website use these fields, unless a file of the piece refers to the
# field, as in title = \mutopiatitle.  Each line mutopiacomposer = "KEY"
# whose name a score took from the catalog becomes composer = "NAME", so
# that the source compiles without the catalog.  The piece fails when the
# catalog lacks a key that a score looked up, or when no file has a line
# of this form for a key whose name a score took.  A check before LilyPond
# runs also fails it, even if it sets composer, when the check reads a key
# of mutopiacomposer that the catalog lacks in a file of the piece.  The
# comment of the check describes what it reads and its known limits.
#
# It then writes the metadata of the piece to META and the messages of
# LilyPond to LOG.  The metadata is an association list for Guile's read,
# with the path, name, and status of the piece, the LilyPond versions,
# the header fields of the first score as LilyPond gives them, the files
# and their sizes, the number of warnings in LOG, which counts those of
# each paper size, and the seconds that it took, each on a line of its
# own.  A piece whose files declare a LilyPond version of an older series
# is converted with convert-ly in a scratch copy first, and the published
# source keeps the version of the repository.  The copy that LilyPond
# compiled, converted or not, goes to LYDIR, from which the books of the
# collections take the scores of the piece.  When LilyPond fails, META
# records the failure and OUTDIR and LYDIR are left out, and the script
# still succeeds, so that make goes on to the next piece and does not
# retry a failed piece until its files change.

set -o errexit -o nounset -o pipefail

if (($# != 5)); then
  printf 'Usage: engrave-piece.sh PIECE OUTDIR META LOG LYDIR\n' >&2
  exit 2
fi
piece=${1#ftp/}
piece=${piece%/}
outdir=$2
meta=$3
log=$4
lydir=$5
name=${piece##*/}
src=ftp/$piece

# Functions that find the LilyPond files, versions, and scores of a piece,
# and whether it sets a composer, which the piece command of the flake
# shares
# shellcheck source=build-aux/piece-files.sh
source "$(dirname -- "${BASH_SOURCE[0]}")/piece-files.sh"

series=$(series_of "${LILYPOND_VERSION:?is not set; run the script from make}")

# Time of the files in the archives, and of the PDFs through
# SOURCE_DATE_EPOCH: 1980-01-01, the earliest time that zip records
epoch=315532800
# Time zone of the times that zip records, the same on every machine
export TZ=UTC

# Catalog of the composers, as LilyPond finds it from the directory of a
# score
catalog=$PWD/catalog

# Header fields that the site reads, which prefers a field mutopiaX to X
fields=(title subtitle composer opus poet lyricist instrument style source
  license licence copyright date metre meter arranger maintainer
  maintainerEmail maintainerWeb moreInfo lastupdated footer)
mutopia_fields=(title composer opus poet lyricist instrument style source
  license copyright date metre meter arranger maintainer maintainerEmail
  maintainerWeb moreInfo footer)

# LilyPond evaluates this Scheme to write the header fields named with
# --header to NAME.header, as an association list of each field that has
# a value and its text, for Guile's read.  It replaces output-scopes, which
# writes each field to a file of its own with display, so that a markup
# comes out as (#<procedure ...> ...).  A string is written as it is, a
# number in decimal, and a markup as markup->string gives it for the
# metadata of a PDF, with each run of spaces made one.  Any other value is
# left out, such as the music meter = { \tempo 4 = 140 } that LilyPond
# finds among the variables outside \header.  When no header of the book
# gives a title or a mutopiatitle, as when a piece sets its fields in the
# \header of a \bookpart or a \score, the first such header that gives
# one comes before the headers of the book, as for the title of a score.
# The keys that catalog/composers.ily looked up go to
# NAME.catalog-composers, one per line with a tab and the name, which is
# empty for a key that the catalog lacks.
header_text=$(
  cat <<'EOF'
(use-modules (srfi srfi-1))
(let* ((lily (resolve-module '(lily)))
       (print-book (module-ref lily 'print-book-with-defaults)))
  ;; Book that LilyPond writes, for the headers of its parts and scores
  (module-set! lily 'print-book-with-defaults
               (lambda (book)
                 (ly:parser-define! 'engrave-piece-book book)
                 (print-book book))))
(module-set!
 (resolve-module '(lily)) 'output-scopes
 (lambda (book-scopes fields basename)
   (define (titled? header)
     (and (module? header)
          (or (ly:modules-lookup (list header) 'title #f)
              (ly:modules-lookup (list header) 'mutopiatitle #f))))
   ;; Headers of the bookparts of BOOK and of their scores, then of the
   ;; scores of BOOK, in their order, which LilyPond keeps reversed
   (define (headers-of book)
     (append (append-map (lambda (part)
                           (cons (ly:book-header part) (headers-of part)))
                         (reverse (ly:book-book-parts book)))
             (map (lambda (score)
                    (and (ly:score? score) (ly:score-header score)))
                  (reverse (ly:book-scores book)))))
   (define scopes
     (let* ((book (ly:parser-lookup 'engrave-piece-book))
            (header (and (ly:book? book)
                         (not (any titled? book-scopes))
                         (find titled? (headers-of book)))))
       (if header
           (cons header book-scopes)
           book-scopes)))
   (define (write-file suffix proc)
     (call-with-output-file (format #f "~a.~a" basename suffix)
       proc
       #:encoding "UTF-8"))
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
   (write-file "header"
               (lambda (port)
                 (write (delete #f (map (lambda (field)
                                          (let ((text (text-of (ly:modules-lookup scopes field #f))))
                                            (and text (cons field text))))
                                        fields))
                        port)))
   (let ((used (ly:parser-lookup 'catalog-composers-used)))
     (if (pair? used)
         (write-file "catalog-composers"
                     (lambda (port)
                       (for-each
                        (lambda (entry)
                          (format port "~a\t~a\n" (car entry) (or (cdr entry) "")))
                        used)))))))
EOF
)

# TEXT as a string for Guile's read
scheme_string() {
  local text=${1//\\/\\\\}
  printf '"%s"' "${text//\"/\\\"}"
}

# Conversion of every LilyPond file of a directory from its version, or from
# the lowest version of the piece for a file that declares none, which
# fails if convert-ly fails on any file
convert_tree() {
  local dir=$1 lowest=$2 file version from status=0
  while IFS= read -r file; do
    version=$(version_of "$file")
    from=()
    if [[ -z $version ]]; then
      version=$lowest
      from=(--from="$lowest" --no-version)
    fi
    if [[ $(series_of "$version") != "$series" ]]; then
      # Without the backup that convert-ly leaves, FILE~, which would go
      # into the compiled copy
      if convert-ly --loglevel=WARN --edit "${from[@]}" "$file" </dev/null; then
        rm --force -- "$file~"
      else
        status=1
      fi
    fi
  done < <(sources_under "$dir")
  return "$status"
}

# One file of the directory DIR copied to the output as NAME-SUFFIX, or
# several zipped into NAME-ZIPSUFFIX with their paths under DIR, printing
# the name of what it wrote.  It returns a failure when it cannot write
# the file, since errexit does not apply inside the command substitution
# that calls it, and the failure of the substitution stops the script.
publish() {
  local indir=$1 suffix=$2 zipsuffix=$3
  shift 3
  if (($# == 1)); then
    cp -- "$indir/$1" "$out/$name$suffix" || return
    printf '%s\n' "$name$suffix"
  elif (($# > 1)); then
    # zip records the time and the mode of each file, and prints its
    # errors on standard output
    (cd -- "$indir" && touch --date=@"$epoch" -- "$@" && chmod u=rw,go=r -- "$@" &&
      zip --quiet --strip-extra "$out/$name$zipsuffix" "$@" >&2) || return
    printf '%s\n' "$name$zipsuffix"
  fi
}

# Header fields of the published source in the LilyPond files under DIR.
# Each line that sets a field mutopiaX to a string goes, unless a file of
# the piece refers to the field, as \mutopiatitle or header:mutopiatitle,
# and so does a blank line that this leaves after another or after an
# opening brace.  A line mutopiacomposer = "KEY" whose key has a name in
# the file NAMES, of lines of a key, a tab, and a name quoted for a
# LilyPond string, becomes composer = "NAME", with its indentation and
# line ending.  Prints the key of each such line.
publish_headers() {
  local dir=$1 names=$2 file kept
  kept=$(grep --recursive --no-filename --only-matching --extended-regexp \
    '(\\|header:)mutopia[[:alpha:]]+' -- "$dir" | sed --regexp-extended 's/^(\\|header:)//' |
    LC_ALL=C sort --unique | tr '\n' ' ') || true
  while IFS= read -r file; do
    # Created here for an empty file, to which awk writes nothing
    : >"$file.tmp"
    OUT=$file.tmp KEPT=" $kept" awk '
      BEGIN { FS = "\t" }
      FILENAME == ARGV[1] { name[$1] = $2; next }
      function emit(line, blank) {
        blank = line ~ /^[[:space:]]*\r?$/
        if (blank && dropped && (lastblank || last ~ /\{[[:space:]]*\r?$/))
          return
        print line > ENVIRON["OUT"]
        if (!blank)
          dropped = 0
        lastblank = blank
        last = line
      }
      /^[[:space:]]*mutopia[[:alpha:]]+[[:space:]]*=[[:space:]]*"([^"\\]|\\.)*"[[:space:]]*(%.*)?\r?$/ {
        field = $0
        sub(/^[[:space:]]*/, "", field)
        sub(/[[:space:]]*=.*/, "", field)
        keep = index(ENVIRON["KEPT"], " " field " ") > 0
        if (keep)
          emit($0)
        else
          dropped = 1
        if (field == "mutopiacomposer") {
          key = $0
          sub(/^[^"]*"/, "", key)
          sub(/".*/, "", key)
          if (key in name) {
            match($0, /^[[:space:]]*/)
            emit(sprintf("%scomposer = \"%s\"%s", substr($0, 1, RLENGTH), name[key], (/\r$/ ? "\r" : "")))
            print key
          }
        }
        next
      }
      { emit($0) }
    ' "$names" "$file"
    if cmp --silent -- "$file" "$file.tmp"; then
      rm --force -- "$file.tmp"
    else
      mv -- "$file.tmp" "$file"
      touch --date=@"$epoch" -- "$file"
    fi
  done < <(sources_under "$dir")
}

work=$(mktemp --directory)
trap 'rm --recursive --force -- "$work"' EXIT
mkdir --parents -- "$work/src" "$work/ly" "$work/out" "$work/tmp" "$(dirname -- "$meta")" "$(dirname -- "$log")"
out=$work/out
start=$SECONDS

# Scratch copy, with a fixed modification time so that the archive of the
# sources is the same on every machine, and with the files that symbolic
# links point to
cp --recursive --dereference -- "$src" "$work/src/$name"
find "$work/src" -exec touch --no-dereference --date=@"$epoch" {} +
cp --recursive -- "$work/src/$name" "$work/ly/$name"
dir=$work/ly/$name

declared=$(versions_of "$dir")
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
duplicates=$(printf '%s\n' "${scores[@]}" | cut --fields=3 | LC_ALL=C sort | uniq --repeated)
if ((${#scores[@]} == 0)); then
  printf 'no file to engrave\n' >>"$log"
  status=failed
elif [[ -n $duplicates ]]; then
  printf 'scores with the same name: %s\n' "${duplicates//$'\n'/ }" >>"$log"
  status=failed
fi

# Lines of the log for the keys of mutopiacomposer that the awk program
# reads in the files of the piece and that catalog/composers.scm
# lacks.  Every key of mutopiacomposer must be in the catalog, even in a
# piece that sets composer and so takes no name from it.  The keys of the
# catalog are read first, so that a failure of Guile stops the script.  The
# awk program, which keeps to POSIX awk, takes a % outside a comment for
# the start of a line comment, or, when { follows it, of a block comment
# that ends at the next %} of its file, and drops these comments.  It reads
# mutopiacomposer = "KEY" and mutopiacomposer = #"KEY" in an assignment
# written on one line, outside these comments, after the start of a line,
# white space, an opening brace, or a block comment, and so not one
# straight after the closing quote of another.  It reads no assignment that
# goes on to the next line, with the = or the value there, and no value of
# another form, such as the variable in mutopiacomposer = \composerKey.  A
# key is the text up to the next quote as written, so #"Bach\x4aS" gives
# Bach\x4aS and not BachJS.  Apart from finding these comments, the
# program parses neither LilyPond nor Scheme, strings included, so it can
# read an assignment where LilyPond sets none, miss one that LilyPond sets,
# or read a key other than the one that LilyPond sets.  For example,
# subtitle = "100%" hides the rest of its line, subtitle = "%{" hides the
# text up to the next %}, the text of a ;, #;, #| |#, or #! !# comment of
# Scheme can be read as an assignment,
# title = \markup { " mutopiacomposer =" "x" } gives the key " ", and
# \markup { mutopiacomposer = "x" } gives the key x.  Every assignment that
# it reads counts, even one that a later one on the same line overrides,
# which LilyPond ignores.  A known #"KEY" passes here.  Only a line
# mutopiacomposer = "KEY" becomes composer = "NAME" in the published
# source, so a piece that sets no composer fails on the rule at the top
# when a score took a name from the catalog by a #"KEY" and no file has
# such a line for that key.  When a file has one, the piece passes, and a
# file that has only the #"KEY" form gains no composer line.
keys=$(guile --no-auto-compile -l "$catalog/schema.scm" -l "$catalog/composers.scm" -c \
  '(for-each (lambda (entry) (display (car entry)) (newline)) (composer-entries))')
# The program is awk's, which xargs runs, so $0 is not the shell's
# shellcheck disable=SC2016
unknown=$(sources_under "$dir" | KEYS=$keys xargs --no-run-if-empty --delimiter='\n' awk '
  BEGIN {
    n = split(ENVIRON["KEYS"], list, "\n")
    for (i = 1; i <= n; i++)
      known[list[i]] = 1
  }
  FNR == 1 { block = 0 }
  {
    # Text of the line outside comments, with a space for each comment that
    # starts on the line
    rest = $0
    text = ""
    while (rest != "") {
      if (block) {
        end = index(rest, "%}")
        if (end == 0)
          break
        rest = substr(rest, end + 2)
        block = 0
      } else {
        start = index(rest, "%")
        if (start == 0) {
          text = text rest
          break
        }
        text = text substr(rest, 1, start - 1) " "
        if (substr(rest, start + 1, 1) != "{")
          break
        rest = substr(rest, start + 2)
        block = 1
      }
    }
    while (match(text, /(^|[{[:space:]])mutopiacomposer[[:space:]]*=[[:space:]]*#?"[^"]*"/)) {
      key = substr(text, RSTART, RLENGTH)
      # Rest of the text, after a quote, so that ^ does not match an
      # assignment right after this one
      text = "\"" substr(text, RSTART + RLENGTH)
      sub(/^[^"]*"/, "", key)
      sub(/"$/, "", key)
      if (!(key in known))
        printf "mutopiacomposer = \"%s\": catalog/composers.scm has no such key\n", key
    }
  }
' | LC_ALL=C sort --unique)
if [[ -n $unknown ]]; then
  printf '%s\n' "$unknown" >>"$log"
  status=failed
fi

# Options that include the catalog of composers, for a piece whose files
# set no composer
catalog_opts=()
if ! sets_composer "$dir"; then
  catalog_opts=(--include="$catalog" --define-default=include-settings=composers.ily)
fi

# Header fields under each name that the pieces give them, which differ
# in case, as moreInfo and moreinfo or mutopiapoet and mutopiaPoet, in a
# fixed order
declare -A header_names=()
for field in "${fields[@]}"; do header_names[$field]=1 header_names[${field,,}]=1; done
for field in "${mutopia_fields[@]}"; do
  header_names[mutopia${field,,}]=1 header_names[mutopia$field]=1 header_names[mutopia${field^}]=1
done
headers=(--evaluate="$header_text")
while IFS= read -r field; do
  headers+=(--header="$field")
done < <(printf '%s\n' "${!header_names[@]}" | LC_ALL=C sort)

# First score that LilyPond writes a PDF of, or else the first score,
# which gives the preview and the header fields.  Every score writes its
# header fields, for the composers that it took from the catalog.
# Each is the path of the output without its extension, under the output
# name or one that the score sets with \bookOutputName or
# \bookOutputSuffix, told by the header files that the run writes.  Of
# the books of one score, the first is the one whose name has no suffix,
# as NAME before NAME-1 and NAME-Violin.
first=
earliest=
if [[ $status == ok ]]; then
  for score in "${scores[@]}"; do
    IFS=$'\t' read -r root file output key <<<"$score"
    for paper in a4 letter; do
      # Seed of the name of the temporary file of LilyPond, from which and
      # SOURCE_DATE_EPOCH Ghostscript derives the ID of the PDF: the same on
      # every build, and different for each piece, score, and paper size
      seed=$(printf '%s %s %s\n' "$piece" "$key" "$paper" | cksum | cut --delimiter=' ' --fields=1)
      opts=(--loglevel=WARNING --define-default=no-point-and-click
        --define-default=random-seed="$seed" --define-default=paper-size="$paper")
      if [[ $paper == a4 ]]; then
        opts+=("${headers[@]}")
        [[ -n $first ]] || opts+=(--define-default=preview)
      fi
      tag=${paper/letter/let}
      mkdir --parents -- "$work/$tag"
      [[ $paper != a4 ]] || mapfile -t before < <(find "$work/a4" -name '*.header' | LC_ALL=C sort)
      # Own TMPDIR, so that pieces engraved in parallel share no temporary
      # file
      if ! (cd -- "$root" &&
        SOURCE_DATE_EPOCH=$epoch TMPDIR=$work/tmp \
          lilypond "${opts[@]}" "${catalog_opts[@]}" \
          --output="$work/$tag/$output" "$file" </dev/null) 2>>"$log"; then
        status=failed
        break 2
      fi
    done
    while IFS= read -r base; do
      earliest=${earliest:-$base}
      [[ -n $first || ! -f $base.pdf ]] || first=$base
    done < <(find "$work/a4" -name '*.header' | LC_ALL=C sort |
      LC_ALL=C comm -13 <(printf '%s\n' "${before[@]}") - |
      sed 's/\.header$//' | LC_ALL=C sort)
  done
  first=${first:-$earliest}
fi

# Composers that the scores took from the catalog, written into the
# published source, with each name quoted for a LilyPond string
names=$work/catalog-composers
if [[ $status == ok ]]; then
  find "$work/a4" -name '*.catalog-composers' -exec cat -- {} + |
    sed 's/\\/\\\\/g; s/"/\\"/g' | LC_ALL=C sort --unique >"$names"
fi
if [[ $status == ok ]]; then
  mapfile -t unknown < <(sed --quiet $'s/\t$//p' -- "$names")
  if ((${#unknown[@]} > 0)); then
    printf 'mutopiacomposer = "%s": catalog/composers.scm has no such key\n' "${unknown[@]}" >>"$log"
    status=failed
  fi
fi
if [[ $status == ok ]]; then
  publish_headers "$work/src/$name" "$names" | LC_ALL=C sort --unique >"$work/written"
  mapfile -t unwritten < <(cut --fields=1 -- "$names" | LC_ALL=C comm -23 - "$work/written")
  if ((${#unwritten[@]} > 0)); then
    printf 'mutopiacomposer = "%s": no line of this form to write the composer from the catalog in place of\n' "${unwritten[@]}" >>"$log"
    status=failed
  fi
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
    # Every file but hidden files, as the stamp of the piece lists them
    if [[ $(find "$work/src/$name" -type f ! -name '.*' | wc --lines) == 1 && -f $work/src/$name/$name.ly ]]; then
      cp -- "$work/src/$name/$name.ly" "$out/$name.ly"
      files+=("source=$name.ly")
    else
      # zip records the mode of each file, which the umask of the checkout
      # gave it
      (cd -- "$work/src" && chmod --recursive u=rwX,go=rX -- "$name" &&
        find "$name" -type f ! -name '.*' | LC_ALL=C sort |
        zip --quiet --strip-extra --names-stdin "$out/$name-lys.zip")
      files+=("source=$name-lys.zip")
    fi
    # Preview drawn by hand, or else LilyPond's
    premade=$(find "$work/src/$name" -type f \( -name preview.svg -o -name preview.png \) | LC_ALL=C sort | head --lines=1)
    if [[ -n $premade ]]; then
      cp -- "$premade" "$out/$name-preview.${premade##*.}"
      files+=("preview=$name-preview.${premade##*.}")
    elif [[ -n $first && -f $first.preview.png ]]; then
      cp -- "$first.preview.png" "$out/$name-preview.png"
      files+=("preview=$name-preview.png")
    fi
  fi
fi

# Metadata, in which make check-pieces finds the status by its line
header='()'
if [[ -n $first && -f $first.header ]]; then
  header=$(<"$first.header")
fi
{
  printf '((path . %s)\n' "$(scheme_string "$piece")"
  printf ' (name . %s)\n' "$(scheme_string "$name")"
  printf ' (status . %s)\n' "$status"
  printf ' (lilypond (declared . %s) (engraved . %s) (converted . %s))\n' \
    "$(scheme_string "${declared//$'\n'/ }")" "$(scheme_string "$LILYPOND_VERSION")" \
    "$([[ $converted == true ]] && printf '#t' || printf '#f')"
  printf ' (header . %s)\n' "$header"
  printf ' (files'
  for file in "${files[@]}"; do
    printf ' (%s . %s)' "${file%%=*}" "$(scheme_string "${file#*=}")"
  done
  printf ')\n (sizes'
  for file in "${files[@]}"; do
    printf ' (%s . %d)' "${file%%=*}" "$(stat --format=%s -- "$out/${file#*=}")"
  done
  printf ')\n (warnings . %d)\n (seconds . %d))\n' \
    "$(grep --count 'warning:' "$log" || true)" "$((SECONDS - start))"
} >"$meta.tmp"

if [[ $status == ok ]]; then
  mkdir --parents -- "$(dirname -- "$outdir")"
  rm --recursive --force -- "$outdir" "$lydir"
  mv -- "$out" "$outdir"
  mkdir --parents -- "$(dirname -- "$lydir")"
  mv -- "$dir" "$lydir"
  printf 'engraved %s%s\n' "$piece" "$([[ $converted == true ]] && printf ' (converted from %s)' "$lowest")"
else
  rm --recursive --force -- "$outdir" "$lydir"
  printf 'FAILED %s, see %s\n' "$piece" "$log" >&2
fi
mv -- "$meta.tmp" "$meta"
