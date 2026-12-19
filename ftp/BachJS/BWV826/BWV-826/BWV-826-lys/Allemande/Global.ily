\version "2.26.0"

{
  \accidentalStyle modern
  \key c \minor
  \partial 8.
  \time 2/2
  \set Timing.beamExceptions = #'()
  \set Timing.beatBase = #1/4
  \set Timing.beatStructure = #'(1 1 1 1)
  \repeat volta 2 {
    s8.
    s1*15
    s16*13
  }
  \repeat volta 2 {
    \partial 8.
    s8.
    s1*15
    s8*7
  }
}
