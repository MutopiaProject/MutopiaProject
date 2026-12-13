\version "2.11.12"

\include "defs.ily"
\include "HornMvtI.ily"
\include "HornMvtII.ily"
\include "HornMvtIII.ily"

instrument = "Corno in F"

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
      << \transpose f ees \hornMvtI \outlineMvtI >>
    }
  }
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \transpose f ees \hornMvtII \outlineMvtII >>
    }
  }
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \transpose f ees \hornMvtIII \outlineMvtIII >>
    }
  }
}

