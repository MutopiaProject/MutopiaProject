\version "2.18.2"
\include "english.ly"
\include "../defs.ily"
\include "../header.ily"

#(ly:set-option 'relative-includes #t)

\header {
  instrument = "Violino Solo"
}

\include "../mvmt1/solo.ily"
\include "../mvmt1/global.ily"

\bookpart {
  \include "../mvmt1/header.ily"
  \score {
    \context Staff = "vs"
    <<
      \barlines
      \theSolo
    >>
  }
}

\include "../mvmt2/solo.ily"
\include "../mvmt2/global.ily"

\bookpart {
  \include "../mvmt2/header.ily"
  \score {
    \context Staff = "vs"
    <<
      \barlines
      \theSolo
    >>
  }
}

\include "../mvmt3/solo.ily"
\include "../mvmt3/global.ily"

\bookpart {
  \include "../mvmt3/header.ily"
  \score {
    \context Staff = "vs"
    <<
      \barlines
      \theSolo
    >>
  }
}
