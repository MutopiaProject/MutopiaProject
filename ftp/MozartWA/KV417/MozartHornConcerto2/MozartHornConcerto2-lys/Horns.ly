\version "2.11.12"

\include "defs.ily"
\include "HornsMvtI.ily"
\include "HornsMvtII.ily"
\include "HornsMvtIII.ily"

instrument = "Corni in Es"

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
      << \hornsMvtI \outlineMvtI >>
    }
  }
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \hornsMvtII \outlineMvtII >>
    }
  }
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \hornsMvtIII \outlineMvtIII >>
    }
  }
}

