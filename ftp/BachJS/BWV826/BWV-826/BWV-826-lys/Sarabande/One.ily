\version "2.26.0"

\relative g' {
  \repeat volta 2 {
    g16 c16 d16 es16 f,16
    es'16 d8 ~ d16 f,16 g16 as16 | % 1
    g16 d'16 es16 f16 es16 h16 c8 ~ c16 g16 as!16 b16 | % 2
    a16 es'16 f16 g16 h,16 f'16 g16 as16 c,16 g'16 f16 es16
    | % 3
    \oneVoice d16 es16 f16 d16 h4 \prall g4 | % 4
    es'16 g,16 as16 b16 as16 g16 f8 ~ f16 c'16 d16 es16 | % 5
    d16 f,16 g16 as16 g16 f16 es8 ~ es16 b'16 c16 des16 | % 6
    c16 g16 f16 es16 d16 c'16 b16 as16 f'8. \voiceOne as,16 | % 7
    as4 g2 | % 8
  }
  \repeat volta 2 {
    \oneVoice b16 es16 g8 ~ g16 c,16 b16 as16 b16 es16 f16 g16 | % 9
    f16 a16 b8 ~ b16 g16 f16 es16 f16 b,16 a16 b16 | % 10
    es16 d16 c8 ~ c16 g'16 f16 es16 a16 b16 c8 ~ | % 11
    c16 es,16 d16 c16 d16 f16 d16 a16 b4 ~ | % 12
    b16 des16 c16 b16 g'16 b,16 as16 g16 as16( c16 f16 g16) | % 13
    % Without this override, the slur touches the flat of G at some paper
    % sizes.
    a16-\tweak details.accidental-collision #1000 ( ges16 f16 es16) c'16
    es,16( des16 c16) des16( f16 b16) as16
    | % 14
    ges16( f16 e16 f16) des16( c16 h16 c16) as'16 g16 f16 e16 | % 15
    % Without this override, the slur touches the flat of D and the natural
    % of E at some paper sizes.
    f16 c16-\tweak details.accidental-collision #1000 ( des16 e16) f16
    b,16( as16 g16) f4 ~ | % 16
    f16 es'16 d16 c16 d16 as'16 b,16 f'16 g16 as,16 g16 f16
    | % 17
    es16 d'16 c16 h16 c16 g'16 as,16 es'16 f16 g,16 f16 es16
    | % 18
    d16 c'16 h16 a16 h16 f'16 g,16 d'16 es16 f,16 es16 d16 | % 19
    c16 g'16 fis16 a16 c16 a16 h16 d16 g,16 f'16 es16 d16 | % 20
    es16 g16 c,16 h16 c4 ~ c16 es16 as,16 g16 | % 21
    as4 ~ as16 c16 f,16 e16 f4 ~ | % 22
    f16 as16 des16 c16 e16 f16 h,16 c16 fis,16 g16 es'16 h16
    | % 23
    c16 f,16 es16 d16 <es g c>2\fermata
  }
}
