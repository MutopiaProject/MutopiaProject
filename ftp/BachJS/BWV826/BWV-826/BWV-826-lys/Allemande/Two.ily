\version "2.26.0"

\relative h' {
  \repeat volta 2 {
    s8. | % 0
    s1*4 | % 4
    r16 h16 c16 g16 as16 es16 f8 r16 g16 as16 f16 g16 d16 es8 ~ | % 5
    es16 f32 g32 as16 f16 d16 f8. ~ f16 f16 es16 d16 es8 f8 | % 6
    es4 r4 r16 f16 g16 d16 es8 r8 | % 7
    s2 r16 a16 b8 ~ b8 fis8 | % 8
    g4 r4 a4 r4 | % 9
    b4 r4 c4 r4 | % 10
    s1*5 | % 15
    % Without this direction, the tie of D runs through the natural and the
    % head of the B below it.
    r8 <d, g>8 <d g>8 <c fis>8 r16 \tieUp d8. ~ d16
  }
  \repeat volta 2 {
    s8. | % 16
    s1*15 | % 31
    r8 <g c es>8\arpeggio <g c>8 <f h>8 <es g>4.
  }
}
