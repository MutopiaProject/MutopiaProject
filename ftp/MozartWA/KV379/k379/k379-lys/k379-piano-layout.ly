% -*- mode: LilyPond; coding: utf-8; -*-

\version "2.26.0"

pianoLayout = \layout {
  % [Convert-ly] The Dynamics context is now included by default.
  \context {
    \PianoStaff
    \accepts Dynamics
    \override VerticalAlignment.forced-distance = #6
  }
}
