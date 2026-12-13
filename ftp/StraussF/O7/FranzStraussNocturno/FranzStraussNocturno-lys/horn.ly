\version "2.11.62"

\include "defs.ily"
\include "horn_notes.ily"

instrument = "Horn in F"

\paper
{
  ragged-last-bottom = ##f
  ragged-bottom = ##f
}

\book
{
  \include "header.ily"
  \score
  {
    \new Staff
    {
      #(set-accidental-style 'modern)
      \set Score.skipBars = ##t
      << \horn \outline >>
    }
  }
}

