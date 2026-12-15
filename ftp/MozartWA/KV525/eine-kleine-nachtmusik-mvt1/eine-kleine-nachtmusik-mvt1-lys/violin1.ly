\version "2.26.0"

\include "violin1.ily"

\book {
  \header {
    \include "headers.ly"
    instrument = "Violin 1"
  }
  \score {
    {
      \set Score.skipBars = ##t
      \new Staff \nomidi \violinOne
    }
    \layout {}
  }
  \paper {
    #(layout-set-absolute-staff-size (* 6 mm))
    ragged-bottom = ##f
    ragged-last-bottom = ##f
  }
}
