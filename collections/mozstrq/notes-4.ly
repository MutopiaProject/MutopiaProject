\version "2.26.0"

% Bars 187 and 188 of the first violin part of the first movement of
% KV 465 as the Breitkopf & Haertel edition prints them, with a G sharp
% in place of the F that bar 67 has.

\header { tagline = ##f }
\paper { indent = 0 }

\relative c''' {
  \omit Staff.TimeSignature
  \set Score.currentBarNumber = 187
  c8 r a16[( gis b a] c8) r gis16[( e g f] |
  a8)
}
