\version "2.26.0"

% Bars 103 to 105 of the second violin part of the third movement of
% KV 464 as the Breitkopf & Haertel edition prints them, with a C in bar
% 104 that has no accidental, although bars 103 and 105 have C naturals.

\header { tagline = ##f }
\paper { indent = 0 }

\relative c' {
  \omit Staff.TimeSignature
  \time 2/4
  \set Score.currentBarNumber = 103
  \key d \major
  r4 d8[(\f c)] |
  b( cis4 d8) ~ |
  d[( c16. b32] c16.[ d32 b16. c32)] |
}
