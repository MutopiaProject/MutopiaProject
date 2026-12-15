;;; Catalog of the archive, which site/haunt.scm builds the website from:
;;; the metadata of every piece, as build-aux/engrave-piece.sh writes it,
;;; joined with the composers, the typesetters, and the collections in
;;; catalog/.
;;; site/site.mk runs it from the root of the repository as
;;;
;;;   guile --no-auto-compile site/catalog.scm VERSION LIST
;;;
;;; where VERSION is the version of LilyPond and LIST a file that names the
;;; metadata of the pieces, separated by spaces.  It writes the catalog to
;;; standard output as an association list for read:
;;;
;;;   lilypond      VERSION
;;;   count         Number of the pieces that engraved
;;;   failed        Paths of the pieces that did not engrave
;;;   composers     Key of the composer of each piece and the name that the
;;;                 website shows for it
;;;   typesetters   Key of each typesetter of a piece, with the name and the
;;;                 website of their entry
;;;   unknown-typesetters
;;;                 Path of each piece whose maintainer field names someone
;;;                 whom no typesetter matches, followed by those names
;;;   styles        Styles of the pieces
;;;   instruments   Instruments of the pieces
;;;   collections   Key, title, and Mutopia IDs of each collection
;;;   pieces        Pieces that engraved
;;;
;;; A piece takes each field from the header field mutopiaX when it has
;;; text and from X otherwise, and its typesetters from the names in its
;;; maintainer field, as catalog/schema.scm matches them to the entries of
;;; catalog/typesetters.scm.  Names of an instrument or a style that
;;; differ only in case or punctuation take the spelling that most pieces
;;; use.  The lists are sorted, and the pieces by path.

(use-modules (ice-9 match)
             (ice-9 textual-ports)
             (srfi srfi-1)
             (srfi srfi-26))

;; The catalog and the metadata are UTF-8 whatever the locale
(fluid-set! %default-port-encoding "UTF-8")
(set-port-encoding! (current-output-port) "UTF-8")

(primitive-load "catalog/schema.scm")
(primitive-load "catalog/composers.scm")
(primitive-load "catalog/typesetters.scm")

;; Value of KEY in ALIST, or #f
(define (ref alist key)
  (let ((pair (assq key alist)))
    (and pair (cdr pair))))

;; Digits 0 to 9, without the other digits of Unicode
(define ascii-digits (ucs-range->char-set 48 58))

;; Strings sorted without duplicates
(define (sorted-unique strings)
  (fold-right (lambda (string rest)
                (if (and (pair? rest) (string=? string (car rest)))
                    rest
                    (cons string rest)))
              '()
              (sort strings string<?)))

;;; Composers

;; Year as its number in its era and the era.  A year is that of ISO 8601,
;; in which 0 is 1 BCE and -1 is 2 BCE.
(define (era year)
  (if (positive? year)
      (cons year "CE")
      (cons (- 1 year) "BCE")))

