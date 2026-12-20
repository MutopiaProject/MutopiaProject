\version "2.18.2"
\include "english.ly"
\include "../defs.ily"
\include "../header.ily"

\header {
  instrument = "Flauti"
}

\include "../mvmt1/flauti.ily"
\include "../mvmt1/global.ily"

\bookpart {
  \include "../mvmt1/header.ily"
  \score {
    \context Staff = "flauti"
    <<
      \barlines
      \theFlutes
    >>
  }
}

\include "../mvmt2/flauti.ily"
\include "../mvmt2/global.ily"

\bookpart {
  \include "../mvmt2/header.ily"
  \score {
    \context Staff = "flauti"
    <<
      \barlines
      \theFlutes
    >>
  }
}

\include "../mvmt3/flauti.ily"
\include "../mvmt3/global.ily"

\bookpart {
  \include "../mvmt3/header.ily"
  \score {
    \context Staff = "flauti"
    <<
      \barlines
      \theFlutes
    >>
  }
}
