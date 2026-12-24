\version "2.26.0"

\include "cello.ily"

\book {
  \header {
    \include "headers.ly"
    instrument = "Cello & Double Bass"
  }
  \score {
    {
      \set Score.skipBars = ##t
      \new Staff \nomidi \cello
    }
    \layout {}
  }
  \paper {
    #(layout-set-absolute-staff-size (* 6 mm))
    ragged-bottom = ##f
    ragged-last-bottom = ##f
  }
}
