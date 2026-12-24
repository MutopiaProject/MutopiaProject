\version "2.26.0"

continuoI = {
  \clef bass
  \time 4/4
  c4 g d a | % 1
  f4 g c c' | % 2
  a4 f bes g | % 3
  a4 d a a, | % 4
  d4 g c f | % 5
  bes,4 c f, f | % 6
  d4 g e a | % 7
  f4 d a f | % 8
  c'4 g a f | % 9
  g4 g, c2~ | % 10
  \repeat unfold 14 { c1~ | } % 11 to 24
  c2~ c4 b, | % 25
  a,2 g,\fermata | % 26
  \fine
}
