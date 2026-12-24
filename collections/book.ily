\version "2.26.0"

%% Book of a collection, which collections/KEY/book.ly makes from the
%% score files of pieces under ftp/.  The book file includes this file,
%% gives the title of the PDF in the pdftitle field of a \header at the
%% top level, opens with a \bookpart that holds its title page and any
%% front matter, and names each score file with \piece and its path
%% relative to ftp/, as in
%%
%%   \piece "SorF/O1/sor_op1_1/sor_op1_1.ly"
%%
%% A book names score files, not pieces, so that it can take the score of
%% a piece without its parts.  make compiles it with --include=build/ly,
%% where build-aux/engrave-piece.sh keeps the copy of each piece that
%% LilyPond compiled after convert-ly, and includes catalog/footer.ily and
%% catalog/typesetters.ily, as for a piece, and catalog/composers.ily, as
%% for a piece whose files set no composer.  A book of pieces that need no
%% conversion compiles with --include=ftp in place of --include=build/ly.
%% The book sets no paper size, which make gives with
%% --define-default=paper-size.
%%
%% Each score file gives a bookpart, or one for each of its own bookparts
%% and \book blocks, which starts on a new page with the titles of its
%% header.  The page numbers run on through the book, and the footer of
%% each bookpart shows the copyright of its header on its first page and
%% the tagline on its last.  The scores, the header, and the \paper,
%% \layout, and \midi settings of a score file stay with it: its \layout
%% settings apply to its scores, and of its \paper settings only the staff
%% size, which goes to its scores, so that a paper size or margins that it
%% sets are left out.  A score that gives MIDI only is left out.  The
%% variables that a score file defines stay defined for the files after
%% it, which define their own.

\paper {
  %% Footer of titling-init.ly with the tagline on the last page of each
  %% bookpart, not of the book only
  oddFooterMarkup = \markup {
    \column {
      \fill-line {
        \if \on-first-page-of-part \fromproperty #'header:copyright
      }
      \fill-line {
        \if \on-last-page-of-part \fromproperty #'header:tagline
      }
    }
  }
}

%% Variables in which a score file keeps its scores, bookparts, \book
%% blocks, header, and settings, which \piece sets for each score file and
%% restores after it, with \piece itself, should a score file define a
%% variable of that name
#(define book-piece-state
   (list 'toplevel-scores 'toplevel-bookparts 'toplevel-book-handler
         '$defaultheader '$defaultpaper '$defaultlayout '$defaultmidi 'piece))

%% Module with the bindings of the modules HEADERS, of which a later one
%% takes the place of an earlier one, or #f when none is a module
#(define (book-merged-header headers)
   (let ((modules (filter module? headers)))
     (and (pair? modules)
          (let ((merged (make-module)))
            (for-each
             (lambda (header)
               (module-for-each
                (lambda (name variable)
                  (module-define! merged name (variable-ref variable)))
                header))
             modules)
            merged))))

%% Staff size of a score file whose \paper settings are PIECE-PAPER, or
%% #f when it is that of BOOK-PAPER, the paper of the book
#(define (book-piece-staff-height book-paper piece-paper)
   (let ((height (ly:output-def-lookup piece-paper 'staff-height)))
     (and (not (equal? height (ly:output-def-lookup book-paper 'staff-height)))
          height)))

%% Scores of SCORES that print.  A score that names no output definition
%% gets LAYOUT, the \layout settings of its file, as LilyPond would give
%% it, and each layout of a score that sets no staff size gets
%% STAFF-HEIGHT, unless it is #f, which its file sets in \paper and so
%% for the whole book.
#(define (book-printed-scores scores layout staff-height)
   (define (layout? def)
     (eq? (ly:output-def-lookup def 'output-def-kind) 'layout))
   (define (set-staff-height! def)
     (let ((scope (ly:output-def-scope def)))
       (if (not (module-local-variable scope 'staff-height))
           (layout-set-absolute-staff-size-in-module scope staff-height))))
   (filter-map
    (lambda (score)
      (if (ly:score? score)
          (begin
           (if (null? (ly:score-output-defs score))
               (ly:score-add-output-def! score (ly:output-def-clone layout)))
           (let ((layouts (filter layout? (ly:score-output-defs score))))
             (and (pair? layouts)
                  (begin
                   (if staff-height
                       (for-each set-staff-height! layouts))
                   score))))
          score))
    scores))

%% Bookpart of SCORES, a list with the last score first, with LAYOUT and
%% STAFF-HEIGHT for them, and with the headers HEADERS merged, or #f when
%% no score prints
#(define (book-part scores layout staff-height headers)
   (let ((printed (book-printed-scores scores layout staff-height))
         (header (book-merged-header headers)))
     (and (any ly:score? printed)
          (let ((part (ly:make-book-part printed)))
            (if header
                (ly:book-set-header! part header))
            part))))

%% Bookparts of BOOK, a book or a bookpart of a score file, with LAYOUT
%% and STAFF-HEIGHT for its scores, and with the headers HEADERS, its own,
%% and those of its bookparts merged
#(define (book-parts-of book layout staff-height headers)
   (let ((headers (append headers (list (ly:book-header book)))))
     (append
      (map (lambda (part)
             (book-part (ly:book-scores part) layout staff-height
                        (append headers (list (ly:book-header part)))))
           (reverse (ly:book-book-parts book)))
      (list (book-part (ly:book-scores book) layout staff-height headers)))))

%% Bookparts of the score file FILE, in the order of the file, then those
%% of its \book blocks
#(define (book-piece-parts file)
   (let ((saved (map (lambda (name) (cons name (ly:parser-lookup name)))
                     book-piece-state))
         (books '()))
     (ly:parser-define! 'toplevel-scores '())
     (ly:parser-define! 'toplevel-bookparts '())
     (ly:parser-define! 'toplevel-book-handler
                        (lambda (book) (set! books (cons book books))))
     (ly:parser-define! '$defaultheader #f)
     (for-each (lambda (name)
                 (ly:parser-define! name
                                    (ly:output-def-clone (ly:parser-lookup name))))
               '($defaultpaper $defaultlayout $defaultmidi))
     ;; Errors in the clone, such as a file that an include does not
     ;; find, fail the book as they would fail the piece
     (let ((clone (ly:parser-clone)))
       (ly:parser-parse-string clone (format #f "\\include ~s" file))
       (if (ly:parser-has-error? clone)
           (ly:parser-error (format #f "~a: errors in the score file" file))))
     (let* ((header (ly:parser-lookup '$defaultheader))
            (layout (ly:parser-lookup '$defaultlayout))
            (staff-height (book-piece-staff-height
                           (assq-ref saved '$defaultpaper)
                           (ly:parser-lookup '$defaultpaper)))
            (parts-of (lambda (book)
                        (book-parts-of book layout staff-height (list header))))
            (parts
             (append
              (append-map parts-of
                          (reverse (ly:parser-lookup 'toplevel-bookparts)))
              (list (book-part (ly:parser-lookup 'toplevel-scores)
                               layout staff-height (list header)))
              (append-map parts-of (reverse books)))))
       (for-each (lambda (binding)
                   (ly:parser-define! (car binding) (cdr binding)))
                 saved)
       (filter identity parts))))

piece =
#(define-void-function (file) (string?)
   "Add the scores of the score file @var{file} to the book, each
bookpart of it on a new page with the titles of its header."
   (let ((parts (book-piece-parts file)))
     (if (null? parts)
         (ly:warning "~a: no score to print" file))
     (for-each (ly:parser-lookup 'toplevel-bookpart-handler) parts)))
