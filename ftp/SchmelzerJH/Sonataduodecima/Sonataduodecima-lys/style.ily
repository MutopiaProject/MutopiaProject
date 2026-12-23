#(define is-letter? (string=? (ly:get-option 'paper-size ) "letter"))
%#(set-global-staff-size (if is-letter? (- mystaffsize 1) (* mystaffsize )))
#(set-global-staff-size (* mystaffsize ))

\paper{
  %size
  #(set-default-paper-size "a4" )

  %margin
  top-margin = 10 \mm
  bottom-margin = 10 \mm
  left-margin = 15 \mm
  right-margin = 15 \mm
  %linewidth
  line-width = #(- paper-width (+ left-margin right-margin))
  %fonts
  #(define fonts
     (make-pango-font-tree "Georgia"
                           "Trebuchet"
                           "Courier"
                           (/ mystaffsize 20)))
  %footer
  oddFooterMarkup = \markup {
    \fill-line {
      \tiny {
        {"published using lilypond"}
        \line {\fromproperty #'header:composer " - " \fromproperty #'header:title }
        \epsfile #X #10 #"by-sa.eps"
      }
    }
  }
}
%global Layout Params
\layout{
  \context {
    \Score
    %	bass figures settings
    %	\override BassFigure #'font-size = #+1
    \override BassFigure #'font-name = #'"Georgia"
    alignBassFigureAccidentals = ##t
    figuredBassAlterationDirection = #RIGHT
    figuredBassPlusDirection = #RIGHT
    ignoreFiguredBassRest = ##f
  }
  \context {
    \Staff
  }
  \context {
    \Lyrics
  }
  \context {
    \FiguredBass
  }
}
