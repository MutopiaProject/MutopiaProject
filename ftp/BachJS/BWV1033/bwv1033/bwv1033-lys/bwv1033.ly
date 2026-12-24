\version "2.26.0"

\include "defs.ily"
\include "flute-i.ily"
\include "continuo-i.ily"
\include "figures-i.ily"
\include "flute-ii.ily"
\include "continuo-ii.ily"
\include "figures-ii.ily"
\include "flute-iii.ily"
\include "continuo-iii.ily"
\include "figures-iii.ily"
\include "flute-iv.ily"
\include "cembalo-rh-iv.ily"
\include "cembalo-lh-iv.ily"
\include "flute-v.ily"
\include "continuo-v.ily"
\include "figures-v.ily"

% Andante, Presto
\score {
  \new StaffGroup <<
    \new Staff \with { instrumentName = \markup \center-column { Flauto traverso } } \fluteI
    \new Staff \with { instrumentName = "Continuo" } \continuoI
    \new FiguredBass \figuresI
  >>
  \layout { }
}

\score {
  <<
    \new Staff \with { midiInstrument = "flute" } <<
      \fluteI
      % Presto, bar 10 beat 3, at quarter = 132
      {
        s1*9 |
        s2
        \set Score.tempoWholesPerMinute = #(/ 132 4)
      }
    >>
    \new Staff \with { midiInstrument = "harpsichord" } \continuoI
  >>
  \midi { \tempo 4 = 66 }
}

% Allegro
\score {
  \new StaffGroup <<
    \new Staff \with { instrumentName = \markup \center-column { Flauto traverso } } \fluteII
    \new Staff \with { instrumentName = "Continuo" } \continuoII
    \new FiguredBass \figuresII
  >>
  \header { opus = ##f }
  \layout { }
}

\score {
  \unfoldRepeats
  <<
    \new Staff \with { midiInstrument = "flute" } \fluteII
    \new Staff \with { midiInstrument = "harpsichord" } \continuoII
  >>
  \midi { \tempo 4 = 100 }
}

% Adagio
\score {
  \new StaffGroup <<
    \new Staff \with {
      instrumentName = \markup \center-column { Flauto traverso }
      midiInstrument = "flute"
    } \fluteIII
    \new Staff \with {
      instrumentName = "Continuo"
      midiInstrument = "harpsichord"
    } \continuoIII
    \new FiguredBass \figuresIII
  >>
  \header { opus = ##f }
  \layout { }
  \midi { \tempo 4 = 50 }
}

% Menuetto I
\score {
  \new StaffGroup <<
    \new Staff \with { instrumentName = \markup \center-column { Flauto traverso } } \fluteIV
    \new PianoStaff \with { instrumentName = "Cembalo" } <<
      \new Staff \cembaloRightIV
      \new Staff \cembaloLeftIV
    >>
  >>
  \header { opus = ##f }
  \layout { }
}

\score {
  \unfoldRepeats
  <<
    \new Staff \with { midiInstrument = "flute" } \fluteIV
    \new Staff \with { midiInstrument = "harpsichord" } \cembaloRightIV
    \new Staff \with { midiInstrument = "harpsichord" } \cembaloLeftIV
  >>
  \midi { \tempo 4 = 126 }
}

% Menuetto II
\score {
  \new StaffGroup <<
    \new Staff \with { instrumentName = \markup \center-column { Flauto traverso } } \fluteV
    \new Staff \with { instrumentName = "Continuo" } \continuoV
    \new FiguredBass \figuresV
  >>
  \header { opus = ##f }
  \layout { }
}

\score {
  \unfoldRepeats
  <<
    \new Staff \with { midiInstrument = "flute" } \fluteV
    \new Staff \with { midiInstrument = "harpsichord" } \continuoV
  >>
  \midi { \tempo 4 = 126 }
}
