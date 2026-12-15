\version "2.26.0"
\include "TenthRegiment.ly"

\paper {
  ragged-last-bottom = ##f
  ragged-bottom = ##f
}

\header {
  instrument = "Bells"
}

\score {
  \new Staff  {

    \clef treble
    <<
      \rehearsalMarks
      \percBells
    >>
  }

  \layout { }
}
