\version "2.26.0"

globalIV = {
  \key d \major
  \time 2/4
  \tempo "Allegro"
  \repeat volta 2 {
    s2*154 |
  }
  \alternative {
    { s2 | }
    { s2 | }
  }
  \repeat volta 2 {
    s2*178 |
  }
  s2*50 |
  \fine
}
