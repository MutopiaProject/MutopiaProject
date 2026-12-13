\version "2.11.12"

\include "defs.ily"
\include "ViolinIIMvtI.ily"
\include "ViolinIIMvtII.ily"
\include "ViolinIIMvtIII.ily"

instrument = "Violin II"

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
      << \violinIIMvtI \outlineMvtI >>
    }
  }
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \violinIIMvtII \outlineMvtII >>
    }
  }
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \violinIIMvtIII \outlineMvtIII >>
    }
  }
}

