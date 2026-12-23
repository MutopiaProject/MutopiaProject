\version "2.10.0"

\include "viola.ily"

\book {
  \header {
    \include "headers.ly"
    instrument = "Viola"
  }
  \score {
    {
      \set Score.skipBars = ##t
      \new Staff \nomidi \viola
    }
    \layout {}
  }
  \paper {
    #(layout-set-staff-size (* 6 mm))
    ragged-bottom = ##f
    ragged-last-bottom = ##f
  }
}
