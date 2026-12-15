pianoLayout = \layout {
  % [Convert-ly] The Dynamics context is now included by default.
  \context {
    \PianoStaff
    \accepts Dynamics
  }
}

standardTextScriptLayout =
\override TextScript.extra-offset = #'(0 . 1.7)
