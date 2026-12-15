\version "2.26.0"
\include "TenthRegiment.ly"

\paper {
  ragged-last-bottom = ##f
  ragged-bottom = ##f
}

\header {
  instrument = "Solo B♭ Cornet"
}

\score {
  \new Staff  {
    \set Staff.midiInstrument = "trumpet"

    \clef treble
    <<
      \rehearsalMarks
      \cornetSolo
    >>
  }

  \layout { }
  \midi {
    \tempo 4. = 120
  }
}
