\version "2.26.0"
\include "TenthRegiment.ly"

\paper {
  ragged-last-bottom = ##f
  ragged-bottom = ##f
}

\header {
  instrument = "Timpani in C-F"
}

\score {
  \new Staff  {

    \clef bass
    <<
      \rehearsalMarks
      \percTimp
    >>
  }

  \layout { }
}
