\version "2.26.0"

\include "pianoright.ly"
\include "pianoleft.ly"
\include "pianodynamics.ly"

% The piano dynamics run in the right hand's voice, which prints them.  The
% left hand's voice gets them only in the MIDI (tag midi).
pianoStaff = {
  \context PianoStaff <<
    \set PianoStaff.instrumentName = "Pianoforte"
    \context Staff = "right" {
      \new Voice <<
        \pianoright
        \pianoDynamics
      >>
    }

    \context Staff = "left" {
      \new Voice <<
        \pianoleft
        \tag midi \pianoDynamics
      >>
    }
  >>
}
