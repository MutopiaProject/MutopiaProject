\version "2.26.0"

% Bars 48 to 50 of the first violin part of the third movement of KV 387
% as the Breitkopf & Haertel edition prints them, with a sixteenth note
% at the end of bars 48 and 49, which makes them too long by a
% thirty-second.

\header { tagline = ##f }
\paper { indent = 0 }

\relative c' {
  \omit Staff.TimeSignature
  \set Score.currentBarNumber = 48
  \cadenzaOn
  d8 r g'\p r r r16. g,16 \bar "|"
  as8 r as' r r r16. as,16 \bar "|"
  g8 r g' r r4 \bar "|"
}
