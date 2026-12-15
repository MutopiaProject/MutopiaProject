\version "2.26.0"

\include "defs.ily"
\include "HornNotes.ily"

instrument = "Horn in F"

\paper
{
  ragged-last-bottom = ##f
  ragged-bottom = ##f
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
      << \horn \outline >>
    }
  }
}
