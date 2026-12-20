\version "2.18.2"
\include "english.ly"
\include "../defs.ily"
\include "../header.ily"

\header {
  instrument = "Contrabasso"
}

\include "../mvmt1/contrabasso.ily"
\include "../mvmt1/global.ily"

\bookpart {
  \include "../mvmt1/header.ily"
  \score {
    \context Staff = "contrabasso"
    <<
      \barlines
      \theBass
    >>
  }
}

\include "../mvmt2/contrabasso.ily"
\include "../mvmt2/global.ily"

\bookpart {
  \include "../mvmt2/header.ily"
  \score {
    \context Staff = "contrabasso"
    <<
      \barlines
      \theBass
    >>
  }
}

\include "../mvmt3/contrabasso.ily"
\include "../mvmt3/global.ily"

\bookpart {
  \include "../mvmt3/header.ily"
  \score {
    \context Staff = "contrabasso"
    <<
      \barlines
      \theBass
    >>
  }
}
