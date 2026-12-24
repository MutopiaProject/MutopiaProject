;;; Catalog of the archive, which site/haunt.scm builds the website from:
;;; the metadata of every piece, as build-aux/engrave-piece.sh writes it,
;;; joined with the composers, the typesetters, the instruments, the
;;; styles, and the collections in catalog/.
;;; site/site.mk runs it from the root of the repository as
;;;
;;;   guile --no-auto-compile site/catalog.scm VERSION LIST BOOKS
;;;
;;; where VERSION is the version of LilyPond, LIST a file that names the
;;; metadata of the pieces, and BOOKS a file that names the metadata of the
;;; books, as build-aux/engrave-book.sh writes it, each separated by spaces.
;;; It writes the catalog to standard output as an association list for
;;; read:
;;;
;;;   lilypond      VERSION
;;;   count         Number of the pieces that engraved
;;;   failed        Paths of the pieces that did not engrave
;;;   composers     Key of the composer of each piece and the name that the
;;;                 website shows for it
;;;   typesetters   Key of each typesetter of a piece, with the name and the
;;;                 website of their entry
;;;   unknown-typesetters
;;;                 Path of each piece whose mutopiamaintainer field gives a
;;;                 key, or whose maintainer field names someone, whom no
;;;                 typesetter matches, followed by those keys or names
;;;   instruments   Key of each instrument of a piece and its name
;;;   unknown-instruments
;;;                 Path of each piece whose instrument field matches no
;;;                 instrument, followed by the field
;;;   styles        Key of each style of a piece and its name
;;;   unknown-styles
;;;                 Path of each piece whose style field matches no style,
;;;                 followed by the field
;;;   collections   Key, title, and Mutopia IDs of each collection, its
;;;                 description when it has one, and the files and sizes
;;;                 of its book when the book engraved
;;;   pieces        Pieces that engraved
;;;
;;; A piece takes each field from the header field mutopiaX when it has
;;; text and from X otherwise, its typesetters from the keys in its
;;; mutopiamaintainer field, or else from the names in its maintainer
;;; field, as catalog/schema.scm matches them to the entries of
;;; catalog/typesetters.scm, and its instruments and styles from the words
;;; of its instrument and style fields, as catalog/schema.scm matches them
;;; to the entries of catalog/instruments.scm and catalog/styles.scm.  The
;;; lists are sorted, but the collections, which keep the order of
;;; catalog/collections.scm, and the pieces by path.

(use-modules (ice-9 match)
             (ice-9 textual-ports)
             (srfi srfi-1)
             (srfi srfi-26))

;; Catalog and metadata in UTF-8 whatever the locale
(fluid-set! %default-port-encoding "UTF-8")
(set-port-encoding! (current-output-port) "UTF-8")

(primitive-load "catalog/schema.scm")
(primitive-load "catalog/composers.scm")
(primitive-load "catalog/typesetters.scm")
(primitive-load "catalog/instruments.scm")
(primitive-load "catalog/styles.scm")
(primitive-load "catalog/collections.scm")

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

;; Years as year-part writes them, with an en dash, U+2013, between them.
;; The common era goes without saying: years before it take BCE once at
;; the end when all of them are, as for 128 and 51 BCE, and each year
;; takes its era otherwise, as for 10 BCE and 30 CE.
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
     "\u2013")))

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

