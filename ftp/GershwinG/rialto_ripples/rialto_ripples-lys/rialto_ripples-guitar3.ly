% rialto_ripples-guitar3.ly
\include "rialto_ripples-music.ly"
\version "2.26.0"

\score {
  <<
    \set Score.skipBars = ##t
    \guitarthreeStaff
  >>
  \header { instrument = "Guitar Three" }
  \layout  { }

  \midi {
    \tempo 4 = 160
  }


}
