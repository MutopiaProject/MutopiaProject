\version "2.26.0"
\include "TenthRegiment.ly"

\paper {
  ragged-last-bottom = ##f
  ragged-bottom = ##f
}

\header {
  instrument = "Oboe"
}

\score {
  \new Staff  {
    \set Staff.midiInstrument = "oboe"

    \clef treble
    <<
      \rehearsalMarks
      \oboeOne
    >>
  }

  \layout { }
  \midi {
    \tempo 4. = 120
  }
}
