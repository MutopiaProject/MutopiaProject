\version "2.11.24"

\include "HornMvtI.ily"
\include "HornMvtII.ily"
\include "HornMvtIII.ily"
\include "HornMvtIV.ily"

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
    \header { piece = "Scherzo" }
  }
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \transpose f ees \hornMvtIII \outlineMvtIII >>
    }
  }
  \score
  {
    \new Staff
    {
      \set Score.skipBars = ##t
      << \transpose f ees \hornMvtIV \outlineMvtIV >>
    }
    \header { piece = "Finale" }
  }
}

