\version "2.8.0"

\include "contrapunctusXVI.ly"

% Inversus midi file %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\score{
  <<
    \keepWithTag #'inversus \music
  >>
  \midi{\tempo 4=110}
}
