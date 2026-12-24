%% Typesetters of each score from the catalog in typesetters.scm, by the
%% keys in the mutopiamaintainer field of its header, which separates
%% them with commas, as in mutopiamaintainer = "ZedelerR, SawerC".  The
%% maintainer field that this file sets in the default header, which a
%% book copies and the headers of its bookparts and scores fall back to,
%% prints their names, as in Rune Zedeler and Chris Sawer, or nothing
%% when those headers give no such keys or the catalog lacks one of them.
%% A maintainer field that a header sets takes its place there and in the
%% headers that fall back to that one.  build-aux/engrave-piece.sh
%% includes this file before each score with --include and
%% -dinclude-settings, fails a piece whose files set maintainer or give a
%% key that the catalog lacks, and writes the names into the published
%% source, which then compiles without the catalog.  The catalog is
%% loaded into a module of its own, as in composers.ily.

#(define catalog-score-typesetters
   (let ((schema (ly:find-file "schema.scm"))
         (typesetters (ly:find-file "typesetters.scm"))
         (module (make-fresh-user-module)))
     (save-module-excursion
      (lambda ()
        (set-current-module module)
        (primitive-load schema)
        (primitive-load typesetters)))
     (module-ref module 'score-typesetters)))

#(define (catalog-typesetter-names props)
   (let ((keys (chain-assoc-get 'header:mutopiamaintainer props #f)))
     (or (and (string? keys) (catalog-score-typesetters keys)) "")))

%% Names of the typesetters, which catalog/footer.ily takes for a string,
%% since the markup prints one
#(define-markup-command (catalog-typesetters layout props) ()
   #:as-string (catalog-typesetter-names props)
   (interpret-markup layout props (catalog-typesetter-names props)))

\header {
  maintainer = \markup \catalog-typesetters
}

%% Same names for \maintainer in a header that sets mutopiamaintainer but
%% not maintainer, such as that of a bookpart or a score, which starts
%% empty where that of a book starts as a copy of this one.  The published
%% source has maintainer in place of mutopiamaintainer and lacks this
%% variable, so \maintainer compiles there only after mutopiamaintainer in
%% the same header, and gives the names from that header, where the
%% markup gives those of the bookpart or score that prints it.
maintainer = \markup \catalog-typesetters
