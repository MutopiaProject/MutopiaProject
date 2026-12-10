\version "2.26.0"

% Move to the upper staff
up = {
  \change Staff = "up"
}

% Move to the lower staff
down = {
  \change Staff = "down"
}

% Move to the upper staff as its lower voice
UP = {
  \change Staff = "up"
  \voiceTwo
}

% Move to the lower staff as its upper voice
DOWN = {
  \change Staff = "down"
  \voiceOne
}