;; Metadata of each book that engraved, by the key of its collection
(define books
  (filter-map (lambda (file)
                (let ((meta (call-with-input-file file read)))
                  (and (eq? (ref meta 'status) 'ok)
                       (cons (ref meta 'key) meta))))
              (string-tokenize (call-with-input-file (cadddr (command-line))
                                 get-string-all))))

;; Collections of catalog/collections.scm, each with its key as a string
;; and its book, whose PDFs go beside the page of the collection
(define collections
  (map (match-lambda
         ((key . entry)
          (let* ((key (symbol->string key))
                 (book (assoc-ref books key)))
            `((key . ,key)
              ,@entry
              ,@(if book
                    `((book (files . ,(ref book 'files))
                            (sizes . ,(ref book 'sizes))))
                    '())))))
       (collection-entries)))

;;; Pieces

;; Text of the header field FIELD without trailing newlines, from mutopiaX
;; before X, whatever the case of their names, or #f when neither has text.
;; An empty mutopiaX gives way to X, and a value of white space alone, as
;; in mutopiaopus = " ", gives no text, as on the old website.
(define (header-text header field)
  (define (text name)
    (any (match-lambda
           ((key . value)
            (and (string-ci=? (symbol->string key) name)
                 (let ((value (string-trim-right value #\newline)))
                   (and (not (string-null? value)) value)))))
         header))
  (let* ((name (symbol->string field))
         (value (or (text (string-append "mutopia" name)) (text name))))
    (and value (string-skip value char-set:whitespace) value)))

;; Text of the header field FIELD as header-text gives it, but only from the
;; field of that name in that case, as LilyPond reads it
(define (exact-header-text header field)
  (header-text (filter (lambda (entry) (eq? (car entry) field)) header) field))

;; Date of a publishDate field TEXT in ISO 8601, as in 2008-06-15, or #f.
;; The date is that of the last update of the piece, or of its publication
;; if it has had none.
(define (publication-date text)
  (and text (= (string-length text) 10)
       (string-every ascii-digits text 0 4) (char=? (string-ref text 4) #\-)
       (string-every ascii-digits text 5 7) (char=? (string-ref text 7) #\-)
       (string-every ascii-digits text 8 10)
       text))

;; Mutopia ID of a mutopiaId field TEXT of decimal digits, or #f
(define (mutopia-id text)
  (and text (not (string-null? text)) (string-every ascii-digits text)
       (string->number text)))

;; Field TEXT of the kind KIND, instrument or style, split as
;; category-parts splits it, with each key as a string, or #f for no TEXT
(define (parts-of kind text)
  (and text
       (map (match-lambda
              ((key . match) (cons (symbol->string key) match))
              (between between))
            (category-parts kind text))))

;; Keys of the matches in PARTS, each once
(define (keys-of parts)
  (delete-duplicates (filter-map (lambda (part) (and (pair? part) (car part)))
                                 (or parts '()))))

;; Piece of the metadata META
(define (piece-of meta)
  (let* ((header (or (ref meta 'header) '()))
         (text (lambda fields (any (cut header-text header <>) fields)))
         (path (ref meta 'path))
         (maintainer (text 'maintainer))
         ;; Typesetters, each a key or a name paired with the key of its
         ;; entry or #f: the keys in the mutopiamaintainer field, or else
         ;; the names in the maintainer field
         (typesetters
          (cond ((exact-header-text header 'mutopiamaintainer)
                 => (lambda (keys)
                      (map (lambda (key)
                             (cons key (and (typesetter-ref (string->symbol key) 'name)
                                            (string->symbol key))))
                           (maintainer-keys keys))))
                (maintainer (maintainer-typesetters maintainer))
                (else '())))
         (instrument-parts (parts-of 'instrument (text 'instrument)))
         (style-parts (parts-of 'style (text 'style))))
    (filter
     cdr
     `((path . ,path)
       (name . ,(ref meta 'name))
       (composer . ,(car (string-split path #\/)))
       (title . ,(or (text 'title) (ref meta 'name)))
       (subtitle . ,(text 'subtitle))
       (opus . ,(text 'opus))
       (lyricist . ,(text 'lyricist 'poet))
       ;; Instrument and style fields, each also as its parts, which join
       ;; into the field, and as the keys of their matches
       (instrument . ,(text 'instrument))
       (instrument-parts . ,instrument-parts)
       (instruments . ,(keys-of instrument-parts))
       (style . ,(text 'style))
       (style-parts . ,style-parts)
       (styles . ,(keys-of style-parts))
       (source . ,(text 'source))
       (license . ,(text 'license 'licence 'copyright))
       (date . ,(text 'date))
       (metre . ,(text 'metre 'meter))
       (arranger . ,(text 'arranger))
       (maintainer . ,maintainer)
       ;; Keys of the typesetters, and the keys or names that the catalog
       ;; lacks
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
       (id . ,(mutopia-id (text 'mutopiaId)))
       (footer-date . ,(publication-date (text 'publishDate)))
       (lilypond . ,(ref meta 'lilypond))
       (files . ,(ref meta 'files))
       (sizes . ,(ref meta 'sizes))))))

(define metadata
  (map (cut call-with-input-file <> read)
       (string-tokenize (call-with-input-file (caddr (command-line))
                          get-string-all))))

(define engraved
  (sort (map piece-of (filter (lambda (meta) (eq? (ref meta 'status) 'ok))
                              metadata))
        (lambda (a b) (string<? (ref a 'path) (ref b 'path)))))

;; Pieces with their collections
(define pieces
  (map (lambda (piece)
         (let ((id (ref piece 'id)))
           (append
            piece
            `((collections
               . ,(filter-map (lambda (collection)
                                (and id
                                     (memv id (ref collection 'ids))
                                     (ref collection 'key)))
                              collections))))))
       engraved))

;; Key of each instrument or style of the kind KIND of a piece, with its
;; name, from the keys of the pieces in their field FIELD
(define (used kind field)
  (map (lambda (key)
         (cons key (category-ref kind (string->symbol key) 'name)))
       (sorted-unique (append-map (cut ref <> field) pieces))))

;; Path of each piece whose field FIELD has text but no match in its
;; parts, the field PARTS, followed by the text
(define (unmatched field parts)
  (filter-map (lambda (piece)
                (and (ref piece field)
                     (null? (keys-of (ref piece parts)))
                     (list (ref piece 'path) (ref piece field))))
              pieces))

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
   (instruments . ,(used 'instrument 'instruments))
   (unknown-instruments . ,(unmatched 'instrument 'instrument-parts))
   (styles . ,(used 'style 'styles))
   (unknown-styles . ,(unmatched 'style 'style-parts))
   (collections . ,collections)
   (pieces . ,pieces)))
(newline)
