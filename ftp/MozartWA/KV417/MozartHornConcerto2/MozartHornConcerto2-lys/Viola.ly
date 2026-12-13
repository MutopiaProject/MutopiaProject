\version "2.11.12"

\include "defs.ily"
\include "ViolaMvtI.ily"
\include "ViolaMvtII.ily"
\include "ViolaMvtIII.ily"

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
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \violaMvtIII \outlineMvtIII >>
    }
  }
}

