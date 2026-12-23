\version "2.11.30"

% Part quinte with modern clefs, as -dpart=quinte -dmodern-clefs of the
% Makefile set
#(ly:add-option 'part 'quinte "Part to engrave")
#(ly:add-option 'modern-clefs #t "Use modern clefs")
\include "lwv71-part.ly"
