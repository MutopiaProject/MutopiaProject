\version "2.8.0"

\include "contrapunctusXVII.ly"

% Inversus midi file %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\score{
  <<
    \keepWithTag #'inversus \music
  >>
  \midi{\tempo 4=110}
}
