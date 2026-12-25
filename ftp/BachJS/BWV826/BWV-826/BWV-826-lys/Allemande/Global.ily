\version "2.26.0"

{
  \key c \minor
  \partial 8.
  \time 2/2
  % Without this setting, the sixteenths are beamed by half bar.  The
  % source beams them by quarter note.
  \set Timing.beatBase = #1/4
  \repeat volta 2 {
    s8. |
    s1*15 |
    s16*13
  }
  \repeat volta 2 {
    \partial 8.
    s8. |
    s1*15 |
    s8*7
  }
}
