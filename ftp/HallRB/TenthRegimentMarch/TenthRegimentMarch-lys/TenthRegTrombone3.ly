\version "2.26.0"
\include "TenthRegiment.ly"

\paper {
  ragged-last-bottom = ##f
  ragged-bottom = ##f
}

\header {
  instrument = "Trombone 3"
}

\score {
  \new Staff  {
    \set Staff.midiInstrument = "trombone"

    \clef bass
    <<
      \rehearsalMarks
      \tromboneThree
    >>
  }

  \layout { }
  \midi {
    \tempo 4. = 120
  }
}
