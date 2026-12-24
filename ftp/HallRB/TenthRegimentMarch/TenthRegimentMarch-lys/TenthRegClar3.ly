\version "2.26.0"
\include "TenthRegiment.ly"

\paper {
  ragged-last-bottom = ##f
  ragged-bottom = ##f
}

\header {
  instrument = "3rd B♭ Clarinet"
}

\score {
  \new Staff  {
    \set Staff.midiInstrument = "clarinet"

    \clef treble
    <<
      \rehearsalMarks
      \clarinetThree
    >>
  }

  \layout { }
  \midi {
    \tempo 4. = 120
  }
}
