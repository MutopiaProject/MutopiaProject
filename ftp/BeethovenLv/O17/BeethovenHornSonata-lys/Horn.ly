\version "2.11.13"

\include "defs.ily"
\include "HornMvtI.ily"
\include "HornMvtII.ily"
\include "HornMvtIII.ily"

instrument = "Horn in F"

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
      << \hornMvtI \outlineMvtI >>
    }
  }
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \hornMvtII \outlineMvtII >>
    }
  }
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \hornMvtIII \outlineMvtIII >>
    }
  }
}


