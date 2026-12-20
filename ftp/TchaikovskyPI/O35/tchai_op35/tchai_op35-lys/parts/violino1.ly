\version "2.18.2"
\include "english.ly"
\include "../defs.ily"
\include "../header.ily"

\header {
  instrument = "Violino I"
}

\include "../mvmt1/violino1.ily"
\include "../mvmt1/global.ily"

\bookpart {
  \include "../mvmt1/header.ily"
  \score {
    \context Staff = "violino1"
    <<
      \barlines
      \theFirstViolins
    >>
  }
}

\include "../mvmt2/violino1.ily"
\include "../mvmt2/global.ily"

\bookpart {
  \include "../mvmt2/header.ily"
  \score {
    \context Staff = "violino1"
    <<
      \barlines
      \theFirstViolins
    >>
  }
}

\include "../mvmt3/violino1.ily"
\include "../mvmt3/global.ily"

\bookpart {
  \include "../mvmt3/header.ily"
  \score {
    \context Staff = "violino1"
    <<
      \barlines
      \theFirstViolins
    >>
  }
}
