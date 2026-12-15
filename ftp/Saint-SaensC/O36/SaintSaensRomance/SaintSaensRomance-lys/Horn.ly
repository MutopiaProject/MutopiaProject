\version "2.26.0"

\include "defs.ily"
\include "HornNotes.ily"

\paper
{
  #(define page-breaking ly:page-turn-breaking)
  ragged-last-bottom = ##f
}

instrument = "Horn"
\include "Header.ily"
\score
{
  \new Staff
  {
    \accidentalStyle modern
    \set Score.skipBars = ##t
    << \outline \horn >>
  }
}
