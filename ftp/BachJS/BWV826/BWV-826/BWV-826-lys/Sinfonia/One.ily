\version "2.26.0"

\relative es'' {
  <c es>4 r16 es16 d16. es32 f4 r16 f16 f16. g32 | % 1
  as8. as16 as16 g32 f32 g16. d32 es4 r16 g16 g16. as32 | % 2
  <b g>4 r16 b,16 b16. c32 des8. des16 e4 | % 3
  <c f>4 r16 f16 g16. as32 d,4 r16 d16 g16. es32 | % 4
  % When a line break splits the tie of D, the second list raises the
  % continuation.  Without it, the continuation touches the natural of
  % the B below it.
  c4 ~ c32 es32 des32 c32 des16. f32 h,16. c32 h16. c32 d4-\shape #'(() ((0 . 0) (0 . 0) (0 . 0.2) (0 . 0))) ~ | % 5
  d2 ~ d16. g,32 a16. h32 c16. <g h>32 <a c>16. <h d>32 | % 6
  <es c>8. <es c>16 fis4 g2 | % 7
  \oneVoice g,16 c32 d32 es8 ~ es16 d32 c32 es32 d32 c32 h32 c16 g16 as16 f16 g16 c16 g16 f16 | % 8
  es16 c'32 d32 es32 d32 c16 g'16 c,16 as'16 c,16 h16 c16 d16 h16 \voiceOne g16 r16 r8 | % 9
  g'32 f32 es32 d32 c16 b16 ~ b16 des8 c16 as'32 g32 f32 e32 f8 ~ f32 g32 as32 g32 f32 es32 d32 es32 | % 10
  f32 es32 d32 c32 b16 as16 ~ as16 c8 b16 g'32 f32 es32 d32 es8 ~ es32 f32 g32 f32 es32 d32 c32 h32 | % 11
  \oneVoice c32 b32 as32 g32 f16 es'16 ~ es16 d32 c32 es32 d32 c32 h32 c32 d32 es32 f32 g16 c,16 ~ c16 h32 c32 d32 c32 h32 c32 | % 12
  as'32 g32 f32 e32 f16 des16 ~ des16 c32 des32 es32 des32 c32 des32 g32 f32 es32 d32 es16 c16 ~ c16 h32 c32 d32 c32 h32 c32 | % 13
  f32 c32 h32 a32 h16 d16 f32 b,32 as32 g32 as16 c16 f32 as,32 g32 f32 g8 ~ g32 f'32 g32 as32 g16 f16 | % 14
  g16 h,8 c16 ~ c16 b32 as32 g32 f32 es32 d32 es32 g32 f32 es32 f32 es32 d32 es32 d8 c8 | % 15
  r8 g'8 ~ g32 as32 g32 f32 g16 as16 b16 d16 es8 ~ es32 b32 es32 f32 g16 es16 | % 16
  des16 c16 f8 ~ f32 c32 f32 g32 as16 f16 es16 c16 d8 ~ d32 f32 g32 as32 b32 as32 g32 as32 | % 17
  b32 as32 g16 ~ g32 f32 e16 ~ e32 d32 c16 ~ c32 g'32 as32 b32 as32 g32 f16 ~ f32 es32 des16 ~ des32 c32 b16 ~ b32 f'32 g32 as32 | % 18
  g32 f32 e32 f32 b32 f32 e32 f32 as32 f32 e32 f32 g32 f32 e32 f32 f4 ~ f32 es32 d32 es32 f32 d32 es32 f32 | % 19
  b,32 d32 f32 g32 as8 ~ as32 g32 f32 as32 g32 f32 es32 d32 es32 b32 es32 f32 g8 ~ g32 f32 es32 g32 f32 es32 d32 c32 | % 20
  b'32( a32 g32 fis32) es16 d16 ~ d32 g32 a32 b32 cis,16 d16 ~ d32 fis32 g32 a32 c,32 es32 d32 c32 fis32 d32 e32 fis32 g32 a32 b32 c32 | % 21
  b32 a32 g32 fis32 ~ fis16 g16 ~ g16 d8 es16 ~ es16 h8 c16 ~ c32 b32 as32 g32 as16 c16 | % 22
  fis,32 es'32 d32 c32 b'16. a32 g8( fis16.) \prall g32 g4 ~ g32 f32 g32 as32 g32 f32 es32 d32 | % 23
  f32 es32 d32 c32 g'8 ~ g32 es32 f32 g32 f32 es32 d32 c32 es32 d32 c32 b32 g'8 ~ g32 d32 es32 f32 es32 d32 c32 b32 | % 24
  d32 c32 b32 a32 g'8 ~ g32 c,32 d32 es32 d32 c32 b32 a32 c32 b32 a32 g32 g'8 ~ g32 b,32 c32 d32 c32 b32 a32 g32 | % 25
  as4 ~ as32 as32 g32 as32 b32 as32 g32 as32 es'4 ~ es32 c32 h32 c32 d32 c32 h32 c32 | % 26
  fis16 es8 d16 g16 d8 c16 a'16 c,8 b16 ~ b32 d32 c32 b32 g'32 b,32 a32 g32 | % 27
  b'8 ~ \fermata b32 a32 g32 fis32 g32 b32 a32 g32 fis32 e32 d32 c32 b32 d32 c32 es32 d32 g32 fis32 e32 d32 c32 b32 a32 b32 d32 b32 g32 | % 28
  r16 e'32 fis32 fis32. \prall e64 fis32 g32 \voiceOne b,32 a32 g32 fis32 g16 b16 ~ b16 c32 b32 a32 b32 c32 a32 fis8. g16 | % 29
  g8 g16 a16 \oneVoice h8 c8 d8 es8 | % 30
  f16 es16 d16 es16 f8 g8 as8 d,8 | % 31
  f8 h,8 d8 g,8 g'16 f16 es16 d16 | % 32
  es8 c'4 b16 as16 g16 f16 es16 d16 | % 33
  c4 ~ c16 d16 e16 f16 g16 as16 b16 g16 | % 34
  e8 des'8 ~ des16 g,16 as16 b16 as16 g16 f16 e16 | % 35
  f16 g16 as8 ~ as16 g16 f16 es16 d16 c16 d16 f16 | % 36
  es16 f16 g8 ~ g16 f16 es16 d16 c16 h16 c16 es16 | % 37
  d16 as'16 d,16 c16 d16 es16 f16 g16 f16 es16 d16 c16 | % 38
  h16 g'16 f16 es16 d16 f16 d16 c16 h16 d16 h16 a16 | % 39
  g16 a16 h16 c16 d16 c16 h16 c16 d16 es16 f16 d16 | % 40
  h16 c16 d16 es16 f16 as16 g16 f16 es16 d16 c16 h16 | % 41
  c16 d16 es16 c16 a8 c8 f,8 es'8 | % 42
  b16 c16 d16 b16 g8 b8 es,8 d'8 | % 43
  a16 b16 c16 a16 fis8 a8 d,8 c'8 | % 44
  g16 a16 b16 g16 es16 g16 d16 g16 cis,16 b'16 a16 g16 | % 45
  fis16 e16 d16 e16 fis8 g8 a8 b8 | % 46
  c16 b16 a16 b16 c8 d8 es8 a,8 | % 47
  c8 fis,8 a8 d,8 d'16 c16 b16 a16 | % 48
  b16 a16 g16 a16 b8 c8 d8 es8 | % 49
  f16 es16 d16 c16 b16 f'16 c16 b16 as16 f'16 b,16 as16 | % 50
  g16 f16 es16 f16 g8 a8 h8 c8 | % 51
  d16 c16 h16 a16 g16 d'16 a16 g16 f16 d'16 g,16 f16 | % 52
  es16 c'16 g16 f16 es16 f16 g16 as16 g16 c16 g16 f16 | % 53
  es16 c'16 g16 f16 es16 f16 g16 as16 g16 c16 g16 f16 | % 54
  e16 b'16 g16 f16 e16 f16 g16 as16 g16 b16 g16 f16 | % 55
  e16 b'16 g16 f16 e16 g16 b16 des16 c16 b16 as16 g16 | % 56
  as16 f'16 c16 b16 as16 b16 c16 des16 c16 f16 c16 b16 | % 57
  as16 f'16 c16 b16 as16 b16 c16 des16 c16 f16 c16 b16 | % 58
  a16 es'16 c16 b16 a16 b16 c16 des16 c16 es16 c16 b16 | % 59
  a16 es'16 c16 b16 a16 c16 es16 ges16 f16 es16 des16 c16 | % 60
  des8 b8 c8 des8 es8 des8 | % 61
  c8 as8 b8 c8 des8 c8 | % 62
  b8 as8 b8 g8 as8 b8 | % 63
  e,16 d16 c16 d16 e8 f8 g8 as8 | % 64
  b16 as16 g16 as16 b8 c8 des8 g,8 | % 65
  b8 e,8 g8 c,8 c'16 b16 as16 g16 | % 66
  as16 g16 f8 ~ f16 as16 g16 f16 es16 d16 c16 b16 | % 67
  g'16 f16 es8 ~ es16 g16 f16 es16 d16 c16 h16 c16 | % 68
  f16 es16 d8 ~ d16 f16 es16 d16 c16 h16 a16 g16 | % 69
  es'16 f16 g8 ~ g8 f16 es16 d16 a'16 h16 c16 | % 70
  d16 c16 h16 c16 d16 g16 f16 es16 d16 c16 h16 a16 | % 71
  g4 ~ g16 a16 h16 c16 d16 es16 f16 d16 | % 72
  h8 as'8 ~ as16 d,16 es16 f16 es16 d16 c16 h16 | % 73
  c4 ~ c16 g'16 des16 c16 b16 es16 b16 as16 | % 74
  g16 as16 b16 c16 des8 b8 g'4 ~ | % 75
  g8 c,16 b16 as16 f'16 b,16 as16 g16 des'16 g,16 f16 | % 76
  e16 f16 g16 as16 b8 g8 e'8. \prallprall d32 e32 | % 77
  f8 f,16 g16 as8 b8 c8 d8 | % 78
  es16 d16 c16 d16 es8 f8 g8 as8 | % 79
  h,16 g'16 d16 c16 h16 c16 d16 es16 d16 g16 d16 c16 | % 80
  h16 g'16 d16 c16 h16 c16 d16 es16 d16 g16 d16 c16 | % 81
  h16 f'16 d16 c16 h16 c16 d16 es16 d16 f16 d16 c16 | % 82
  h16 f'16 d16 c16 h16 d16 f16 as16 g16 f16 es16 d16 | % 83
  es16 f16 g16 es16 c16 g'16 f16 es16 d16 c16 b16 as16 | % 84
  g16 as16 b8 ~ b16 c16 b16 as16 g16 f16 e16 d16 | % 85
  c16 g'16 c,16 b16 c16 d16 e16 f16 e16 g16 c,16 b16 | % 86
  c16 g'16 f16 e16 f16 c16 f16 g16 as16 b16 c16 d16 | % 87
  es16 d16 c16 d16 es8 f16 g16 as8 des,8 | % 88
  f8 h,8 d8 g,8 g'16 f16 es16 d16 | % 89
  \voiceOne es8. c16 c4( h8.) \prallprall c16 | % 90
  c2.\fermata |
}
