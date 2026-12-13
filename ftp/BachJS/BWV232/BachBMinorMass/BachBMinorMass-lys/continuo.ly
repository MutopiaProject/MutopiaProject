\version "2.11.48"

\include "defs.ily" 
\include "continuo_notes.ily" 

instrument = "Continuo"

\paper
{
  %first-page-number = 2
  %#(define page-breaking ly:minimal-breaking)
  %#(define page-breaking ly:page-turn-breaking)
  ragged-last-bottom = ##f
}

\book
{
  \include "header.ily"
  \score
  {
    \new Staff %\with { \consists "Page_turn_engraver" }
    {
      \override Score.PaperColumn #'keep-inside-line = ##t
      \override Score.NonMusicalPaperColumn #'keep-inside-line = ##t
      \set Score.skipBars = ##t
      <<
        \new Voice << \continuoAria \outlineAria >>
        \new FiguredBass \continuoAriaFiguredBass
      >>
    }
  }
}

