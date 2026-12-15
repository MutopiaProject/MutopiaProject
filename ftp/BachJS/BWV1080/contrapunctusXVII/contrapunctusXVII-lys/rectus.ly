\version "2.26.0"

\include "contrapunctusXVII.ly"

% Rectus midi file %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\score{
  <<
    \keepWithTag #'rectus \music
  >>

  \midi {
    \tempo 4 = 110
  }


}
