%% Footer of the Mutopia Project on the last page of each score, as the
%% default tagline of the headers, from the fields maintainer, license,
%% publishDate, and mutopiaId of the header of the book or the
%% bookpart.  A header that sets a tagline of its own keeps it.
%% build-aux/engrave-piece.sh includes this file before each score of
%% every piece with -dinclude-settings, and writes the tagline into the
%% published source as LilyPond source, which then prints the same footer
%% without this file.  The footer is made from that source, so that the
%% two cannot differ.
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
%% the footer, and a line with the closing brace
#(define (mutopia-footer-source props)
   (let* ((field (lambda (name) (mutopia-footer-field props name)))
          (str mutopia-footer-string)
          (maintainer (field 'maintainer))
          (date (field 'publishDate))
          (id (field 'mutopiaId))
          (license (assoc (field 'license) mutopia-footer-licenses))
          (reference (cond ((string-null? date) "")
                           ((string-null? id) date)
                           (else (string-append date "/" id))))
          (bullet " \\char ##x2022 ")
          (typeset (string-append
                    "\"Typeset using\" \\with-url \"https://lilypond.org\" \"LilyPond\""
                    (if (string-null? maintainer)
                        ""
                        (string-append " " (str (string-append "by " maintainer))))))
          (first (string-append
                  "\\with-url \"https://www.mutopiaproject.org\" \"Mutopia Project\""
                  (if (string-null? reference) "" (string-append bullet (str reference)))
                  bullet typeset))
          (second (cond (license
                         (string-append
                          "\\with-url " (str (caddr license)) " " (str (cadr license))
                          bullet (str "free to distribute, modify, and perform")))
                        ((string-null? (field 'license)) #f)
                        (else (str (field 'license))))))
     (string-append
      "\\markup \\override #'(baseline-skip . 2.4) \\center-column {\n"
      "  \\small \\line { " first " }\n"
      (if second (string-append "  \\teeny \\line { " second " }\n") "")
      "}")))

%% Source of the last footer that the scores printed, or #f, and whether
%% they printed different footers, as books with different fields do, and
%% bookparts with different fields under a page footer that prints the
%% tagline of each.  engrave-piece.sh reads them after LilyPond has laid
%% out the pages of each book, and then sets the first back to #f, so
%% that the second tells only of bookparts, and the script compares the
%% footers of the books itself.
#(define mutopia-footer-used #f)
#(define mutopia-footers-differ #f)

#(define-markup-command (mutopia-footer layout props) ()
   (let ((source (mutopia-footer-source props)))
     (if (and mutopia-footer-used
              (not (string=? source mutopia-footer-used)))
         (set! mutopia-footers-differ #t))
     (set! mutopia-footer-used source)
     (interpret-markup layout props
                       (ly:parse-string-expression (ly:parser-clone) source))))

\header {
  tagline = \markup \mutopia-footer
}
