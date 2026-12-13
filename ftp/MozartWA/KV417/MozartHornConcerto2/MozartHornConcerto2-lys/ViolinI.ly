\version "2.11.12"

\include "defs.ily"
\include "ViolinIMvtI.ily"
\include "ViolinIMvtII.ily"
\include "ViolinIMvtIII.ily"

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
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \violinIMvtIII \outlineMvtIII >>
    }
  }
}

