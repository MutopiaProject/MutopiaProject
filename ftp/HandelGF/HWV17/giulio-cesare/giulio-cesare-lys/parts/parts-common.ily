\version "2.26.0"
#(use-modules (ice-9 optargs) (ice-9 ftw))

%% Custom figured bass
\include "../common/figured-bass.ily"

%% Misc commands
%% Shortcuts for including notes, lyrics, figures
%% Shortcuts for defining staves
\include "../common/commands.ily"

#(define *part-name* (make-parameter ""))

%% Directory above parts/, which holds the score directories
#(define scores-directory
   (dirname (dirname (canonicalize-path
                      (car (ly:input-file-line-char-column (*location*)))))))

%% Return the score directory of a part score identifier "A-SS-N" (act,
%% scene, number).  Its name starts with the letters for act A (0 is A),
%% scene SS (01 is A) and number N (1 is A), for example BABcesare for
%% "1-01-2".
#(define (part-score-directory score-id)
   (let* ((fields (map string->number (string-split score-id #\-)))
          (prefix (list->string
                   (map (lambda (n offset) (integer->char (+ n offset)))
                        fields
                        (list (char->integer #\A)
                              (1- (char->integer #\A))
                              (1- (char->integer #\A))))))
          (dirs (scandir scores-directory
                         (lambda (name) (string-prefix? prefix name)))))
     (if (pair? dirs)
         (car dirs)
         (begin
          (ly:warning "no score directory for ~a" score-id)
          prefix))))

setPartScore = #(define-music-function (name) (string?)
                  (*current-piece* (string-append scores-directory "/" (part-score-directory name)))
                  (make-music 'SequentialMusic 'void #t))

includePartScore = #(define-music-function (score-id part-name) (string? string?)
                      (parameterize ((*current-piece* (string-append scores-directory "/" (part-score-directory score-id)))
                                     (*part-name* (if (string-null? part-name)
                                                      ""
                                                      (string-append "-" part-name))))
                        (ly:parser-parse-string (ly:parser-clone)
                                                (string-append "\\include \""
                                                               (*current-piece*) "/score" (*part-name*) ".ily\""))
                        (make-music 'SequentialMusic 'void #t)))

%% The reduction scores call \includePageTweaks, which included the page
%% tweaks of a part, such as tweaks-reduction.ily, from the score
%% directory.  The sources have no such files, so it does nothing.
includePageTweaks = #(define-music-function () ()
                       (make-music 'SequentialMusic))

%% Tempo markups and rehearsal marks
%% Da Capo markups and rehearsal marks
%% Various markups and titling commands
\include "../common/marks.ily"

#(define-markup-command (piece paper props arg) (markup?)
   (interpret-markup paper props
                     (markup #:fill-line (#:fontsize 3 arg))))

#(define-markup-command (opus paper props arg) (markup?)
   (interpret-markup paper props
                     (markup #:fill-line (#:fontsize 2 arg #:null))))

%% Staff size
#(set-global-staff-size 16)

\paper {
  ragged-bottom = ##f
  ragged-last-bottom = ##t
  obsolete-between-system-space = 1.0  system-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space)  score-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space)
  print-page-number = ##t

  %% paper width: 210mm
  line-width = 170\mm
  left-margin = 20\mm
  right-margin = 20\mm

  scoreTitleMarkup = \markup \column {
    \fill-line {
      \when-property #'header:piece
      \piece \fromproperty #'header:piece
    }
    \fill-line {
      \when-property #'header:opus
      \opus \fromproperty #'header:opus
    }
  }
}

\layout {
  noindent = 0\mm
  smallindent = 10\mm
  largeindent = 25\mm
  indent = \largeindent

  \context {
    \Score
    \remove "Mark_engraver"
    \remove "Mark_tracking_translator"
    \override BarNumber.padding = #2
    \override InstrumentName.space-alist = #'((left-edge extra-space . 2.0))
    \accepts "OrchestraStaffGroup"
  }
  \context {
    \StaffGroup
    \name OrchestraStaffGroup
    \description "Like StaffGroup, but without spanbar"
    \remove "Span_bar_engraver"
    \accepts "InstrumentStaffGroup"
  }
  \context {
    \StaffGroup
    \name InstrumentStaffGroup
    \description "Like StaffGroup, but withut brackets"
    \remove "System_start_delimiter_engraver"
  }
  %% Marks are engraved per staff, only in the staves whose music has them
  \context {
    \Staff
    \consists "Mark_tracking_translator"
    \consists "Mark_engraver"
  }
  \context {
    \Lyrics
    \consists "Bar_engraver"
  }
}
