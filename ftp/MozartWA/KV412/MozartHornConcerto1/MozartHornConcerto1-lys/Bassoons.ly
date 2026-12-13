\version "2.11.14"

\include "defs.ily"
\include "BassoonsMvtI.ily"
\include "BassoonsMvtII.ily"

instrument = "Fagotti"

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
      << \bassoonsMvtI \outlineMvtI >>
    }
  }
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \bassoonsMvtII \outlineMvtII >>
    }
  }
}

