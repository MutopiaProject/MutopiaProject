%% Composer of each score from the catalog in composers.scm, by the key
%% in the mutopiacomposer field of its header, for a piece that sets no
%% composer of its own.  build-aux/engrave-piece.sh includes this file
%% before each score with -I catalog and -dinclude-settings, and writes
%% the names into the published source, which then compiles without the
%% catalog.  The catalog is loaded into a module of its own, so that its
%% definitions and the variables of a piece cannot clash.

#(define catalog-score-composer
   (let ((schema (ly:find-file "schema.scm"))
         (composers (ly:find-file "composers.scm"))
         (module (make-fresh-user-module)))
     (save-module-excursion
      (lambda ()
        (set-current-module module)
        (primitive-load schema)
        (primitive-load composers)))
     (module-ref module 'score-composer)))

%% Keys that the headers looked up in the catalog, in the order of their
%% first use, each paired with its name or with #f for a key that the
%% catalog lacks.  engrave-piece.sh reads them after LilyPond has set the
%% titles, which may come from the header of a book, a bookpart, or a
%% score.
#(define catalog-composers-used '())

#(define (catalog-composer-name props)
   (let* ((key (chain-assoc-get 'header:mutopiacomposer props #f))
          (name (and (string? key) (catalog-score-composer key))))
     (if (and (string? key)
              (not (string-null? key))
              (not (assoc key catalog-composers-used)))
         (set! catalog-composers-used
               (append catalog-composers-used (list (cons key name)))))
     (or name "")))

#(define-markup-command (catalog-composer layout props) ()
   #:as-string (catalog-composer-name props)
   (interpret-markup layout props (catalog-composer-name props)))

\header {
  composer = \markup \catalog-composer
}
