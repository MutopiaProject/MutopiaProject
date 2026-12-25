%% Footer of the Mutopia Project on the last page of each score, as the
%% default tagline of the headers, from the fields maintainer, license,
%% publishDate, and mutopiaId of the header of the book or the
%% bookpart.  A header that sets a tagline of its own keeps it.
%% build-aux/engrave-piece.sh includes this file before each score of
%% every piece with -dinclude-settings, and writes the tagline into the
%% published source as LilyPond source, which then prints the same footer
%% without this file.  The footer is made from that source, so that the
%% two cannot differ.  When the bookparts of a book print footers that
%% differ only in the typesetter, the date, and the Mutopia ID, the
%% published source gets a form of the footer that reads these fields of
%% each bookpart with \fromproperty in place of their text, which prints
%% the same footers.
%%
%% The footer has two lines: the name of the project, the date and the
%% Mutopia ID, and the typesetter, then the full name of the license and
%% what the license allows, with a bullet, U+2022, where this example
%% has |:
%%
%%   Mutopia Project | 2008-06-15/55 | Typeset using LilyPond by Allen Garvin
%%   Creative Commons Zero v1.0 Universal | free to distribute, modify,
%%     and perform
%%
%% A piece not yet published has no date or ID.  The second line of a
%% license that mutopia-footer-licenses lacks is the text of the license
%% field alone, and a piece with no license field has no second line.

%% Full name, as the SPDX License List gives it, and address of the deed
%% of each license that the license field of a piece may give by its SPDX
%% identifier
#(define mutopia-footer-licenses
   '(("CC0-1.0" "Creative Commons Zero v1.0 Universal"
       "https://creativecommons.org/publicdomain/zero/1.0/")
     ("CC-BY-4.0" "Creative Commons Attribution 4.0 International"
       "https://creativecommons.org/licenses/by/4.0/")
     ("CC-BY-SA-4.0" "Creative Commons Attribution Share Alike 4.0 International"
       "https://creativecommons.org/licenses/by-sa/4.0/")))

%% Text of the header field NAME as PROPS give it, a number written out as
%% in the metadata, or "" when it has none
#(define (mutopia-footer-field props name)
   (let ((value (chain-assoc-get (symbol-append 'header: name) props #f)))
     (cond ((string? value) value)
           ((number? value) (number->string value))
           ((markup? value) (markup->string value #:props props))
           (else ""))))

%% TEXT as a LilyPond string, with a line break or a tab as an escape
#(define (mutopia-footer-string text)
   (call-with-output-string
    (lambda (port)
      (write-char #\" port)
      (string-for-each
       (lambda (char)
         (case char
           ((#\\ #\") (write-char #\\ port) (write-char char port))
           ((#\newline) (display "\\n" port))
           ((#\tab) (display "\\t" port))
           (else (write-char char port))))
       text)
      (write-char #\" port))))

%% LilyPond source of the footer of the header that PROPS hold: a line
%% that opens the markup, a line indented by two spaces for each line of
%% the footer, and a line with the closing brace.  With FIELDS, the source
%% reads the maintainer, publishDate, and mutopiaId fields with
%% \fromproperty in place of their text, split as the text would be
%% printed, so that it prints the same footer; it is #f when one of these
%% fields holds something other than a string or, for maintainer, the
%% names that catalog/typesetters.ily gives.
#(define (mutopia-footer-source props fields)
   (let* ((field (lambda (name) (mutopia-footer-field props name)))
          (str mutopia-footer-string)
          (property (lambda (name)
                      (string-append "\\fromproperty #'header:"
                                     (symbol->string name))))
          ;; Whether the field NAME holds a string, no value, or the names
          ;; of the typesetters that catalog/typesetters.ily gives, which
          ;; print as a string and become one in the published source
          (string-or-unset? (lambda (name)
                              (let ((value (chain-assoc-get
                                            (symbol-append 'header: name)
                                            props #f)))
                                (or (not value)
                                    (string? value)
                                    (and (pair? value)
                                         (null? (cdr value))
                                         (procedure? (car value))
                                         (eq? (procedure-name (car value))
                                              'catalog-typesetters-markup))))))
          (maintainer (field 'maintainer))
          (date (field 'publishDate))
          (id (field 'mutopiaId))
          (license (assoc (field 'license) mutopia-footer-licenses))
          (reference (cond ((string-null? date) "")
                           ((not fields)
                            (str (if (string-null? id)
                                     date
                                     (string-append date "/" id))))
                           ((string-null? id) (property 'publishDate))
                           (else (string-append
                                  "\\concat { " (property 'publishDate)
                                  " \"/\" " (property 'mutopiaId) " }"))))
          (bullet " \\char ##x2022 ")
          (typeset (string-append
                    "\"Typeset using\" \\with-url \"https://lilypond.org\" \"LilyPond\""
                    (cond ((string-null? maintainer) "")
                          ((not fields)
                           (string-append " " (str (string-append "by " maintainer))))
                          (else (string-append
                                 " \\concat { \"by \" " (property 'maintainer) " }")))))
          (first (string-append
                  "\\with-url \"https://www.mutopiaproject.org\" \"Mutopia Project\""
                  (if (string-null? reference) "" (string-append bullet reference))
                  bullet typeset))
          (second (cond (license
                         (string-append
                          "\\with-url " (str (caddr license)) " " (str (cadr license))
                          bullet (str "free to distribute, modify, and perform")))
                        ((string-null? (field 'license)) #f)
                        (else (str (field 'license))))))
     (and (or (not fields)
              (and (string-or-unset? 'maintainer)
                   (string-or-unset? 'publishDate)
                   (string-or-unset? 'mutopiaId)))
          (string-append
           "\\markup \\override #'(baseline-skip . 2.4) \\center-column {\n"
           "  \\small \\line { " first " }\n"
           (if second (string-append "  \\teeny \\line { " second " }\n") "")
           "}"))))

%% Source of the last footer that the scores printed, or #f, its form
%% that reads the fields, or #f, whether they printed different footers,
%% as bookparts with different fields do under a page footer that prints
%% the tagline of each, and whether the forms that read the fields differ
%% as well, or one of them is #f.  engrave-piece.sh reads them after
%% LilyPond has laid out the pages of each book, and then sets them back
%% to #f, so that they tell only of the bookparts of one book, and the
%% script compares the footers of the books itself.
#(define mutopia-footer-used #f)
#(define mutopia-footer-fields-used #f)
#(define mutopia-footers-differ #f)
#(define mutopia-footer-fields-differ #f)

#(define-markup-command (mutopia-footer layout props) ()
   (let ((source (mutopia-footer-source props #f))
         (fields (mutopia-footer-source props #t)))
     (if mutopia-footer-used
         (begin
          (if (not (string=? source mutopia-footer-used))
              (set! mutopia-footers-differ #t))
          (if (not (and fields
                        mutopia-footer-fields-used
                        (string=? fields mutopia-footer-fields-used)))
              (set! mutopia-footer-fields-differ #t))))
     (set! mutopia-footer-used source)
     (set! mutopia-footer-fields-used fields)
     (interpret-markup layout props
                       (ly:parse-string-expression (ly:parser-clone) source))))

\header {
  tagline = \markup \mutopia-footer
}
