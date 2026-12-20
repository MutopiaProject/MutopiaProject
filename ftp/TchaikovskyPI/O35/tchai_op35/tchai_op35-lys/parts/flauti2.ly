\version "2.18.2"
\include "english.ly"
\include "../defs.ily"
\include "../header.ily"

\header {
  instrument = "Flauti II"
}

\include "../mvmt1/flauti2.ily"
\include "../mvmt1/global.ily"

\bookpart {
  \include "../mvmt1/header.ily"
  \score {
    \context Staff = "flauti2"
    <<
      \barlines
      \theFlutessecond
    >>
  }
}

\include "../mvmt3/flauti2.ily"
\include "../mvmt3/global.ily"

\bookpart {
  \include "../mvmt3/header.ily"
  \score {
    \context Staff = "flauti2"
    <<
      \barlines
      \theFlutessecond
    >>
  }
}
