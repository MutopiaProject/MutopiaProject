\version "2.18.2"
\include "english.ly"
\include "../defs.ily"
\include "../header.ily"

\header {
  instrument = "Corni III/IV in F"
}

\include "../mvmt1/corniF2.ily"
\include "../mvmt1/global.ily"

\bookpart {
  \include "../mvmt1/header.ily"
  \score {
    \context Staff = "corni2"
    <<
      \barlines
      \theHornssecond
    >>
  }
}

% tacet in second movement

\include "../mvmt3/corniF2.ily"
\include "../mvmt3/global.ily"

\bookpart {
  \include "../mvmt3/header.ily"
  \score {
    \context Staff = "corni2"
    <<
      \barlines
      \theHornssecond
    >>
  }
}
