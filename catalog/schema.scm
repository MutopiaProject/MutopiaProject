;;; -*- coding: utf-8 -*-
;;; Forms of the catalogs of composers and typesetters in composers.scm and
;;; typesetters.scm, which composers.ily and typesetters.ily load for the
;;; scores and site/catalog.scm for the website, and of the catalogs of
;;; instruments, styles, and collections in instruments.scm, styles.scm,
;;; and collections.scm, which site/catalog.scm loads, each after this
;;; file.  The typesetters, the instruments and styles, and the
;;; collections come at the end of this file.  Each composer form adds an
;;; entry to catalog-composers under its key:
;;;
;;;   (composer BachJS "Johann Sebastian Bach" #:born 1685 #:died 1750)
;;;
;;; The name is what a score prints.  The short name, which the website
;;; shows, comes from it: the initials of the given names and the family
;;; name, as in J. S. Bach and C.-V. Alkan.  The family name is the last
;;; word of the name with the lowercase particles before it, as in Ludwig
;;; van Beethoven, unless #:family gives it, as in
;;;
;;;   (composer VaughanWilliamsR "Ralph Vaughan Williams"
;;;             #:family "Vaughan Williams" #:born 1872 #:died 1958)
;;;
;;; #:short gives a short name that the rule cannot derive, as for
;;; Friedrich II of Prussia.  A name that is already short, as J. S. Bach,
;;; is its own short name.  A name that the rule would misread in one of
;;; these ways stops the load: a given name that is not a capitalized
;;; word or an initial, such as a nickname in quotes, and a family name
;;; that ends with a suffix, such as Jr. or II, need #:short, and a
;;; lowercase word before a family name that begins with a capital, as
;;; in Pierre de La Rue, needs #:family.  A family name of several
;;; capitalized words, as Vaughan Williams, needs #:family as well,
;;; which the load cannot check.
;;;
;;; The other fields are optional:
;;;
;;;   #:real-name   Real name behind a pseudonym in the name
;;;   #:born        Year of birth
;;;   #:died        Year of death
;;;   #:living #t   Living composer, shown without a year of death
;;;   #:floruit     Years of activity in place of the dates: a year, the
;;;                 first and the last year as in '(1474 1507), or either
;;;                 of these with circa, as in (circa 1750)
;;;   #:undated #t  Collective name, such as Anonymous, shown without dates
;;;
;;; A composer without any of the last five fields has unknown dates,
;;; shown as ?.  A year is a signed year of the proleptic Gregorian
;;; calendar, numbered as in ISO 8601: 1 is 1 CE, 0 is 1 BCE, and -1 is
;;; 2 BCE.  It is either exact, as 1685, or one of these:
;;;
;;;   (circa 1582)        Shown as c.1582
;;;   (uncertain 1687)    Shown as 1687?
;;;   (century 15)        Hundreds of the year in its era, shown as 15??,
;;;                       and (century -2) as 2?? BCE
;;;   (either 1582 1583)  Shown as 1582/83 within the same century, and
;;;                       as 1599 or 1601 otherwise, the earlier year first
;;;
;;; A year of death before the year of birth stops the load, as do years
;;; of activity whose last year comes before the first.

(use-modules (srfi srfi-1))

;; Entries of the catalog, the last first: the key of each composer with
;; the fields of its entry as an association list
(define catalog-composers '())

;; Years that are not exact
(define (circa year) (list 'circa year))
(define (uncertain year) (list 'uncertain year))
(define (century hundreds) (list 'century hundreds))
(define (either year alt) (list 'either year alt))

;; Whether VALUE is a year, exact or not
(define (year? value)
  (or (exact-integer? value)
      (and (list? value)
           (pair? value)
           (case (car value)
             ((circa uncertain)
              (and (= (length value) 2) (exact-integer? (cadr value))))
             ((century)
              (and (= (length value) 2)
                   (exact-integer? (cadr value))
                   (not (zero? (cadr value)))))
             ((either)
              (and (= (length value) 3)
                   (every exact-integer? (cdr value))
                   (< (cadr value) (caddr value))))
             (else #f)))))

;; Whether VALUE is years of activity: a year, the first and the last
;; year, or either of these with circa
(define (floruit? value)
  (define (years? value)
    (or (exact-integer? value)
        (and (list? value)
             (= (length value) 2)
             (every exact-integer? value)
             (<= (car value) (cadr value)))))
  (or (years? value)
      (and (list? value)
           (= (length value) 2)
           (eq? (car value) 'circa)
           (years? (cadr value)))))

;; First and last year that the year VALUE can be, as a pair
(define (year-range value)
  (if (exact-integer? value)
      (cons value value)
      (let ((year (cadr value)))
        (case (car value)
          ((circa uncertain) (cons year year))
          ((century)
           (if (positive? year)
               (cons (* 100 year) (+ (* 100 year) 99))
               (cons (- (* 100 year) 98) (+ (* 100 year) 1))))
          ((either) (cons year (caddr value)))))))

;; Lowercase word before the last word of a name, such as van or de,
;; which belongs to the family name
(define (particle? word)
  (char-lower-case? (string-ref word 0)))

;; Given names and family name of NAME, as two lists of words, with the
;; family name FAMILY when it is not #f
(define (name-parts name family)
  (if family
      (values (string-tokenize
               (string-drop-right name (string-length family)))
              (string-tokenize family))
      (let* ((reversed (reverse (string-tokenize name)))
             (particles (take-while particle? (cdr reversed))))
        (values (reverse (drop (cdr reversed) (length particles)))
                (reverse (cons (car reversed) particles))))))

;; Initial of a given name, with one for each part of a hyphenated name,
;; as C.-V. for Charles-Valentin
(define (initial word)
  (string-join (map (lambda (part) (string (string-ref part 0) #\.))
                    (string-split word #\-))
               "-"))

;; Short name of NAME: the initials of its given names and its family name
(define (short-name name family)
  (call-with-values (lambda () (name-parts name family))
    (lambda (given surname)
      (string-join (append (map initial given) surname) " "))))

;; Whether the rule derives the short name of NAME as it should: each
;; given name is a capitalized word or an initial, such as J., or several
;; joined by hyphens, and the family name does not end with a suffix, such
;; as Jr. or II, or with a word that does not begin with a letter
(define (derivable? name family)
  (define (given-part? part)
    (and (> (string-length part) 0)
         (char-upper-case? (string-ref part 0))
         (or (string-every char-alphabetic? part)
             (and (= (string-length part) 2)
                  (char=? (string-ref part 1) #\.)))))
  (call-with-values (lambda () (name-parts name family))
    (lambda (given surname)
      (let ((word (last surname)))
        (and (every (lambda (name)
                      (every given-part? (string-split name #\-)))
                    given)
             (char-alphabetic? (string-ref word 0))
             (not (string-suffix? "." word))
             (not (string-every (char-set #\I #\V #\X #\L #\C) word)))))))

;; Entry of the composer KEY, a symbol, which the composer form adds after
;; it checks the fields
(define* (add-composer! key name
                        #:key family short real-name born died living
                        floruit undated)
  (define (check ok? message . irritants)
    (unless ok?
      (apply error
             (string-append "composer " (symbol->string key) ": " message)
             irritants)))
  (check (not (assq key catalog-composers)) "defined twice")
  (check (and (string? name) (pair? (string-tokenize name)))
         "the name is not a string of words:" name)
  (check (or (not family)
             (and (string? family)
                  (string-suffix? (string-append " " family) name)))
         "the family name is not the last words of the name:" family)
  (check (or (not short) (string? short)) "the short name is not a string:"
         short)
  (check (or short (derivable? name family))
         "the short name needs #:short or #:family:" name)
  (check (or (not real-name) (string? real-name))
         "the real name is not a string:" real-name)
  (check (or (not born) (year? born)) "born is not a year:" born)
  (check (or (not died) (year? died)) "died is not a year:" died)
  (check (or (not born) (not died)
             (<= (car (year-range born)) (cdr (year-range died))))
         "the year of death comes before the year of birth:" born died)
  (check (boolean? living) "living is not #t or #f:" living)
  (check (not (and living died)) "a living composer has no year of death")
  (check (or (not floruit) (floruit? floruit))
         "floruit is not years of activity:" floruit)
  (check (not (and floruit (or born died living)))
         "floruit takes the place of the dates")
  (check (boolean? undated) "undated is not #t or #f:" undated)
  (check (not (and undated (or born died living floruit)))
         "an undated composer has no dates")
  (set! catalog-composers
        (acons key
               (filter cdr
                       `((name . ,name)
                         (short-name . ,(or short (short-name name family)))
                         (real-name . ,real-name)
                         (born . ,born)
                         (died . ,died)
                         (living . ,living)
                         (floruit . ,floruit)
                         (undated . ,undated)))
               catalog-composers)))

;; Entry of the composer KEY, as in the example at the top
(define-syntax-rule (composer key name arg ...)
  (add-composer! 'key name arg ...))

;; Entries in the order of composers.scm
(define (composer-entries)
  (reverse catalog-composers))

;; Field of the composer KEY, a symbol or a string, or #f
(define (composer-ref key field)
  (let ((entry (assq-ref catalog-composers
                         (if (string? key) (string->symbol key) key))))
    (and entry (assq-ref entry field))))

;; Name that a score prints for the composer KEY, or #f for a key that the
;; catalog lacks.  Every score takes it from here, so that how the scores
;; name the composers is decided in this one place.
(define (score-composer key)
  (composer-ref key 'name))

;;; Typesetters
;;;
;;; Each typesetter form in typesetters.scm adds an entry to
;;; catalog-typesetters under its key, which is the family name and the
;;; initials of the given names, as for a composer:
;;;
;;;   (typesetter LarsenG "Glen Larsen")
;;;
;;; The name is what the scores print and how the website shows the
;;; typesetter.  The mutopiamaintainer field of a piece names its
;;; typesetters by their keys, separated by commas, as in
;;;
;;;   mutopiamaintainer = "ZedelerR, SawerC"
;;;
;;; A piece without that field may still name them in its maintainer
;;; field, separated by commas, and, or &, each by the name of their entry
;;; or one of its other spellings, in which case and runs of spaces do not
;;; matter.  Notes in that field are left out: text in parentheses or
;;; angle brackets, such as an email address, and a closing et al.  The
;;; other fields are optional:
;;;
;;;   #:spellings   Other names that headers give the typesetter, as in
;;;                 '("Bjorn Sothmann")
;;;   #:web         Address of the website of the typesetter, from http://
;;;                 or https://

;; Entries of the catalog of typesetters, the last first, as for the
;; composers
(define catalog-typesetters '())

;; Key of each name and spelling of a typesetter, as a hash table from the
;; name as typesetter-name-key gives it
(define typesetter-keys (make-hash-table))

;; NAME as the catalog compares it, without case and with each run of
;; spaces made one
(define (typesetter-name-key name)
  (string-join (string-tokenize (string-downcase name)) " "))

;; Entry of the typesetter KEY, a symbol, which the typesetter form adds
;; after it checks the fields
(define* (add-typesetter! key name #:key (spellings '()) web)
  (define (check ok? message . irritants)
    (unless ok?
      (apply error
             (string-append "typesetter " (symbol->string key) ": " message)
             irritants)))
  (check (not (assq key catalog-typesetters)) "defined twice")
  (check (and (string? name) (pair? (string-tokenize name)))
         "the name is not a string of words:" name)
  (check (and (list? spellings)
              (every (lambda (spelling)
                       (and (string? spelling) (pair? (string-tokenize spelling))))
                     spellings))
         "the spellings are not a list of strings of words:" spellings)
  (check (or (not web)
             (and (string? web)
                  (or (string-prefix? "http://" web)
                      (string-prefix? "https://" web))))
         "web is not an address from http:// or https://:" web)
  (for-each (lambda (text)
              (let ((other (hash-ref typesetter-keys (typesetter-name-key text))))
                (check (equal? (map typesetter-name-key (maintainer-names text))
                               (list (typesetter-name-key text)))
                       "a maintainer field splits the name or spelling:" text)
                (check (not (eq? other key))
                       "the name or a spelling is given twice:" text)
                (check (not other) "another typesetter has the name or spelling:"
                       text other)
                (hash-set! typesetter-keys (typesetter-name-key text) key)))
            (cons name spellings))
  (set! catalog-typesetters
        (acons key
               (filter cdr
                       `((name . ,name)
                         (spellings . ,(and (pair? spellings) spellings))
                         (web . ,web)))
               catalog-typesetters)))

;; Entry of the typesetter KEY, as in the example above
(define-syntax-rule (typesetter key name arg ...)
  (add-typesetter! 'key name arg ...))

;; Entries in the order of typesetters.scm
(define (typesetter-entries)
  (reverse catalog-typesetters))

;; Field of the typesetter KEY, a symbol, or #f
(define (typesetter-ref key field)
  (let ((entry (assq-ref catalog-typesetters key)))
    (and entry (assq-ref entry field))))

;; Keys in the mutopiamaintainer field TEXT, which separates them with
;; commas, as strings without the spaces around them
(define (maintainer-keys text)
  (map (lambda (key) (string-trim-both key char-set:whitespace))
       (string-split text #\,)))

;; Keys in the mutopiamaintainer field TEXT that the catalog lacks, as
;; strings, among them an empty key, as of a field that ends with a comma
(define (unknown-maintainer-keys text)
  (remove (lambda (key) (typesetter-ref (string->symbol key) 'name))
          (maintainer-keys text)))

;; Name that a score prints for the typesetters whose keys the
;; mutopiamaintainer field TEXT gives, as in Rune Zedeler and Chris Sawer
;; or Bas Wassink, Glen Larsen, and Urs Metzger, or #f when the catalog
;; lacks one of the keys.  Every score takes it from here, as for the
;; composers.
(define (score-typesetters text)
  (and (null? (unknown-maintainer-keys text))
       (let ((names (map (lambda (key) (typesetter-ref (string->symbol key) 'name))
                         (maintainer-keys text))))
         (case (length names)
           ((1) (car names))
           ((2) (string-append (car names) " and " (cadr names)))
           (else (string-append (string-join (drop-right names 1) ", ")
                                ", and " (last names)))))))

;; TEXT without its notes: the text in parentheses or angle brackets and a
;; closing et al.
(define (without-notes text)
  (let loop ((chars (string->list text)) (depth 0) (kept '()))
    (cond ((null? chars)
           (let ((words (string-tokenize (list->string (reverse kept)))))
             (string-join (if (and (>= (length words) 2)
                                   (member (string-downcase
                                            (string-join (take-right words 2) " "))
                                           '("et al." "et al")))
                              (drop-right words 2)
                              words)
                          " ")))
          ((memv (car chars) '(#\( #\<)) (loop (cdr chars) (1+ depth) kept))
          ((and (memv (car chars) '(#\) #\>)) (positive? depth))
           (loop (cdr chars) (1- depth) kept))
          ((positive? depth) (loop (cdr chars) depth kept))
          (else (loop (cdr chars) depth (cons (car chars) kept))))))

;; Names in the maintainer field TEXT, which separates them with commas,
;; and, or &, without its notes
(define (maintainer-names text)
  (append-map
   (lambda (part)
     (let loop ((words (string-tokenize part)) (name '()) (names '()))
       (define (with-name)
         (if (null? name)
             names
             (cons (string-join (reverse name) " ") names)))
       (cond ((null? words) (reverse (with-name)))
             ((string-ci=? (car words) "and") (loop (cdr words) '() (with-name)))
             (else (loop (cdr words) (cons (car words) name) names)))))
   (append-map (lambda (part) (string-split part #\&))
               (string-split (without-notes text) #\,))))

;; Names of the typesetters in the maintainer field TEXT, each paired with
;; the key of its entry or with #f for a name that the catalog lacks.  A
;; field that holds only notes, such as an email address in angle
;; brackets, is one name that the catalog lacks.
(define (maintainer-typesetters text)
  (let ((names (maintainer-names text))
        (words (string-tokenize text)))
    (map (lambda (name)
           (cons name (hash-ref typesetter-keys (typesetter-name-key name))))
         (if (and (null? names) (pair? words))
             (list (string-join words " "))
             names))))

;;; Instruments and styles
;;;
;;; Each instrument form in instruments.scm and style form in styles.scm
;;; adds an entry to the category of its kind, instrument or style, under
;;; its key:
;;;
;;;   (instrument DoubleBass "Double Bass" #:spellings '("Violone"))
;;;   (style Romantic "Romantic" #:spellings '("Romanticism"))
;;;
;;; The name is how the website shows the instrument or style, and the
;;; optional #:spellings are other words for it in the headers.  The
;;; instrument field of a piece names its instruments in free text, as in
;;; Voice (SATB) and Organ or Piano, and the style field its styles, so
;;; that a piece takes every instrument and style whose name or spelling
;;; its field holds.  A name or spelling matches a run of whole words,
;;; which are runs of letters and digits, without regard to case, and its
;;; last word also matches with s or es after it, as Violins matches
;;; Violin.  Where matches overlap, the one that starts first wins, and of
;;; those the longest, so that Viola da gamba can be a viol and not a
;;; viola.

;; Entries of each kind, the last first, as a hash table from the kind
(define catalog-categories (make-hash-table))

;; Key of each name and spelling, as a hash table from the kind paired
;; with the words of the name or spelling
(define category-keys (make-hash-table))

;; Names and spellings of each kind as category-parts tries them, which
;; add-category! clears and category-phrases fills in again
(define category-phrase-lists (make-hash-table))

;; Words of TEXT, each as a list of the word in lower case and its start
;; and end in TEXT
(define (text-words text)
  (let loop ((i 0) (start #f) (words '()))
    (define (with-word)
      (if start
          (cons (list (string-downcase (substring text start i)) start i) words)
          words))
    (cond ((= i (string-length text)) (reverse (with-word)))
          ((let ((char (string-ref text i)))
             (or (char-alphabetic? char) (char-numeric? char)))
           (loop (1+ i) (or start i) words))
          (else (loop (1+ i) #f (with-word))))))

;; Words of TEXT in lower case, without their places
(define (phrase-words text)
  (map car (text-words text)))

;; Entry of the instrument or style KEY, a symbol, of the kind KIND, which
;; the instrument and style forms add after they check the fields
(define* (add-category! kind key name #:key (spellings '()))
  (define entries (hash-ref catalog-categories kind '()))
  (define (check ok? message . irritants)
    (unless ok?
      (apply error
             (string-append (symbol->string kind) " " (symbol->string key) ": "
                            message)
             irritants)))
  (check (not (assq key entries)) "defined twice")
  (check (and (string? name) (pair? (text-words name)))
         "the name is not a string of words:" name)
  (check (and (list? spellings)
              (every (lambda (spelling)
                       (and (string? spelling) (pair? (text-words spelling))))
                     spellings))
         "the spellings are not a list of strings of words:" spellings)
  (for-each (lambda (text)
              (let* ((id (cons kind (phrase-words text)))
                     (other (hash-ref category-keys id)))
                (check (not (eq? other key))
                       "the name or a spelling is given twice:" text)
                (check (not other)
                       (string-append "another " (symbol->string kind)
                                      " has the name or spelling:")
                       text other)
                (hash-set! category-keys id key)))
            (cons name spellings))
  (hash-remove! category-phrase-lists kind)
  (hash-set! catalog-categories kind
             (acons key
                    (filter cdr
                            `((name . ,name)
                              (spellings . ,(and (pair? spellings) spellings))))
                    entries)))

;; Entries of an instrument or a style, as in the examples above
(define-syntax-rule (instrument key name arg ...)
  (add-category! 'instrument 'key name arg ...))
(define-syntax-rule (style key name arg ...)
  (add-category! 'style 'key name arg ...))

;; Entries of the kind KIND in the order of their file
(define (category-entries kind)
  (reverse (hash-ref catalog-categories kind '())))

;; Field of the instrument or style KEY, a symbol, of the kind KIND, or #f
(define (category-ref kind key field)
  (let ((entry (assq-ref (hash-ref catalog-categories kind '()) key)))
    (and entry (assq-ref entry field))))

;; Words of each name and spelling of the kind KIND, paired with its key,
;; the most words first
(define (category-phrases kind)
  (or (hash-ref category-phrase-lists kind)
      (let ((phrases
             (stable-sort
              (append-map (lambda (entry)
                            (map (lambda (text) (cons (phrase-words text) (car entry)))
                                 (cons (assq-ref (cdr entry) 'name)
                                       (or (assq-ref (cdr entry) 'spellings) '()))))
                          (category-entries kind))
              (lambda (a b) (> (length (car a)) (length (car b)))))))
        (hash-set! category-phrase-lists kind phrases)
        phrases)))

;; Whether WORD of a field matches the word PHRASE-WORD of a name or
;; spelling, with s or es after it when it is the LAST word
(define (word-matches? word phrase-word last)
  (or (string=? word phrase-word)
      (and last
           (or (string=? word (string-append phrase-word "s"))
               (string=? word (string-append phrase-word "es"))))))

;; TEXT of a field split into the text between its matches, as strings,
;; and each match, as its key of the kind KIND paired with its text.  The
;; parts join into TEXT.
(define (category-parts kind text)
  (let* ((words (list->vector (text-words text)))
         (count (vector-length words))
         (phrases (category-phrases kind)))
    ;; Key and number of words of the longest match at the word I, or #f
    (define (match-at i)
      (any (lambda (phrase)
             (let ((n (length (car phrase))))
               (and (<= (+ i n) count)
                    (every (lambda (phrase-word j)
                             (word-matches? (car (vector-ref words (+ i j)))
                                            phrase-word
                                            (= j (1- n))))
                           (car phrase)
                           (iota n))
                    (cons (cdr phrase) n))))
           phrases))
    (let loop ((i 0) (from 0) (parts '()))
      (define (with-text end)
        (if (< from end) (cons (substring text from end) parts) parts))
      (if (= i count)
          (reverse (with-text (string-length text)))
          (let ((match (match-at i)))
            (if match
                (let ((start (cadr (vector-ref words i)))
                      (end (caddr (vector-ref words (+ i (cdr match) -1)))))
                  (loop (+ i (cdr match))
                        end
                        (cons (cons (car match) (substring text start end))
                              (with-text start))))
                (loop (1+ i) from parts)))))))

;;; Collections
;;;
;;; Each collection form in collections.scm adds an entry to
;;; catalog-collections under its key:
;;;
;;;   (collection bachfr "J. S. Bach's French Suites" #:ids '(100 99 1935))
;;;
;;; The title is how the website shows the collection, and #:ids lists the
;;; Mutopia IDs of its pieces, each once.  A piece may belong to more than
;;; one collection.  The optional #:description describes the collection
;;; as a list of SXML nodes, as in
;;;
;;;   #:description '((p "The pieces of F. Sor's " (i "Opus 1") "."))

;; Entries of the catalog of collections, the last first, as for the
;; composers
(define catalog-collections '())

;; Whether NODE is a node of SXML: a string, or a list of a symbol, which
;; names an element or is @ for the attributes, and nodes
(define (sxml-node? node)
  (or (string? node)
      (and (pair? node)
           (list? node)
           (symbol? (car node))
           (every sxml-node? (cdr node)))))

;; Entry of the collection KEY, a symbol, which the collection form adds
;; after it checks the fields
(define* (add-collection! key title #:key (ids '()) description)
  (define (check ok? message . irritants)
    (unless ok?
      (apply error
             (string-append "collection " (symbol->string key) ": " message)
             irritants)))
  (check (not (assq key catalog-collections)) "defined twice")
  (check (and (string? title) (pair? (string-tokenize title)))
         "the title is not a string of words:" title)
  (check (and (pair? ids)
              (list? ids)
              (every (lambda (id) (and (exact-integer? id) (positive? id))) ids))
         "the IDs are not a list of Mutopia IDs:" ids)
  (check (= (length ids) (length (delete-duplicates ids)))
         "an ID is given twice:" ids)
  (check (or (not description)
             (and (pair? description)
                  (list? description)
                  (every sxml-node? description)))
         "the description is not a list of SXML nodes:" description)
  (set! catalog-collections
        (acons key
               `((title . ,title)
                 (ids . ,ids)
                 ,@(if description `((description . ,description)) '()))
               catalog-collections)))

;; Entry of the collection KEY, as in the example above
(define-syntax-rule (collection key title arg ...)
  (add-collection! 'key title arg ...))

;; Entries in the order of collections.scm
(define (collection-entries)
  (reverse catalog-collections))
