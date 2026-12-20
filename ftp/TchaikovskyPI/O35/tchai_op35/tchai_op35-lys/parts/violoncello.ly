\version "2.18.2"
\include "english.ly"
\include "../defs.ily"
\include "../header.ily"

\header {
  instrument = "Violoncello"
}

\include "../mvmt1/violoncello.ily"
\include "../mvmt1/global.ily"

\bookpart {
  \include "../mvmt1/header.ily"
  \score {
    \context Staff = "violoncello"
    <<
      \barlines
      \theCellos
    >>
  }
}

\include "../mvmt2/violoncello.ily"
\include "../mvmt2/global.ily"

\bookpart {
  \include "../mvmt2/header.ily"
  \score {
    \context Staff = "violoncello"
    <<
      \barlines
      \theCellos
    >>
  }
}

\include "../mvmt3/violoncello.ily"
\include "../mvmt3/global.ily"

\bookpart {
  \include "../mvmt3/header.ily"
  \score {
    \context Staff = "violoncello"
    <<
      \barlines
      \theCellos
    >>
  }
}
