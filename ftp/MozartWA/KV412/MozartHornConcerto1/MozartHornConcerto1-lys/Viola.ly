\version "2.11.14"

\include "defs.ily"
\include "ViolaMvtI.ily"
\include "ViolaMvtII.ily"

instrument = "Viola"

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
      << \violaMvtI \outlineMvtI >>
    }
  }
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \violaMvtII \outlineMvtII >>
    }
  }
}

