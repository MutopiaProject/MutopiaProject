\version "2.11.34"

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
    #(set-accidental-style 'modern)
    \set Score.skipBars = ##t
    << \outline \horn >>
  }
}

