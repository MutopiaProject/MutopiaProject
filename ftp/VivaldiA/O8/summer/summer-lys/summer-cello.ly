\version "2.26.0"
\include "summer1.ly"
\include "summer1a.ly"
\include "summer1b.ly"
\include "summer1c.ly"
\include "summer1d.ly"
\include "summer1f.ly"
\include "summer2.ly"
\include "summer2a.ly"
\include "summer2b.ly"
\include "summer2c.ly"
\include "summer2d.ly"
\include "summer3.ly"
\include "summer3a.ly"
\include "summer3b.ly"
\include "summer3c.ly"
\include "summer3d.ly"
\include "summer3f.ly"
\include "summer-sonnet.ly"
\include "summer-header.ly"


\score {
  <<
    \set Score.skipBars = ##t
    % part=cello
    \context Staff = "cello" <<
      \set Staff.instrumentName = \markup { \column { "Organo e" "Violoncello" } }
      \set Staff.midiInstrument = "cello"
      \FiguredBassSummerOne
      \VioloncelloSummerOne
    >>
    % end
  >>
  \layout {
  }

  \header { piece = "Allegro non Molto" }
}

\score {
  <<
    \set Score.skipBars = ##t
    % part=cello
    \context Staff = "cello" <<
      \set Staff.instrumentName = \markup { \column { "Organo e" "Violoncello" } }
      \set Staff.midiInstrument = "cello"
      \VioloncelloSummerTwo
    >>
    % end
  >>
  \layout {
  }
  \header { piece = "Adagio" }
}

\score {
  <<
    \set Score.skipBars = ##t
    % part=cello
    \context Staff = "cello" <<
      \set Staff.instrumentName = \markup { \column { "Organo e" "Violoncello" } }
      \set Staff.midiInstrument = "cello"
      \FiguredBassSummerThree
      \VioloncelloSummerThree
    >>
    % end
  >>
  \layout {
  }
  \header { piece = "Presto" }
}
