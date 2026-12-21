% rialto_ripples-score.ly
\include "rialto_ripples-music.ly"
\version "2.26.0"

\score {
  \context StaffGroup = "trio" <<
    \override Score.BarNumber.padding = #3
    \guitaroneStaff
    \guitartwoStaff
    \guitarthreeStaff
  >>
  \layout { }

  \midi {
    \tempo 4 = 160
  }


}
