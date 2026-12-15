\version "2.26.0"

\include "k477-header.ly"
\include "k477-defs.ly"
\include "k477-cello-part.ly"

\score {
  \new Staff {
    \set Score.skipBars = ##t

    \set Staff.instrumentName = \markup { "Violoncello" }
    \set Staff.midiInstrument = #"orchestral harp"

    \new Voice { << { \cello } { \markings } >> }
  }

  \layout { }
  \include "k477-midi.ly"
}