;; Year of birth or death as the shown name writes it without its era,
;; paired with the eras of its years, which are none when it is unknown
(define (year-part year)
  (define (number-text era) (number->string (car era)))
  (define (exact text era) (list text (cdr era) (cdr era)))
  (match year
    (#f (list "?"))
    ((? exact-integer?) (exact (number-text (era year)) (era year)))
    (('circa n) (exact (string-append "c." (number-text (era n))) (era n)))
    (('uncertain n) (exact (string-append (number-text (era n)) "?") (era n)))
    (('century hundreds)
     (let ((year (era (if (negative? hundreds)
                          (- 1 (* -100 hundreds))
                          (* 100 hundreds)))))
       (exact (string-append (number->string (quotient (car year) 100)) "??")
              year)))
    (('either n alt)
     (let ((year (era n))
           (alt (era alt)))
       (list (string-append
              (number-text year)
              (cond
               ;; Another year in the other era, after the era of the year
               ((not (string=? (cdr alt) (cdr year)))
                (string-append " " (cdr year) " or " (number-text alt)))
               ;; Last two digits of another year in the same century, as in
               ;; 1582/83
               ((= (quotient (car alt) 100) (quotient (car year) 100))
                (string-append
                 "/" (substring (number->string (+ 100 (remainder (car alt) 100)))
                                1)))
               (else (string-append " or " (number-text alt)))))
             (cdr year)
             (cdr alt))))))

;; Years as year-part writes them, with an en dash between them.  The
;; common era goes without saying: years before it take BCE once at the
;; end when all of them are, as in 128-51 BCE, and each year takes its era
;; otherwise, as in 10 BCE-30 CE.
(define (years parts)
  (let ((eras (delete-duplicates (append-map cdr parts))))
    (string-join
     (cond ((every (cut string=? <> "CE") eras) (map car parts))
           ((and (equal? eras '("BCE")) (pair? (cdr (last parts))))
            (append (map car (drop-right parts 1))
                    (list (string-append (car (last parts)) " BCE"))))
           (else
            (map (lambda (part)
                   (if (null? (cdr part))
                       (car part)
                       (string-append (car part) " " (last part))))
                 parts)))
     "–")))

;; Years of activity, a year or the first and the last year
(define (floruit-years value)
  (years (map (lambda (year)
                (let ((year (era year)))
                  (list (number->string (car year)) (cdr year))))
              (if (list? value) value (list value)))))

;; Name of a composer as the website shows it, from its entry in
;; catalog/composers.scm: the short name, then the real name behind a
;; pseudonym and the dates, each in parentheses
(define (shown-name entry)
  (define field (cut ref entry <>))
  (string-append
   (field 'short-name)
   (if (field 'real-name) (string-append " (" (field 'real-name) ")") "")
   (cond ((field 'undated) "")
         ((field 'floruit)
          => (match-lambda
               (('circa value) (string-append " (fl. c." (floruit-years value) ")"))
               (value (string-append " (fl. " (floruit-years value) ")"))))
         (else
          (string-append
           " ("
           (years (list (year-part (field 'born))
                        (if (field 'living) (list "") (year-part (field 'died)))))
           ")")))))

(define composer-names
  (map (match-lambda ((key . entry) (cons (symbol->string key) (shown-name entry))))
       (composer-entries)))

;;; Collections

;; Collections of catalog/collections.dat, one per line as KEY:TITLE:IDS
;; with the Mutopia IDs separated by commas.  A line in another form is
;; left out.
(define (collection-of line)
  (let* ((first (string-index line #\:))
         (last (string-rindex line #\:))
         (ids (and first (substring line (1+ last)))))
    (and first
         (> first 0)
         (> last first)
         (string-every (char-set-adjoin ascii-digits #\, #\space) ids)
         `((key . ,(substring line 0 first))
           (title . ,(string-trim (substring line (1+ first) last)))
           (ids . ,(filter-map (lambda (id)
                                 (and (string-any ascii-digits id)
                                      (string->number (string-trim-both id))))
                               (string-split ids #\,)))))))

(define collections
  (filter-map collection-of
              (string-split (call-with-input-file "catalog/collections.dat"
                              get-string-all)
                            #\newline)))

;;; Pieces

;; Text of the header field FIELD without trailing newlines, from mutopiaX
;; before X, or #f when neither has text
(define (header-text header field)
  (define (text name)
    (let ((value (ref header name)))
      (and value
           (let ((value (string-trim-right value #\newline)))
             (and (not (string-null? value)) value)))))
  (or (text (symbol-append 'mutopia (string->symbol
                                     (string-downcase (symbol->string field)))))
      (text field)))

;; Date of publication and Mutopia ID of a footer such as
;; Mutopia-2008/06/15-55, as the date in ISO 8601 and the ID, or #f
(define (publication footer)
  (define (digits? start count)
    (and (<= (+ start count) (string-length footer))
         (string-every ascii-digits footer start (+ start count))))
  (define (char-at? i char)
    (and (< i (string-length footer)) (char=? (string-ref footer i) char)))
  (define (at i)
    (and (digits? i 4) (char-at? (+ i 4) #\/)
         (digits? (+ i 5) 2) (char-at? (+ i 7) #\/)
         (digits? (+ i 8) 2) (char-at? (+ i 10) #\-)
         (digits? (+ i 11) 1)
         (let ((end (or (string-skip footer ascii-digits (+ i 11))
                        (string-length footer))))
           (cons (string-append (substring footer i (+ i 4)) "-"
                                (substring footer (+ i 5) (+ i 7)) "-"
                                (substring footer (+ i 8) (+ i 10)))
                 (string->number (substring footer (+ i 11) end))))))
  (let loop ((start 0))
    (let ((i (string-contains footer "Mutopia-" start)))
      (and i (or (at (+ i 8)) (loop (1+ i)))))))

;; Instruments of a piece, from the list in its header separated by commas.
;; A comma that a closing parenthesis follows before any opening one, as
;; in Voice (Soprano, Alto), stays in its name.
(define (instruments-of text)
  (define (split? i)
    (and (char=? (string-ref text i) #\,)
         (let ((next (string-index text (char-set #\( #\)) (1+ i))))
           (not (and next (char=? (string-ref text next) #\)))))))
  (let loop ((i (1- (string-length text))) (end (string-length text)) (names '()))
    (define (with-name start)
      (let ((name (string-trim-both (substring text start end))))
        (if (string-null? name) names (cons name names))))
    (cond ((< i 0) (with-name 0))
          ((split? i) (loop (1- i) i (with-name (1+ i))))
          (else (loop (1- i) end names)))))

;; Piece of the metadata META, with its instruments and style as given
(define (piece-of meta)
  (let* ((header (or (ref meta 'header) '()))
         (text (lambda fields (any (cut header-text header <>) fields)))
         (path (ref meta 'path))
         (footer (text 'footer))
         (published (and footer (publication footer)))
         (maintainer (text 'maintainer))
         (typesetters (if maintainer (maintainer-typesetters maintainer) '())))
    (filter
     cdr
     `((path . ,path)
       (name . ,(ref meta 'name))
       (composer . ,(car (string-split path #\/)))
       (title . ,(or (text 'title) (ref meta 'name)))
       (subtitle . ,(text 'subtitle))
       (opus . ,(text 'opus))
       (lyricist . ,(text 'lyricist 'poet))
       (instrument . ,(text 'instrument))
       (instruments . ,(instruments-of (or (text 'instrument) "")))
       (style . ,(text 'style))
       (source . ,(text 'source))
       (license . ,(text 'license 'licence 'copyright))
       (date . ,(text 'date))
       (metre . ,(text 'metre 'meter))
       (arranger . ,(text 'arranger))
       (maintainer . ,maintainer)
       ;; Keys of the typesetters, and the names that the catalog lacks
       (typesetters . ,(delete-duplicates
                        (filter-map (match-lambda
                                      ((_ . key) (and key (symbol->string key))))
                                    typesetters)))
       (other-typesetters . ,(delete-duplicates
                              (filter-map (match-lambda
                                            ((name . key) (and (not key) name)))
                                          typesetters)))
       (maintainer-web . ,(text 'maintainerWeb))
       (more-info . ,(text 'moreInfo))
       (last-updated . ,(text 'lastupdated))
       (footer . ,footer)
       (id . ,(and published (cdr published)))
       (published . ,(and published (car published)))
       (lilypond . ,(ref meta 'lilypond))
       (files . ,(ref meta 'files))
       (sizes . ,(ref meta 'sizes))))))

;; Spelling of each name, given one name for each use, as a hash table:
;; the spelling that most uses of its key take, and of those the last in
;; order
(define (spellings names)
  (define (key name)
    (string-join
     (string-tokenize (string-map (lambda (c)
                                    (if (char<=? #\A c #\Z) (char-downcase c) c))
                                  name)
                      (char-set-union (ucs-range->char-set 48 58)
                                      (ucs-range->char-set 97 123)))
     "-"))
  (let ((uses (make-hash-table))
        (table (make-hash-table)))
    (for-each (lambda (name)
                (hash-set! uses (key name) (cons name (hash-ref uses (key name) '()))))
              names)
    (hash-for-each
     (lambda (key group)
       (let* ((spellings (sorted-unique group))
              (uses-of (lambda (spelling) (count (cut string=? spelling <>) group)))
              (best (fold (lambda (spelling best)
                            (if (>= (uses-of spelling) (uses-of best)) spelling best))
                          (car spellings)
                          spellings)))
         (for-each (cut hash-set! table <> best) spellings)))
     uses)
    table))

(define metadata
  (map (cut call-with-input-file <> read)
       (string-tokenize (call-with-input-file (caddr (command-line))
                          get-string-all))))

(define engraved
  (sort (map piece-of (filter (lambda (meta) (eq? (ref meta 'status) 'ok))
                              metadata))
        (lambda (a b) (string<? (ref a 'path) (ref b 'path)))))

(define instrument-spellings
  (spellings (append-map (cut ref <> 'instruments) engraved)))

(define style-spellings
  (spellings (filter-map (cut ref <> 'style) engraved)))

;; Pieces with their spellings and collections
(define pieces
  (map (lambda (piece)
         (let ((id (ref piece 'id)))
           (map (match-lambda
                  (('instruments . names)
                   (cons 'instruments
                         (map (cut hash-ref instrument-spellings <>) names)))
                  (('style . style)
                   (cons 'style (hash-ref style-spellings style)))
                  (field field))
                (append
                 piece
                 `((collections
                    . ,(filter-map (lambda (collection)
                                     (and id
                                          (memv id (ref collection 'ids))
                                          (ref collection 'key)))
                                   collections)))))))
       engraved))

(write
 `((lilypond . ,(cadr (command-line)))
   (count . ,(length pieces))
   (failed . ,(sort (filter-map (lambda (meta)
                                  (and (not (eq? (ref meta 'status) 'ok))
                                       (ref meta 'path)))
                                metadata)
                    string<?))
   (composers . ,(map (lambda (key)
                        (cons key (or (assoc-ref composer-names key) key)))
                      (sorted-unique (map (cut ref <> 'composer) pieces))))
   (typesetters
    . ,(map (lambda (key)
              (cons key (filter (lambda (field) (memq (car field) '(name web)))
                                (assq-ref catalog-typesetters (string->symbol key)))))
            (sorted-unique (append-map (cut ref <> 'typesetters) pieces))))
   (unknown-typesetters
    . ,(filter-map (lambda (piece)
                     (let ((names (ref piece 'other-typesetters)))
                       (and (pair? names) (cons (ref piece 'path) names))))
                   pieces))
   (styles . ,(sorted-unique (filter-map (cut ref <> 'style) pieces)))
   (instruments . ,(sorted-unique (append-map (cut ref <> 'instruments) pieces)))
   (collections . ,collections)
   (pieces . ,pieces)))
(newline)
