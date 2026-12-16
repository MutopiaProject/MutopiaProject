\version "2.26.0"

globalII = {
  \key d \major
  \time 3/4
  \tempo "Allegretto"
  \partial 4
  % Menuetto
  \repeat volta 2 {
    s4 \segnoMark 1 |
    s2.*7 |
    s2
  }
  \repeat volta 2 {
    s4 |
    s2.*19 |
    s2
  }
  % Trio
  \repeat volta 2 {
    \key d \minor
    \sectionLabel "Trio"
    s4 |
    s2.*7 |
    s2
  }
  \repeat volta 2 {
    s4 |
    s2.*15 |
  }
  \alternative {
    { s2 }
    { s2. | }
  }
  s2.*3 |
  \section
  \jump \markup { attacca il Menuetto dal Segno \segno }
  \key d \major
}
