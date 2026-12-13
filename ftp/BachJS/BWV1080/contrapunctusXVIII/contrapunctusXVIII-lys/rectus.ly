\version "2.8.0"

\include "contrapunctusXVIII.ly"

% Rectus midi file %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\score{
  <<
    \keepWithTag #'rectus \music
  >>
  \midi{\tempo 2=70}
}
