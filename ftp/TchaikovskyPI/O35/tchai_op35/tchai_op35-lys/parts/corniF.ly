\version "2.18.2"
\include "english.ly"
\include "../defs.ily"
\include "../header.ily"

\header {
  instrument = "Corni I/II in F"
}

\include "../mvmt1/corniF.ily"
\include "../mvmt1/global.ily"

\bookpart {
  \include "../mvmt1/header.ily"
  \score {
    \context Staff = "corni"
    <<
      \barlines
      \theHornsfirst
    >>
  }
}

\include "../mvmt2/corniF.ily"
\include "../mvmt2/global.ily"

\bookpart {
  \include "../mvmt2/header.ily"
  \score {
    \context Staff = "corni"
    <<
      \barlines
      \theHorns
    >>
  }
}

\include "../mvmt3/corniF.ily"
\include "../mvmt3/global.ily"

\bookpart {
  \include "../mvmt3/header.ily"
  \score {
    \context Staff = "corni"
    <<
      \barlines
      \theHornsfirst
    >>
  }
}
