\version "2.26.0"

\include "defs.ily"
\include "violin-i.ily"
\include "upper-i.ily"
\include "lower-i.ily"
\include "violin-ii.ily"
\include "upper-ii.ily"
\include "lower-ii.ily"
\include "violin-iii.ily"
\include "upper-iii.ily"
\include "lower-iii.ily"

movementI = <<
  \new Staff \with {
    instrumentName = "Violino"
    midiInstrument = "violin"
  } \violinI
  \new PianoStaff \with {
    instrumentName = "Cembalo"
  } <<
    \new Staff \with {
      midiInstrument = "harpsichord"
    } \upperI
    \new Staff \with {
      midiInstrument = "harpsichord"
    } \lowerI
    \new FiguredBass \figuresI
  >>
>>

movementII = <<
  \new Staff \with {
    instrumentName = "Violino"
    midiInstrument = "violin"
  } \violinII
  \new PianoStaff \with {
    instrumentName = "Cembalo"
  } <<
    \new Staff \with {
      midiInstrument = "harpsichord"
    } \upperII
    \new Staff \with {
      midiInstrument = "harpsichord"
    } \lowerII
  >>
>>

movementIII = <<
  \new Staff \with {
    instrumentName = "Violino"
    midiInstrument = "violin"
  } \violinIII
  \new PianoStaff \with {
    instrumentName = "Cembalo"
  } <<
    \new Staff \with {
      midiInstrument = "harpsichord"
    } \upperIII
    \new Staff \with {
      midiInstrument = "harpsichord"
    } \lowerIII
  >>
>>

\score {
  \movementI
  \layout { }
  \midi {
    \tempo 4 = 92
  }
}

\score {
  \movementII
  \header { opus = ##f }
  \layout { }
  \midi {
    \tempo 8 = 76
  }
}

\score {
  \movementIII
  \header { opus = ##f }
  \layout { }
}

\score {
  \unfoldRepeats \movementIII
  \midi {
    \tempo 4 = 100
  }
}
