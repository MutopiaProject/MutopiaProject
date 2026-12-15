\version "2.26.0"
#(set-default-paper-size "letter")
\paper {
  #(set-paper-size "letter")
  obsolete-between-system-padding = #1  system-system-spacing.padding = #(/ obsolete-between-system-padding staff-space)  score-system-spacing.padding = #(/ obsolete-between-system-padding staff-space)
  ragged-bottom=##f
  ragged-last-bottom=##f
}
\header {
  title = "Concerto for Bassoon and Orchestra in B-flat major"
  opus = "K. 191"
  instrument = "Solo Bassoon"
  composer = \markup \center-column { "Wolfgang Amadeus Mozart" \small "(1756-1791)" }
}
\include "bassoon1.ly"
\include "bassoon2.ly"
\include "bassoon3.ly"

\book {
  \score {   \bassoona  }
  \score {   \bassoonb  }
  \score {   \bassoonc  }
}
