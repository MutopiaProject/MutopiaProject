\version "2.24.0"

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
