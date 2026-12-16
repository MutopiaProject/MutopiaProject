;;; -*- coding: utf-8 -*-
;;; Forms of the catalog of composers in composers.scm, which composers.ily
;;; loads for the scores and site/catalog.scm for the website, and of the
;;; catalog of typesetters in typesetters.scm, which site/catalog.scm
;;; loads, each after this file.  The typesetters come at the end of this
;;; file.  Each composer form adds an entry to catalog-composers under its
;;; key:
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
;;; is its own short name.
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
;;;                       as 1599 or 1601 otherwise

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
             ((circa uncertain century)
              (and (= (length value) 2) (exact-integer? (cadr value))))
             ((either)
              (and (= (length value) 3) (every exact-integer? (cdr value))))
             (else #f)))))

;; Whether VALUE is years of activity: a year, the first and the last
;; year, or either of these with circa
(define (floruit? value)
  (define (years? value)
    (or (exact-integer? value)
        (and (list? value)
             (= (length value) 2)
             (every exact-integer? value))))
  (or (years? value)
      (and (list? value)
           (= (length value) 2)
           (eq? (car value) 'circa)
           (years? (cadr value)))))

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
  (check (or (not real-name) (string? real-name))
         "the real name is not a string:" real-name)
  (check (or (not born) (year? born)) "born is not a year:" born)
  (check (or (not died) (year? died)) "died is not a year:" died)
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
;;; The name is how the website shows the typesetter.  The maintainer field
;;; of a piece names its typesetters, separated by commas, and, or &, each
;;; by the name of their entry or one of its other spellings, in which case
;;; and runs of spaces do not matter.  Notes in the field are left out: text
;;; in parentheses or angle brackets, such as an email address, and a
;;; closing et al.  The other fields are optional:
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
