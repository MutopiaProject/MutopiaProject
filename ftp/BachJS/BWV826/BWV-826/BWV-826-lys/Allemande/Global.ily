\version "2.24.0"

{
  \accidentalStyle modern
  \key c \minor
  \partial 8.
  \time 2/2
  \set Timing.beamExceptions = #'()
  \set Timing.baseMoment = #(ly:make-moment 1/4)
  \set Timing.beatStructure = #'(1 1 1 1)
  s8.
  s1*15
  s16*13
  \bar":|.|:"
  s16*2
  s1*15
  s8*7
  \bar":|."
}