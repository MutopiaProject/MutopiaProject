\version "2.11.62"

\include "HornNotes.ily"

instrument = "Horn in F"

\paper
{
  ragged-last-bottom = ##f
  ragged-bottom = ##f
}

\include "Header.ily"
\score
{
  \new Staff
  {
    << \horn \outline >>
  }
}

