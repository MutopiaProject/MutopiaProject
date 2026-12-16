\version "2.26.0"

cembaloLeftIV = {
  \clef bass
  \time 3/4
  \repeat volta 2 {
    << { r4 g2 } \\ { c2 d4 } >> | % 1
    << { r4 g c' } \\ { e2 f4 } >> | % 2
    << { c'2 b4 } \\ { e4 d g } >> | % 3
    << { c'2. } \\ { r4 g e } >> | % 4
    << { r4 g c' } \\ { c2. } >> | % 5
    << { r4 a2 } \\ { fis2 d4 } >> | % 6
    << { g2 fis4 } \\ { r4 b, d } >> | % 7
    << { g2. } \\ { r4 d g, } >> | % 8
  }
  \repeat volta 2 {
    g,8 g f g e g | % 9
    g,8 g d g g, g | % 10
    c8 g b, g c g | % 11
    g,4 r8 g a b | % 12
    c'4 g a | % 13
    e4 f d | % 14
    e4 f g | % 15
    c4. g,8 c,4 | % 16
  }
}
