\version "2.26.0"

continuoV = {
  \clef bass
  \time 3/4
  \repeat volta 2 {
    a,4 a g | % 1
    f4 d e | % 2
    a,4 e e, | % 3
    a,4 c e | % 4
    a4 g f | % 5
    e4 d c | % 6
    f4 g g, | % 7
  }
  \alternative {
    { c8 d e d c b, | } % 8
    { c4 g, c, | } % 9
  }
  \repeat volta 2 {
    c4 b, a, | % 10
    b,4 e e, | % 11
    a,4 d d, | % 12
    g,4 a, b, | % 13
    c4 c' b | % 14
    a4 c' fis | % 15
    g4 a b | % 16
    e8 d e f e d | % 17
    cis4 a g | % 18
    f4 r d | % 19
    b,4 g f | % 20
    e4 r c | % 21
    a,4 f e | % 22
    d4 b, gis | % 23
    a4 f d | % 24
    e4 gis e | % 25
    a8 e f e d c | % 26
    d8 b e d c b, | % 27
    c4 d e | % 28
    a,2. | % 29
  }
}
