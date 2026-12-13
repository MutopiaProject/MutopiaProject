\version "2.18.2"
\include "TenthRegiment.ly"

\paper {
  ragged-last-bottom = ##f
  ragged-bottom = ##f
}

\header {
  instrument = "Horn 3"
}

\score {
  \new Staff  {
    \set Staff.midiInstrument = "french horn"

    \clef treble
    <<
      \rehearsalMarks
      \hornThree
    >>
  }

  \layout { }
  \midi {
    \tempo 4. = 120
  }
}
