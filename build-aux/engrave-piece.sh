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
# catalog lacks such a key, or when no file has such a line for it.
#
# For every piece, LilyPond also includes catalog/typesetters.ily before
# each score, which gives the maintainer field of each header the names of
# the typesetters whose keys its mutopiamaintainer field holds, from
# catalog/typesetters.scm, unless a maintainer field that the piece sets
# takes their place.  The piece fails when a file of the piece sets
# mutopiamaintainer to anything but a string that closes on the same line
# before any %, or to a key that the catalog lacks, with no % before the
# field on its line.  In the published source, each
# mutopiamaintainer = "KEYS" with no % before it on its line, on a line of
# its own or not, becomes maintainer = "NAMES", with the names that the
# scores print, so that the source compiles without the catalog.
#
# For every piece, LilyPond also includes catalog/footer.ily before each
# score, which gives a header that sets no tagline of its own the footer
# of the Mutopia Project, made from its fields.  Each score file of the
# published source gets the footer that it printed as the tagline of a
# \header block after its first \version statement outside comments, or at
# its top when it has none, when its line holds more than the statement
# and comments that end there, or when a \book block, an \include, or an
# open brace or << comes before it, written as LilyPond source, so that it
# prints the same footer.  At the top, the block follows the line
# comments that start the file, with any blank lines among them, such as
# one that sets the mode of Emacs.  When the bookparts of a book print
# footers that differ only in the typesetter, the date, and the Mutopia ID,
# as under a page footer that prints the tagline of each bookpart, the
# block holds the form of the footer that reads these fields of each
# bookpart with \fromproperty.  The piece fails when a score file prints
# different footers otherwise, when a book prints another footer or none
# after LilyPond read another score file that printed one, whose block in
# the published source can take the place of that of the book, or when
# the published source has no file at the path of a score file that
# printed one.  LilyPond does not list the files that a cloned parser
# reads, as the include functions of some pieces do, so the second check
# misses a score file read that way.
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

# Full path of catalog/, from which LilyPond includes composers.ily,
# typesetters.ily, and footer.ily in the directory of a score, and from
# which Guile loads the catalog of typesetters to check their keys
catalog=$PWD/catalog

# Header fields that the site reads, which prefers a field mutopiaX to X
fields=(title subtitle composer opus poet lyricist instrument style source
  license licence copyright date metre meter arranger maintainer
  maintainerEmail maintainerWeb moreInfo lastupdated publishDate mutopiaId)
