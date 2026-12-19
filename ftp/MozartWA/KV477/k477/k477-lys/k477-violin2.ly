\version "2.26.0"

\include "k477-header.ly"
\include "k477-defs.ly"
\include "k477-violin2-part.ly"

\score {
  \new Staff {
    \set Score.skipBars = ##t

    \set Staff.instrumentName = \markup { "Violino II" }
    \set Staff.midiInstrument = #"orchestral harp"

    \new Voice { << { \violinII } { \markings } >> }
  }

  \layout { }
  \include "k477-midi.ly"
}
