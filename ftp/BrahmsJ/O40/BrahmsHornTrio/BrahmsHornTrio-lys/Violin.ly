\version "2.11.25"

\include "ViolinMvtI.ily"
\include "ViolinMvtII.ily"
\include "ViolinMvtIII.ily"
\include "ViolinMvtIV.ily"

instrument = "Violin"

\paper
{
  ragged-last-bottom = ##f
  %#(define page-breaking optimal-page-breaks)
}

\book
{
  \include "Header.ily"
  \score
  {
    \new Staff
    {
      \override Score.PaperColumn #'keep-inside-line = ##t
      \set Score.skipBars = ##t
      << \violinMvtI \outlineMvtI >>
    }
  }
  \score
  {
    \new Staff
    {
      \override Score.PaperColumn #'keep-inside-line = ##t
      \set Score.skipBars = ##t
      << \violinMvtII \outlineMvtII >>
    }
    \header { piece = "Scherzo" }
  }
  \score
  {
    \new Staff
    {
      \override Score.PaperColumn #'keep-inside-line = ##t
      \set Score.skipBars = ##t
      << \violinMvtIII \outlineMvtIII >>
    }
  }
  \score
  {
    \new Staff
    {
      \override Score.PaperColumn #'keep-inside-line = ##t
      \set Score.skipBars = ##t
      << \violinMvtIV \outlineMvtIV >>
    }
    \header { piece = "Finale" }
  }
}

