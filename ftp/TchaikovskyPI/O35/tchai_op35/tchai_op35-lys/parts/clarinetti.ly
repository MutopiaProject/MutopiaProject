\version "2.18.2"
\include "english.ly"
\include "../defs.ily"
\include "../header.ily"

\header {
  instrument = "Clarinetti (A)"
}

\include "../mvmt1/clarinettiA.ily"
\include "../mvmt1/global.ily"

\bookpart {
  \include "../mvmt1/header.ily"
  \score {
    \context Staff = "clarinetti"
    <<
      \barlines
      \theClarinets
    >>
  }
}

\include "../mvmt2/clarinettiB.ily"
\include "../mvmt2/global.ily"

\bookpart {
  \header {
    instrument = \markup { "Clarinetti (B" \flat ")" }
  }
  \include "../mvmt2/header.ily"
  \score {
    \context Staff = "clarinetti"
    <<
      \barlines
      \theClarinets
    >>
  }
}

\include "../mvmt3/clarinettiA.ily"
\include "../mvmt3/global.ily"

\bookpart {
  \include "../mvmt3/header.ily"
  \score {
    \context Staff = "clarinetti"
    <<
      \barlines
      \theClarinets
    >>
  }
}
