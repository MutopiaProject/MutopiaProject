\version "2.26.0"
\include "clementi-op42-mus-L17-corelli.ily"

% LESSON XVII.  Sarabanda, by Corelli.

\score {
  \new PianoStaff <<
    \new Staff = "upper" \LessonXVIIUpper
    \new Staff = "lower" \LessonXVIILower
  >>
  \layout { }
}
