\version "2.26.0"

% Bars 103 to 105 of the viola part of the first movement of KV 387 as
% the Breitkopf & Haertel edition prints them, with a slur from the D in
% bar 103 to the first sixteenth-note A in bar 104 where bar 105 has a
% tie.

\header { tagline = ##f }
\paper { indent = 0 }

\relative c' {
  \omit Staff.TimeSignature
  \set Score.currentBarNumber = 103
  \clef alto
  \key g \major
  a4 r r d\f( |
  a'2 a16)[( gis a gis] a[ gis a gis)] |
  a2 ~ a16[( gis a gis] a[ gis a gis)] |
}
