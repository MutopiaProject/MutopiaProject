\version "2.11.30"

% Part basse-continue with modern clefs, as -dpart=basse-continue -dmodern-clefs of the
% Makefile set
#(ly:add-option 'part 'basse-continue "Part to engrave")
#(ly:add-option 'modern-clefs #t "Use modern clefs")
\include "lwv71-part.ly"
