\version "2.18.2"
\include "english.ly"
\include "../defs.ily"
\include "../header.ily"

\header {
  instrument = "Fagotti"
}

\include "../mvmt1/fagotti.ily"
\include "../mvmt1/global.ily"

\bookpart {
  \include "../mvmt1/header.ily"
  \score {
    \context Staff = "fagotti"
    <<
      \barlines
      \theBassoons
    >>
  }
}

\include "../mvmt2/fagotti.ily"
\include "../mvmt2/global.ily"

\bookpart {
  \include "../mvmt2/header.ily"
  \score {
    \context Staff = "fagotti"
    <<
      \barlines
      \theBassoons
    >>
  }
}

\include "../mvmt3/fagotti.ily"
\include "../mvmt3/global.ily"

\bookpart {
  \include "../mvmt3/header.ily"
  \score {
    \context Staff = "fagotti"
    <<
      \barlines
      \theBassoons
    >>
  }
}
