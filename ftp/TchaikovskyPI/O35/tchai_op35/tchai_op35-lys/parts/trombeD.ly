\version "2.18.2"
\include "english.ly"
\include "../defs.ily"
\include "../header.ily"

\header {
  instrument = "Trombe (D)"
}

\include "../mvmt1/trombeD.ily"
\include "../mvmt1/global.ily"

\bookpart {
  \include "../mvmt1/header.ily"
  \score {
    \context Staff = "trombe"
    <<
      \barlines
      \theTrumpets
    >>
  }
}

\include "../mvmt3/trombeD.ily"
\include "../mvmt3/global.ily"

\bookpart {
  \include "../mvmt3/header.ily"
  \score {
    \context Staff = "trombe"
    <<
      \barlines
      \theTrumpets
    >>
  }
}