mutopia_fields=(title composer opus poet lyricist instrument style source
  license copyright date metre meter arranger maintainer maintainerEmail
  maintainerWeb moreInfo)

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
# empty for a key that the catalog lacks, and the LilyPond source of the
# last footer that catalog/footer.ily printed for the book goes to
# NAME.footer, or the form of it that reads the fields when the bookparts
# of the book printed footers that differ only in these fields, after
# which the footers are forgotten, so that the next book writes only its
# own.  An empty NAME.footers-differ is written when the bookparts of the
# book printed footers that differ otherwise.
# The files that LilyPond read before it wrote the book go to
# NAME.sources, one per line, by the paths that ly:source-files gives,
# which leave out those that a cloned parser read.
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
                        used)))))
   (let* ((differ (eq? #t (ly:parser-lookup 'mutopia-footers-differ)))
          (fields (and differ
                       (not (eq? #t (ly:parser-lookup 'mutopia-footer-fields-differ)))
                       (ly:parser-lookup 'mutopia-footer-fields-used)))
          (footer (or fields (ly:parser-lookup 'mutopia-footer-used))))
     (if (string? footer)
         (write-file "footer"
                     (lambda (port)
                       (display footer port)
                       (newline port))))
     (if (and differ (not fields))
         (write-file "footers-differ" (lambda (port) #t)))
     (for-each (lambda (name) (ly:parser-define! name #f))
               '(mutopia-footer-used mutopia-footer-fields-used
                 mutopia-footers-differ mutopia-footer-fields-differ)))
   (write-file "sources"
               (lambda (port)
                 (for-each (lambda (file)
                             (display file port)
                             (newline port))
                           (ly:source-files))))))
EOF
)

# Guile, run in catalog/, loads schema.scm and typesetters.scm there,
# reads the text of mutopiamaintainer fields from standard input, one on
# each line, and prints each field whose keys the catalog has, a tab, and
# the names of its typesetters as the scores print them, quoted for a
# LilyPond string.  For each key that the catalog lacks, it prints a
# message to standard error, and it then fails.  The ports are UTF-8
# whatever the locale, which the build sandbox of Nix lacks.
typesetter_names=$(
  cat <<'EOF'
(use-modules (ice-9 rdelim))
(primitive-load "schema.scm")
(primitive-load "typesetters.scm")
(for-each (lambda (port) (set-port-encoding! port "UTF-8"))
          (list (current-input-port) (current-output-port) (current-error-port)))
(define (lilypond-string text)
  (string-append
   "\""
   (string-concatenate
    (map (lambda (char)
           (if (memv char '(#\\ #\")) (string #\\ char) (string char)))
         (string->list text)))
   "\""))
(let loop ((line (read-line)) (ok #t))
  (cond ((eof-object? line) (exit ok))
        ((score-typesetters line)
         => (lambda (names)
              (format #t "~a\t~a~%" line (lilypond-string names))
              (loop (read-line) ok)))
        (else
         (for-each (lambda (key)
                     (format (current-error-port)
                             "mutopiamaintainer = ~s: catalog/typesetters.scm has no key ~s~%"
                             line key))
                   (unknown-maintainer-keys line))
         (loop (read-line) #f))))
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

# Prints each score file that the file FOOTERS names with footers that
# differ.  FOOTERS has lines of the path of a score file, a tab, and a file
# with a footer that the score file printed.
differing_footers() {
  local path footer
  local -A seen=()
  while IFS=$'\t' read -r path footer; do
    if [[ -z ${seen[$path]:-} ]]; then
      seen[$path]=$footer
    elif ! cmp --silent -- "${seen[$path]}" "$footer"; then
      printf '%s\n' "$path"
    fi
  done <"$1" | LC_ALL=C sort --unique
}

# Prints each score file with a book that LilyPond wrote after it read
# another score file that printed a footer, when the book printed another
# footer or none, a tab, and the other score file, whose \header block
# with its footer in the published source can take the place of that of
# the book.  The file FOOTERS has lines of the path of a score file, a
# tab, and a file with a footer that the score file printed.  The file
# READS has lines of the path of a score file, a tab, and the path of a
# file that LilyPond read before it wrote a book of the score file, both
# relative to the piece, then a tab and the file with the footer of the
# book when it printed one.
read_footers() {
  local path footer source
  local -A footer_of=()
  while IFS=$'\t' read -r path footer; do
    [[ -n ${footer_of[$path]:-} ]] || footer_of[$path]=$footer
  done <"$1"
  while IFS=$'\t' read -r path source footer; do
    if [[ $source != "$path" && -n ${footer_of[$source]:-} ]] &&
      { [[ -z $footer ]] || ! cmp --silent -- "$footer" "${footer_of[$source]}"; }; then
      printf '%s\t%s\n' "$path" "$source"
    fi
  done <"$2" | LC_ALL=C sort --unique
}

# Header fields of the published source in the LilyPond files under DIR.
# Each line that sets a field mutopiaX to a string goes, unless a file of
# the piece or a footer that it gets refers to the field, as \mutopiatitle
# or header:mutopiaId, and so does a blank line that this leaves after
# another or after an opening brace.  A line mutopiacomposer = "KEY" whose
# key has a name in the file NAMES, of lines of a key, a tab, and a name
# quoted for a LilyPond string, becomes composer = "NAME", with its
# indentation and line ending.  Each mutopiamaintainer = "KEYS" outside a
# comment, on a line of its own or not, whose keys have names in the file
# TYPESETTERS, of lines of the keys as the field gives them, a tab, and the
# names quoted for a LilyPond string, becomes maintainer = "NAMES" in its
# place, or after it when a file refers to mutopiamaintainer.  As the check
# of the keys before LilyPond runs, it takes a field for one outside a
# comment when no % comes before it on its line.  Each file that the file
# FOOTERS names, in lines of its path under DIR, a tab, and a file with the
# LilyPond source of the footer that catalog/footer.ily printed for it as
# a score, gets a \header block that sets that footer as its tagline, so
# that it prints the same footer without catalog/footer.ily.  The block
# goes after the first \version statement of the file outside comments,
# or at the top of the file when the file has no such statement, when the
# line of the statement holds more than the statement and comments that
# end there, or when a \book block, which copies the header in effect
# where it starts, an \include, or an open brace or << comes before it,
# so that the block is at the top level before any \book block.  At the
# top, the block follows the line comments that start the file, with any
# blank lines among them, such as one that sets the mode of Emacs, which
# works only on the first line.  The block has the line ending of the line
# that it follows, or else of the first line, and a blank line separates
# it from the lines next to it.  Prints the key of each mutopiacomposer
# line whose key has a name, maintainer, a tab, and the keys of each
# mutopiamaintainer field that it wrote the names in place of, and
# tagline, a tab, and the path under DIR of each file that gets a footer.
publish_headers() {
  local dir=$1 names=$2 typesetters=$3 footers=$4 file kept path footer at top
  local -A footer_of=()
  while IFS=$'\t' read -r path footer; do
    [[ -n ${footer_of[$path]:-} ]] || footer_of[$path]=$footer
  done <"$footers"
  kept=$(grep --recursive --no-filename --only-matching --extended-regexp \
    '(\\|header:)mutopia[[:alpha:]]+' -- "$dir" "${footer_of[@]}" | sed --regexp-extended 's/^(\\|header:)//' |
    LC_ALL=C sort --unique | tr '\n' ' ') || true
  while IFS= read -r file; do
    path=${file#"$dir"/}
    footer=${footer_of[$path]:-}
    # Line that the header follows: that of the first \version statement
    # outside comments, unless that line holds more than the statement and
    # comments that end there, or a \book block, an \include, or an open
    # brace or << comes before it, and else the last of the line comments
    # that start the file, if any
    at=
    [[ -z $footer ]] || at=$(BOM=$bom VERSION=$version_re awk '
      {
        line = $0
        if (FNR == 1 && index(line, ENVIRON["BOM"]) == 1)
          line = substr(line, length(ENVIRON["BOM"]) + 1)
        # Last of the line comments that start the file
        if (!started) {
          if (line ~ /^[[:space:]]*%([^{]|$)/)
            lead = FNR
          else if (line !~ /^[[:space:]]*$/)
            started = 1
        }
        # Line without its comments, and its code outside strings
        rest = code = ""
        quoted = 0
        for (i = 1; i <= length(line); i++) {
          c = substr(line, i, 1)
          if (block) {
            if (c == "%" && substr(line, i + 1, 1) == "}") {
              block = 0
              i++
            }
            continue
          }
          if (quoted) {
            rest = rest c
            if (c == "\\") {
              rest = rest substr(line, i + 1, 1)
              i++
            } else if (c == "\"")
              quoted = 0
            continue
          }
          if (c == "%") {
            if (substr(line, i + 1, 1) != "{")
              break
            block = 1
            i++
            continue
          }
          rest = rest c
          if (c == "\"")
            quoted = 1
          else
            code = code c
        }
        if (rest ~ ENVIRON["VERSION"]) {
          if (!depth && !block && rest ~ (ENVIRON["VERSION"] "[[:space:]]*$"))
            at = FNR
          exit
        }
        if (code ~ /\\(book|include)([^[:alpha:]]|$)/)
          exit
        # Depth of braces and of << >>, without the \< and \> of hairpins
        gsub(/\\[<>]/, "", code)
        depth += gsub(/\{|<</, "", code) - gsub(/\}|>>/, "", code)
      }
      END {
        if (at || lead)
          print (at ? at : lead)
      }
    ' "$file")
    top=
    [[ -z $footer || -n $at ]] || top=1
    # Created here for an empty file, to which awk writes nothing
    : >"$file.tmp"
    OUT=$file.tmp KEPT=" $kept" FOOTER=$footer TOP=$top AT=$at BOM=$bom FILE=$path awk '
      BEGIN {
        FS = "\t"
        if (ENVIRON["FOOTER"] != "")
          while ((getline line < ENVIRON["FOOTER"]) > 0)
            footer[++lines] = line
      }
      FILENAME == ARGV[1] { name[$1] = $2; next }
      # Keys and names of each line, split at its last tab, since the keys
      # can hold one and the names cannot
      FILENAME == ARGV[2] {
        match($0, /\t[^\t]*$/)
        typesetters[substr($0, 1, RSTART - 1)] = substr($0, RSTART + 1)
        next
      }
      lines && !written && (ENVIRON["TOP"] != "" || FNR == ENVIRON["AT"] + 0) {
        eol = /\r$/ ? "\r" : ""
        bom = ""
        if (ENVIRON["TOP"] == "") {
          emit($0)
          emit(eol)
        } else if (index($0, ENVIRON["BOM"]) == 1) {
          # Header after the byte order mark that starts the file
          bom = ENVIRON["BOM"]
          $0 = substr($0, length(bom) + 1)
        }
        emit(bom "\\header {" eol)
        for (i = 1; i <= lines; i++)
          emit(sprintf("  %s%s%s", (i == 1 ? "tagline = " : ""), footer[i], eol))
        emit("}" eol)
        print "tagline\t" ENVIRON["FILE"]
        written = 1
        gap = 1
        if (ENVIRON["TOP"] == "")
          next
      }
      gap {
        gap = 0
        if ($0 !~ /^[[:space:]]*\r?$/)
          emit(eol)
      }
      # Each mutopiamaintainer = "KEYS" before the first % of the line,
      # after the start of the line, an opening brace, or a space
      /mutopiamaintainer/ {
        code = $0
        comment = ""
        if ((percent = index(code, "%")) > 0) {
          comment = substr(code, percent)
          code = substr(code, 1, percent - 1)
        }
        rest = " " code
        code = ""
        while (match(rest, /[{[:space:]]mutopiamaintainer[[:space:]]*=[[:space:]]*"[^"]*"/)) {
          found = substr(rest, RSTART + 1, RLENGTH - 1)
          code = code substr(rest, 1, RSTART)
          rest = substr(rest, RSTART + RLENGTH)
          keys = found
          sub(/"$/, "", keys)
          sub(/.*"/, "", keys)
          if (keys in typesetters) {
            assignment = "maintainer = " typesetters[keys]
            if (index(ENVIRON["KEPT"], " mutopiamaintainer ") > 0)
              assignment = found " " assignment
            found = assignment
            print "maintainer\t" keys
          }
          code = code found
        }
        $0 = substr(code rest, 2) comment
      }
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
    ' "$names" "$typesetters" "$file"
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

# A piece that names its typesetters by their keys does so in a string that
# mutopiamaintainer = gives and closes before any % on its line, which the
# published source turns into maintainer, so it fails when a line of its
# files has mutopiamaintainer = without such a string, or mutopiamaintainer
# at its end, before any %.  Each such line goes to the log by the path of
# its file under the piece and its number, as in the source before
# convert-ly.
if [[ $status == ok ]]; then
  mapfile -t named < <(cd -- "$work/src/$name" &&
    LC_ALL=C grep --dereference-recursive --text --line-number --extended-regexp \
      --include='*.ly' --include='*.ily' --include='*.lyi' --exclude='.*' -- \
      '^([^%]*[{[:space:]])?(mutopiamaintainer[[:space:]]*(=[[:space:]]*("[^"%]*)?)?(%|$)|mutopiamaintainer[[:space:]]*=[[:space:]]*[^"[:space:]])' . |
    LC_ALL=C sed 's|^\./||' | cut --delimiter=: --fields=1,2 |
    LC_ALL=C sort --field-separator=: --key=1,1 --key=2,2n)
  if ((${#named[@]} > 0)); then
    printf '%s: give the typesetters as mutopiamaintainer = "KEYS", with their keys in catalog/typesetters.scm separated by commas, in place of this\n' "${named[@]}" >>"$log"
    status=failed
  fi
fi

# Names of the typesetters of each mutopiamaintainer field that a file of
# the piece sets with no % before it on its line, as lines of the keys as
# the field gives them, a tab, and the names quoted for a LilyPond string,
# which hold no tab.  The piece fails when the catalog lacks one of the
# keys.  Guile runs under LC_ALL=C, so that a locale that the C library
# lacks puts no warning into the log, and loads the catalog by the names
# of its files in catalog/, since it then takes paths for ASCII and could
# not open a file whose full path has other characters.
typesetters=$work/typesetters
: >"$typesetters"
if [[ $status == ok ]] &&
  ! { LC_ALL=C grep --dereference-recursive --text --no-filename --only-matching --extended-regexp \
    --include='*.ly' --include='*.ily' --include='*.lyi' --exclude='.*' -- \
    '^[^%]*mutopiamaintainer[^%]*' "$dir" |
    LC_ALL=C grep --text --only-matching --extended-regexp -- \
      '(^|[{[:space:]])mutopiamaintainer[[:space:]]*=[[:space:]]*"[^"]*"' || true; } |
  LC_ALL=C sed --regexp-extended 's/.*"([^"]*)"$/\1/' | LC_ALL=C sort --unique |
  { cd -- "$catalog" &&
    LC_ALL=C guile --no-auto-compile -c "$typesetter_names"; } \
    >"$typesetters" 2>>"$log"; then
  status=failed
fi

# Options that include the catalog of typesetters for every piece, and that
# of composers for a piece whose files set no composer
catalog_opts=(--include="$catalog" --define-default=include-settings="$catalog/typesetters.ily")
if ! sets_composer "$dir"; then
  catalog_opts+=(--define-default=include-settings="$catalog/composers.ily")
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
# as NAME before NAME-1 and NAME-Violin.  Each footer that
# catalog/footer.ily printed for a book of a score goes to $work/footers,
# after the path of the score file under the piece, the path of a score
# file that printed different footers goes to $work/differing, and the
# path relative to the piece of each file that LilyPond read before it
# wrote a book goes to $work/reads, after the path of the score file and
# before the file with the footer of the book, if it printed one.
first=
earliest=
: >"$work/footers"
: >"$work/differing"
: >"$work/reads"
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
      # LilyPond includes the files of -dinclude-settings before the score,
      # so that a tagline that a file of the score sets takes the place of
      # the one of catalog/footer.ily.  The catalog files go by their full
      # paths, so that no file of the piece with the same name takes their
      # place.  LilyPond gets a TMPDIR of its own, so that pieces engraved in
      # parallel share no temporary file.
      if ! (cd -- "$root" &&
        SOURCE_DATE_EPOCH=$epoch TMPDIR=$work/tmp \
          lilypond "${opts[@]}" \
          --define-default=include-settings="$catalog/footer.ily" "${catalog_opts[@]}" \
          --output="$work/$tag/$output" "$file" </dev/null) 2>>"$log"; then
        status=failed
        break 2
      fi
    done
    # Path of the score file under the piece, as find prints it
    path=$(realpath --canonicalize-missing --no-symlinks --relative-to="$dir" -- "$root/$file")
    while IFS= read -r base; do
      earliest=${earliest:-$base}
      [[ -n $first || ! -f $base.pdf ]] || first=$base
      printed=
      [[ ! -f $base.footer ]] || printed=$base.footer
      [[ -z $printed ]] || printf '%s\t%s\n' "$path" "$printed" >>"$work/footers"
      [[ ! -f $base.footers-differ ]] || printf '%s\n' "$path" >>"$work/differing"
      # Files that the book read, by their paths relative to the piece, from
      # the directory of the score unless absolute.  LilyPond gives a file
      # that it found in the directory of the score by its physical path, so
      # realpath resolves symbolic links in both paths, such as in a TMPDIR
      # that goes through one.
      mapfile -t sources <"$base.sources"
      for i in "${!sources[@]}"; do
        [[ ${sources[i]} == /* ]] || sources[i]=$root/${sources[i]}
      done
      ((${#sources[@]} == 0)) ||
        realpath --canonicalize-missing --relative-to="$dir" -- "${sources[@]}" |
        while IFS= read -r source; do
          printf '%s\t%s\t%s\n' "$path" "$source" "$printed"
        done >>"$work/reads"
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
  mapfile -t differing < <({
    differing_footers "$work/footers"
    cat -- "$work/differing"
  } | LC_ALL=C sort --unique)
  if ((${#differing[@]} > 0)); then
    printf '%s: the scores of this file print different footers, of which its published source can keep one\n' "${differing[@]}" >>"$log"
    status=failed
  fi
fi
if [[ $status == ok ]]; then
  mapfile -t overridden < <(read_footers "$work/footers" "$work/reads")
  if ((${#overridden[@]} > 0)); then
    printf '%s\n' "${overridden[@]}" | while IFS=$'\t' read -r path source; do
      printf '%s: reads the score file %s, whose footer its published source can print where a book of it prints another footer or none\n' "$path" "$source"
    done >>"$log"
    status=failed
  fi
fi
if [[ $status == ok ]]; then
  publish_headers "$work/src/$name" "$names" "$typesetters" "$work/footers" | LC_ALL=C sort --unique >"$work/written"
  mapfile -t unwritten < <(cut --fields=1 -- "$names" | LC_ALL=C comm -23 - "$work/written")
  if ((${#unwritten[@]} > 0)); then
    printf 'mutopiacomposer = "%s": no line of this form to write the composer from the catalog in place of\n' "${unwritten[@]}" >>"$log"
    status=failed
  fi
  mapfile -t untyped < <(LC_ALL=C sed 's/\t[^\t]*$//' -- "$typesetters" |
    LC_ALL=C comm -23 - <(sed --quiet 's/^maintainer\t//p' -- "$work/written"))
  if ((${#untyped[@]} > 0)); then
    printf 'mutopiamaintainer = "%s": no field of this form to write the names of the typesetters in place of\n' "${untyped[@]}" >>"$log"
    status=failed
  fi
  mapfile -t unfooted < <(cut --fields=1 -- "$work/footers" | LC_ALL=C sort --unique |
    LC_ALL=C comm -23 - <(sed --quiet 's/^tagline\t//p' -- "$work/written"))
  if ((${#unfooted[@]} > 0)); then
    printf '%s: no LilyPond file of the published source has this path, to write its footer into\n' "${unfooted[@]}" >>"$log"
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
