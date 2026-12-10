\version "2.26.0"

{
  \accidentalStyle modern
  \key c \minor
  \time 3/4
    \set Timing.beamExceptions = #'()
  \set Timing.beatBase = #1/4
  \set Timing.beatStructure = #'(1 1 1)
  \repeat volta 2 {
    s2.*8
  }
  \repeat volta 2 {
    s2.*16
  }
}