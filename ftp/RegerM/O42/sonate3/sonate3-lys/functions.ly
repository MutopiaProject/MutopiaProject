% homemade functions for the Max Reger
% violin sonatas:

\version "2.26.0"

% Function Definitions:

% To make a 'homemade' grace note:
cbSmaller = {
  \set fontSize = #-3
  \override Stem.length-fraction = #0.7
  \override Flag.stroke-style = #"grace"
  \override Beam.beam-thickness = #0.25
  \override Beam.length-fraction = #0.6
}

% To return to normal notes:
cbNormal = {
  \set fontSize = #1
  \revert Stem.length-fraction
  \revert Flag.stroke-style
  \revert Beam.beam-thickness
  \revert Beam.length-fraction
}

cbDivide = {
  \set subdivideBeams = ##t
}

cbNoDivide = {
  \set subdivideBeams = ##f
}

% Make a unique dynamic mark, the ffz:
ffz = #(make-dynamic-script "ffz")
