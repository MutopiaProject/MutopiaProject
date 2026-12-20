\version "2.18.2"
\include "english.ly"
\include "../defs.ily"
\include "../header.ily"

\header {
  instrument = "Oboi"
}

\include "../mvmt1/oboi.ily"
\include "../mvmt1/global.ily"

\bookpart {
  \include "../mvmt1/header.ily"
  \score {
    \context Staff = "oboi"
    <<
      \barlines
      \theOboes
    >>
  }
}

\include "../mvmt2/oboi.ily"
\include "../mvmt2/global.ily"

\bookpart {
  \include "../mvmt2/header.ily"
  \score {
    \context Staff = "oboi"
    <<
      \barlines
      \theOboes
    >>
  }
}

\include "../mvmt3/oboi.ily"
\include "../mvmt3/global.ily"

\bookpart {
  \include "../mvmt3/header.ily"
  \score {
    \context Staff = "oboi"
    <<
      \barlines
      \theOboes
    >>
  }
}
