\version "2.26.0"

shiftR = {
  \once \override NoteColumn.force-hshift = #1
}

up = {
  \change Staff = "up"
}

down = {
  \change Staff = "down"
}

UP = {
  \change Staff = "up"
  \voiceTwo
}

DOWN = {
  \change Staff = "down"
  \voiceOne
}

% Without this shape, the end of a slur meets the start of a tie from its
% last note in a V.
slurBeforeTie = \shape #'((0 . 0) (0 . 0) (0 . 0) (-0.4 . 0)) \etc
