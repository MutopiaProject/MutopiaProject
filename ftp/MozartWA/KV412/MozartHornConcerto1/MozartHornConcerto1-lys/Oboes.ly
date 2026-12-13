\version "2.11.14"

\include "defs.ily"
\include "OboesMvtI.ily"
\include "OboesMvtII.ily"

instrument = "Oboi"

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
      << \oboesMvtI \outlineMvtI >>
    }
  }
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \oboesMvtII \outlineMvtII >>
    }
  }
}

