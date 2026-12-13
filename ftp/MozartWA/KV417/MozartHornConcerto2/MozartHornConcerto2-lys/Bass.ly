\version "2.11.12"

\include "defs.ily"
\include "BassMvtI.ily"
\include "BassMvtII.ily"
\include "BassMvtIII.ily"

instrument = "Basso"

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
      << \bassMvtI \outlineMvtI >>
    }
  }
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \bassMvtII \outlineMvtII >>
    }
  }
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \bassMvtIII \outlineMvtIII >>
    }
  }
}

