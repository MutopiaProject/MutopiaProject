\version "2.26.0"

\include "defs.ily"
\include "flute-i.ily"
\include "upper-i.ily"
\include "lower-i.ily"
\include "flute-ii.ily"
\include "upper-ii.ily"
\include "lower-ii.ily"
\include "flute-iii.ily"
\include "upper-iii.ily"
\include "lower-iii.ily"

% Movement I
musicI = <<
  \new Staff = "flute" \with {
    instrumentName = \markup \center-column { Flauto traverso }
    midiInstrument = "flute"
  } \fluteI
  \new PianoStaff \with { instrumentName = "Cembalo" } <<
    \new Staff = "upper" \with { midiInstrument = "harpsichord" } \upperI
    \new Staff = "lower" \with { midiInstrument = "harpsichord" } \lowerI
  >>
>>

% Movement II
musicII = <<
  \new Staff = "flute" \with {
    instrumentName = \markup \center-column { Flauto traverso }
    midiInstrument = "flute"
  } \fluteII
  \new PianoStaff \with { instrumentName = "Cembalo" } <<
    \new Staff = "upper" \with { midiInstrument = "harpsichord" } \upperII
    \new Staff = "lower" \with { midiInstrument = "harpsichord" } \lowerII
  >>
>>

% Movement III
musicIII = <<
  \new Staff = "flute" \with {
    instrumentName = \markup \center-column { Flauto traverso }
    midiInstrument = "flute"
  } \fluteIII
  \new PianoStaff \with { instrumentName = "Cembalo" } <<
    \new Staff = "upper" \with { midiInstrument = "harpsichord" } \upperIII
    \new Staff = "lower" \with { midiInstrument = "harpsichord" } \lowerIII
  >>
>>

\score {
  \musicI
  \layout { }
  \midi { \tempo 4 = 80 }
}

\score {
  \musicII
  \header { opus = ##f }
  \layout { }
  \midi { \tempo 4. = 46 }
}

\score {
  \musicIII
  \header { opus = ##f }
  \layout { }
}

\score {
  \unfoldRepeats \musicIII
  \midi { \tempo 4. = 72 }
}
