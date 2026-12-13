\version "2.11.14"

\include "defs.ily"
\include "HornMvtI.ily"
\include "HornMvtII.ily"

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
      \key d \major
      \set Score.skipBars = ##t
      << \transpose f d \hornMvtI \outlineMvtI >>
    }
  }
  \score
  {
    \new Staff
    {
      \key d \major
      \set Score.skipBars = ##t
      << \transpose f d \hornMvtII \outlineMvtII >>
    }
  }
}

