\version "2.11.14"

\include "defs.ily"
\include "ViolinIMvtI.ily"
\include "ViolinIMvtII.ily"

instrument = "Violin I"

\paper
{
  ragged-last-bottom = ##f
}

\book
{
  \include "Header.ily"
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \violinIMvtI \outlineMvtI >>
    }
  }
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \violinIMvtII \outlineMvtII >>
    }
  }
}

