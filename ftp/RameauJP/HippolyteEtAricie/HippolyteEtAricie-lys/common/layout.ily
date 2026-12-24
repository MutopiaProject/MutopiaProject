%%% layout.ily
%%%
%%% Author: Nicolas Sceaux <nicolas.sceaux@free.fr>
%%%
%% Paper size
#(use-modules (srfi srfi-39))
#(define-public *paper-size* (make-parameter 'a4))

%%% Paper size options:
%%% letter: Letter book option
%%% relied-book: Relied 210x273 book option
%%% otherwise: the paper-size option, A4 by default

#(set! paper-alist
       (cons '("relied-book" . (cons (* 209.55 mm) (* 273.1 mm)))
             paper-alist))

#(cond ((ly:get-option 'letter) (*paper-size* 'letter))
       ((ly:get-option 'relied-book) (*paper-size* 'relied-book))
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

  oddFooterMarkup = \markup \column {
    \fill-line {
      %% put copyright only on pagenr. 1
      \on-the-fly #(lambda (layout props arg)
                     (if (and (= 1 (chain-assoc-get 'page:page-number props -1))
                              (not (and (chain-assoc-get 'page:is-bookpart-last-page props #f)
                                        (chain-assoc-get 'page:is-last-bookpart props #f))))
                         (interpret-markup layout props arg)
                         empty-stencil))
      \fromproperty #'header:longcopyright
    }
    \fill-line {
      %% put tagline on last page
      \on-the-fly #(lambda (layout props arg)
                     (if (and (chain-assoc-get 'page:is-bookpart-last-page props #f)
                              (chain-assoc-get 'page:is-last-bookpart props #f))
                         (interpret-markup layout props arg)
                         empty-stencil))
      \fill-line { \fromproperty #'header:tagline }
    }
  }
  evenFooterMarkup = \markup \column {
    \fill-line {
      %% put notice on second page
      \on-the-fly #(lambda (layout props arg)
                     (if (= 2 (chain-assoc-get 'page:page-number props -1))
                         (interpret-markup layout props arg)
                         empty-stencil))
      \fill-line { \fromproperty #'header:notes }
    }
    \fill-line {
      %% put tagline on last page
      \on-the-fly #(lambda (layout props arg)
                     (if (and (chain-assoc-get 'page:is-bookpart-last-page props #f)
                              (chain-assoc-get 'page:is-last-bookpart props #f))
                         (interpret-markup layout props arg)
                         empty-stencil))
      \fill-line { \fromproperty #'header:tagline }
    }
  }

  tocTitle = "TABLE DES MATIÈRES"
}

\layout {
  #(define (compute-indent amount)
     (let ((indent (* amount mm)))
       (if (eqv? #t (ly:get-option 'ancient-style))
           indent
           (+ indent (* incipit-width mm)))))

  smallindent = #(compute-indent 10)
  noindent = #(compute-indent 0)
  largeindent = #(compute-indent 25)
  indent = \smallindent
  small-indent = 5\mm

  \context {
    \Score
    \override BarNumber.padding = #2
    \override InstrumentName.space-alist = #'((left-edge extra-space . 2.0))
    \accepts "StaffGroupNoBar"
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

%% Custom staff groups in MIDI output
\midi {
  \context {
    \Score
    \accepts "StaffGroupNoBar"
  }
  \context {
    \StaffGroup
    \name StaffGroupNoBar
    \accepts "StaffGroupNoBracket"
    \accepts "StaffGroup"
    \accepts "ChoirStaff"
  }
  \context {
    \StaffGroup
    \name StaffGroupNoBracket
  }
}

\header {
  maintainer = "Nicolas Sceaux"
  maintainerEmail = "nicolas.sceaux@free.fr"
  maintainerWeb = "http://nicolas.sceaux.free.fr"
  copyright = \markup \copyright
  longcopyright = \markup \center-column {
    \line { \copyright \hspace #-1 . }
    \line { Licensed under the Creative Commons Attribution 3.0 License }
  }

  tagline = \markup {
    \override #'(box-padding . 1.0) \override #'(baseline-skip . 2.7)
    \box \center-column {
      \small \line {
        \copyright
        \with-url "http://nicolas.sceaux.free.fr" \teeny "<nicolas.sceaux@free.fr>"
        \hspace #-1 .
        Typeset using \with-url "http://www.LilyPond.org"
        \line { \teeny www. \hspace #-1.0 LilyPond \hspace #-1.0 \teeny .org }
        $(string-append "version " (lilypond-version)) \hspace #-1 .
      }
      \small \line {
        Sheet music from \with-url "http://www.MutopiaProject.org"
        \concat { \teeny www. MutopiaProject \teeny .org }
        and \with-url "http://nicolas.sceaux.free.fr"
        nicolas.sceaux.free.fr
      }
      \small \line {
        \italic Free to download, with the \italic freedom
        to distribute, modify and perform.
      }
      \teeny \line {
        Licensed under the Creative Commons Attributio 3.0 License,
        for details see: \hspace #-0.5
        \with-url "http://creativecommons.org/licenses/by/3.0"
        http://creativecommons.org/licenses/by/3.0
      }
    }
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
