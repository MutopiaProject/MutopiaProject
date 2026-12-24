\version "2.26.0"

globalI = {
  \key d \major
  \time 2/2
  \tempo "Allegretto"
  \partial 4
  \repeat volta 2 {
    s4 |
    s1*97 |
    s2.
  }
  s4 |
  s1*2 |
  \repeat volta 2 {
    s1*140 |
  }
  \alternative {
    { s1*2 | }
    { s1*2 | }
  }
  s1*24 |
  \fine
}
