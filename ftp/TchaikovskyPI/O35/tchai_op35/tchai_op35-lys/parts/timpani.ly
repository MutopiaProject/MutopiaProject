\version "2.18.2"
\include "english.ly"
\include "../defs.ily"
\include "../header.ily"

\header {
  instrument = "Timpani in E/H"
}

\include "../mvmt1/timpani.ily"
\include "../mvmt1/global.ily"

\bookpart {
  \include "../mvmt1/header.ily"
  \score {
    \context Staff = "timpani"
    <<
      \barlines
      \theTimpani
    >>
  }
}

\include "../mvmt3/timpani.ily"
\include "../mvmt3/global.ily"

\bookpart {
  \include "../mvmt3/header.ily"
  \score {
    \context Staff = "timpani"
    <<
      \barlines
      \theTimpani
    >>
  }
}
