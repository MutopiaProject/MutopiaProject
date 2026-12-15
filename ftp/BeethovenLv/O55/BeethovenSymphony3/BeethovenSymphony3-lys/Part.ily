\version "2.26.0"

\include "defs.ily"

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
      \accidentalStyle modern
      \set Score.skipBars = ##t
      << \keepWithTag #'part \notesMvtI \outlineMvtI >>
    }
    \header { piece = \MvtI }
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Score.skipBars = ##t
      << \keepWithTag #'part \notesMvtII \outlineMvtII >>
    }
    \header { piece = \MvtII opus = ""}
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Score.skipBars = ##t
      << \keepWithTag #'part \notesMvtIII \outlineMvtIII >>
    }
    \header { piece = \MvtIII opus = ""}
  }
  \score
  {
    \new Staff
    {
      \accidentalStyle modern
      \set Score.skipBars = ##t
      << \keepWithTag #'part \notesMvtIV \outlineMvtIV >>
    }
    \header { piece = \MvtIV opus = ""}
  }
}
