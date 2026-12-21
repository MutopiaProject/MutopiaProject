% rialto_ripples-guitar1.ly
\include "rialto_ripples-music.ly"
\version "2.26.0"

\score {
  <<
    \set Score.skipBars = ##t
    \guitaroneStaff
  >>
  \header { instrument = "Guitar One" }
  \layout  { interscoreline = 1.\mm }

  \midi {
    \tempo 4 = 160
  }


}
