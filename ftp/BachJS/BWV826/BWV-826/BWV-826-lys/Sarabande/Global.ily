\version "2.26.0"

{
  \key c \minor
  \time 3/4
  % Without this setting, the eighths of a bar are beamed together.  The
  % source beams them by quarter note.
  \set Timing.beamExceptions = #'()
  \repeat volta 2 {
    s2.*8 |
  }
  \repeat volta 2 {
    s2.*16 |
  }
}
