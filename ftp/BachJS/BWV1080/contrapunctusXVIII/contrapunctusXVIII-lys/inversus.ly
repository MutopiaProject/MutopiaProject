\version "2.8.0"

\include "contrapunctusXVIII.ly"

% Inversus midi file %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\score{
  <<
    \keepWithTag #'inversus \music
  >>
  \midi{\tempo 2=70}
}
