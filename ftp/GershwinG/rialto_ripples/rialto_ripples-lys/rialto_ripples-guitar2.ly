% rialto_ripples-guitar2.ly
\include "rialto_ripples-music.ly"
\version "2.26.0"

\score {
  <<
    \set Score.skipBars = ##t
    \guitartwoStaff
  >>
  \header { instrument = "Guitar Two" }
  \layout  { interscoreline = 1.\mm }

  \midi {
    \tempo 4 = 160
  }


}
