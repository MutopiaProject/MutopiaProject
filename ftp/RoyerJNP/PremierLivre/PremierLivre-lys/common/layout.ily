%%% layout.ily
%%%
%%% Author: Nicolas Sceaux <nicolas.sceaux@free.fr>
%%%
%% Paper size
#(define-public *paper-size* (make-parameter 'a4))

%%% Paper size options:
%%% letter: Letter book option
%%% hardcover: Hardcover 210x273 book option
%%% otherwise: the paper-size option, A4 by default

#(set! paper-alist
       (cons '("hardcover" . (cons (* 209.55 mm) (* 273.1 mm)))
             paper-alist))

#(cond ((ly:get-option 'letter) (*paper-size* 'letter))
       ((ly:get-option 'hardcover) (*paper-size* 'hardcover))
       (else (*paper-size* (let ((size (ly:get-option 'paper-size)))
                             (if (symbol? size) size (string->symbol size))))))

#(set-default-paper-size (symbol->string (*paper-size*)))


\paper {
  %% Margins, line width
  left-margin = 12\mm
  right-margin = 12\mm
  #(define line-width (- paper-width (* 24 mm)))

  ragged-bottom = ##f
  ragged-last-bottom = ##f

  obsolete-between-system-space = 10 \mm  system-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space)  score-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space)
  obsolete-after-title-space = 5 \mm  markup-system-spacing.basic-distance = #(/ obsolete-after-title-space staff-space)
  obsolete-before-title-space = 10 \mm  score-markup-spacing.basic-distance = #(/ obsolete-before-title-space staff-space)
  obsolete-between-title-space = 2 \mm  markup-markup-spacing.basic-distance = #(/ obsolete-between-title-space staff-space)
  obsolete-between-system-padding = 4 \mm  system-system-spacing.padding = #(/ obsolete-between-system-padding staff-space)  score-system-spacing.padding = #(/ obsolete-between-system-padding staff-space)

}

\layout {
  #(define (compute-indent amount)
     (let ((indent (* amount mm)))
       (if (or (eqv? #t (ly:get-option 'ancient-style))
               (eqv? #t (ly:get-option 'non-incipit)))
           (begin ;(format #t "~% indent: ~a" indent)
             indent)
           (+ indent (* incipit-width mm)))))

  smallindent = #(compute-indent 10)
  noindent = #(compute-indent 0)
  largeindent = #(compute-indent 25)
  hugeindent = #(compute-indent 35)
  indent = \smallindent

  \context {
    \Score
    \name Score
    \override BarNumber.padding = #2
    \override InstrumentName.space-alist = #'((left-edge extra-space . 2.0))
    %\override VerticalAlignment.max-stretch = #ly:align-interface::calc-max-stretch
    \accepts "StaffGroupNoBar"
    skipBars = ##t
  }
  \context {
    \StaffGroup
    \name StaffGroupNoBar
    \description "Like StaffGroup, but without spanbar"
    \remove "Span_bar_engraver"
    \accepts "StaffGroupNoBracket"
    \accepts "StaffGroup"
    \accepts "ChoirStaff"
  }
  \context {
    \StaffGroup
    \name StaffGroupNoBracket
    \description "Like StaffGroup, but without brackets"
    \remove "System_start_delimiter_engraver"
  }
  \context {
    \ChoirStaff
    \consists "Instrument_name_engraver"
  }
  \context {
    \Staff
    \name Staff
    \override VerticalAxisGroup.minimum-Y-extent = #'(-4 . 4)
    %% Figured bass
    ignoreFiguredBassRest = ##f
    figuredBassAlterationDirection = #RIGHT
    \override BassFigureAlignment.stacking-dir = #UP
    \override BassFigureAlignmentPositioning.direction = #DOWN
  }
  RemoveEmptyStaffContext = \context {
    \Staff
    \override Beam.auto-knee-gap = #'()
    \override VerticalAxisGroup.remove-empty = ##t
    \override VerticalAxisGroup.minimum-Y-extent = #'(-4 . 4)
  }
  \context {
    \Staff
    \name SmallStaff
    \description "Staff with small notes"
    fontSize = #-2
    \override StaffSymbol.staff-space = #(magstep -2)
  }
}

pageBreakCond =
#(define-music-function (location parser paper-sizes) (list?)
   (if (memq (*paper-size*) paper-sizes)
       (make-music 'EventChord
                   'page-marker #t
                   'line-break-permission 'force
                   'page-break-permission 'force
                   'elements (list (make-music 'LineBreakEvent
                                               'break-permission 'force)
                                   (make-music 'PageBreakEvent
                                               'break-permission 'force)))
       (make-music 'Music 'void #t)))

noPageBreakCond =
#(define-music-function (location parser paper-sizes) (list?)
   (if (memq (*paper-size*) paper-sizes)
       (make-music 'EventChord
                   'page-marker #t
                   'page-break-permission 'forbid
                   'elements (list (make-music 'PageBreakEvent
                                               'break-permission '())))
       (make-music 'Music 'void #t)))

whenAfour =
#(define-music-function (location parser music) (ly:music?)
   (if (eqv? (*paper-size*) 'a4)
       music
       (make-music 'Music 'void #t)))
whenLetter =
#(define-music-function (location parser music) (ly:music?)
   (if (eqv? (*paper-size*) 'letter)
       music
       (make-music 'Music 'void #t)))
