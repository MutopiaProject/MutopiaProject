\version "2.18.2"
\include "english.ly"
\include "../defs.ily"
\include "../header.ily"

\header {
  instrument = "Viola"
}

\include "../mvmt1/viola.ily"
\include "../mvmt1/global.ily"

\bookpart {
  \include "../mvmt1/header.ily"
  \score {
    \context Staff = "viola"
    <<
      \barlines
      \theViolas
    >>
  }
}

\include "../mvmt2/viola.ily"
\include "../mvmt2/global.ily"

\bookpart {
  \include "../mvmt2/header.ily"
  \score {
    \context Staff = "viola"
    <<
      \barlines
      \theViolas
    >>
  }
}

\include "../mvmt3/viola.ily"
\include "../mvmt3/global.ily"

\bookpart {
  \include "../mvmt3/header.ily"
  \score {
    \context Staff = "viola"
    <<
      \barlines
      \theViolas
    >>
  }
}
