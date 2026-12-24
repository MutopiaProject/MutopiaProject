\version "2.26.0"
\include "definitions.ily"
\include "clementi-op42-mus-L08-prel-fmaj.ily"

% LESSON VIII: Prelude in F Major

\book {
  \bookOutputName "clementi-op42-les08-prel-fmaj"
  \score {
    \new PianoStaff <<
      \new Staff = "upper" \LessonVIIIUpperPrel
      \new Staff = "lower" \LessonVIIILowerPrel
    >>
    \midi { }
  }
}
