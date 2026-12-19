\version "2.26.0"

\relative c {
  c4 r4 c4
  r4 | % 1
  r4 c4 c4 r4 | % 2
  c4 r4 r4 c4 | % 3
  c4 r4 r16 c16 c16. b32 b4 | % 4
  s2 s4 r16 d16 d16. es32 | % 5
  % Without this override, the dot of B sits on the head of the G below
  % it.  The source also prints the dot above the B.
  f8. f16 \once \dotsUp h,8. h16 s4 s4 | % 6
  r4 g4 g2 | % 7
  s1*20 | % 27
  cis4 r4 d2 ~ | % 28
  d1 | % 29
  g,8 r8 r2 | % 30
}
