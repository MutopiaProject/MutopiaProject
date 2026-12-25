\version "2.26.0"

\header {
  title = "Draw on, Sweet Night"
  opus = "Second Set of Madrigals, No. 31"

  mutopiacomposer = "WilbyeJ"
  mutopiainstrument = "Voice (SSATTB)"
  date = "1609"
  source = "The Second Set of Madrigals, edited by George William Budd, London: Musical Antiquarian Society, 1846"
  style = "Renaissance"
  maintainer = "Yiyu Zhou"
  license = "CC0-1.0"
}

global = {
  \time 4/4
  s1*130 | % 1-130
  \fine
}

cantoI = {
  % Page 176
  a'1~\pp | % 1
  a'2 fis'4 g'4 | % 2
  a'1~ | % 3
  a'2 r2 | % 4
  r2 a'2 | % 5
  b'2 b'2 | % 6
  cis''1 | % 7
  R1*3 | % 8-10
  \barNumberCheck 11
  r2 d''2~ | % 11
  d''2 d''2~ | % 12
  d''2 cis''2 | % 13
  d''2. cis''8( b'8) | % 14
  a'1 | % 15
  R1 | % 16
  % Page 177
  R1*2 | % 17-18
  \barNumberCheck 19
  r2 d'2 | % 19
  e'2 e'2 | % 20
  fis'2 a'2 | % 21
  g'2 fis'2 | % 22
  e'2. e'4 | % 23
  d'2 d'2 | % 24
  R1 | % 25
  d'2 d''2~ | % 26
  d''2 cis''4( b'4) | % 27
  a'2 a'2~ | % 28
  a'2 g'2~ | % 29
  g'2 fis'2 | % 30
  e'2 e'2 | % 31
  R1*2 | % 32-33
  % Page 178
  R1*2 | % 34-35
  \barNumberCheck 36
  a'4\cresc c''2 bes'4 | % 36
  a'2 c''2 | % 37
  bes'4 a' a' g' | % 38
  a'1~ | % 39
  a'2 r4\! a'4\f | % 40
  d''4. c''8 bes'4 bes'4 | % 41
  a'2. c''4 | % 42
  bes'4 a' g' f' | % 43
  e'4( f'2 e'4) | % 44
  f'1 | % 45
  R1 | % 46
  % Page 179
  r2 r4 e''4 | % 47
  f''4. e''8 d''4 d''4 | % 48
  % Sharp broken in the source, clear in the Cantus of 1609
  e''4. d''8 cis''4 a'4~ | % 49
  a'4 d''2( cis''4) | % 50
  d''2 a'2\pp | % 51
  b'2 b'2 | % 52
  a'1 | % 53
  r4 d'4 d'4 e'4 | % 54
  fis'4 d'4 a'2~ | % 55
  a'2 fis'4 g'4 | % 56
  a'1~ | % 57
  a'1 | % 58
  R1 | % 59
  r2 d''2\cresc~ | % 60
  % Page 180
  d''2 b'4 cis''4 | % 61
  d''1~ | % 62
  d''2 r2\! | % 63
  R1 | % 64
  r2 d''2\mf~ | % 65
  d''2 cis''4 d''4 | % 66
  e''1~ | % 67
  e''2 r2 | % 68
  R1*6 | % 69-74
  \barNumberCheck 75
  r4 e'4\pp f'4 g'4 | % 75
  % Page 181
  a'1~ | % 76
  a'4 gis'8( fis'8 gis'2) | % 77
  a'1 | % 78
  r4 e'4\cresc f'4 g'4 | % 79
  a'2 g'2 | % 80
  f'2. f'4 | % 81
  e'4 f'4 g'2~( | % 82
  g'4 f'4) e'2 | % 83
  R1*7\! | % 84-90
  % Page 182
  R1*5 | % 91-95
  \barNumberCheck 96
  r4 a'4\pp a'4 a'4 | % 96
  b'2. b'4 | % 97
  cis''2 a'2 | % 98
  d''2 b'2 | % 99
  a'4 e'4 a'2~ | % 100
  a'4 g'4 fis'4 e'4 | % 101
  d'1 | % 102
  R1 | % 103
  % Page 183
  r4 fis'4 fis' fis' | % 104
  g'2. g'4 | % 105
  a'2 a' | % 106
  b'4.( a'8 b' c'' d''4) | % 107
  cis''4( d''2 cis''4) | % 108
  d''2 r4 a'4\cresc | % 109
  a'4 a' c''2 | % 110
  bes'4 a'2 g'4 | % 111
  g'4 f' e'2 | % 112
  d'2 r2\! | % 113
  R1 | % 114
  r4 f'4\mf f' f' | % 115
  a'2. g'4 | % 116
  f'4 e' d' d' | % 117
  % Page 184
  cis'4( d'2 cis'4) | % 118
  % C natural as in the Cantus of 1609, flat in the source
  d'4. c'8 d'8( e'8) f'4 | % 119
  e'8( d'8 d'4 e'4 a'4) | % 120
  a'1~ | % 121
  a'2 r4 a'4 | % 122
  a'4 a'4 c''2 | % 123
  bes'4 a'2 g'4 | % 124
  a'1~ | % 125
  a'2 bes'2 | % 126
  a'1~ | % 127
  a'1 | % 128
  a'1~ | % 129
  a'1 | % 130
}

cantoIWords = \lyricmode {
  % Page 176
  Draw __ on, sweet night, __ draw on, sweet night,
  best __ friend __ un -- to those cares
  % Page 177
  That do a -- rise from pain -- ful
  me -- lan -- cho -- ly,
  a -- rise __ from pain -- ful __
  me -- lan -- cho -- ly;
  % Page 178
  My life so ill through want of com -- fort fares, __
  That un -- to thee, to thee I
  con -- se -- crate it whol -- ly,
  % Page 179
  That un -- to thee I con -- se -- crate it __ whol -- ly.
  Sweet night, draw on, sweet night, draw on, O sweet __
  night, draw on, __ sweet __
  % Page 180
  night, draw on, __
  sweet __ night, draw "on -" __
  my griefs, when
  % Page 181
  they __ be __ told
  To shades and dark -- ness,
  find some ease from pain -- ing;
  % Page 182
  And while thou all in si -- lence dost en --
  fold, in si -- lence dost en -- fold,
  % Page 183
  And while thou all in si -- lence dost __
  en -- fold, I then shall have best time for my com -- plain -- ing,
  I then shall have best time for my com --
  % Page 184
  plain -- ing, for my com -- plain -- ing, __
  I then shall have best time for my __
  com -- plain -- ing.
}

cantoII = {
  % Page 176
  R1*3 | % 1-3
  \barNumberCheck 4
  r2 a'2~\pp | % 4
  a'2 a'2~ | % 5
  a'2 gis'2 | % 6
  a'1~ | % 7
  a'2 a'2 | % 8
  g'2. a'4 | % 9
  b'2 r2 | % 10
  R1*3 | % 11-13
  \barNumberCheck 14
  r2 d'2 | % 14
  d'2. e'4 | % 15
  fis'2 gis'2 | % 16
  % Page 177
  a'1 | % 17
  r2 a'2 | % 18
  b'2 b'2 | % 19
  cis''2 a'2 | % 20
  d''2. c''4 | % 21
  b'4 g'4 b'2 | % 22
  a'2 a'2 | % 23
  g'2 fis'2 | % 24
  e'2 e'2 | % 25
  d'2 d'2 | % 26
  R1 | % 27
  a'1 | % 28
  b'2. b'4 | % 29
  cis''2 d''2 | % 30
  e''2 e''2 | % 31
  r4 a'4\cresc c''2 | % 32
  bes'4 a'2 a'4 | % 33
  % Page 178
  g'4 f' bes' bes' | % 34
  a'1 | % 35
  R1*4\! | % 36-39
  \barNumberCheck 40
  r4 e''4\f f''4. e''8 | % 40
  d''4 d'' e''4. d''8 | % 41
  cis''4 a' c'' c'' | % 42
  d''2 d''2 | % 43
  c''1 | % 44
  c''2. c''4 | % 45
  d''4. c''8 bes'4 bes'4 | % 46
  % Page 179
  a'1~ | % 47
  a'2 r4 f'4 | % 48
  % B natural as in the edition of 1609, from the source's footnote; flats in the source
  b'4 b'4 a'2~ | % 49
  a'4 a'4 a'2 | % 50
  a'1 | % 51
  R1 | % 52
  r2 a'2\pp~ | % 53
  a'2 fis'4 g'4 | % 54
  a'1 | % 55
  R1*2 | % 56-57
  \barNumberCheck 58
  r2 d''2\cresc~ | % 58
  d''2 b'4 cis''4 | % 59
  d''1 | % 60
  % Page 180
  R1\! | % 61
  r2 a'2 | % 62
  b'2 b'2 | % 63
  a'1 | % 64
  R1*3 | % 65-67
  \barNumberCheck 68
  r2 a'2\pp~ | % 68
  a'2 gis'4 a'4 | % 69
  b'1 | % 70
  R1*4 | % 71-74
  \barNumberCheck 75
  r4 g'4\pp a'4 b'4 | % 75
  % Page 181
  c''4( d''4 e''2) | % 76
  d''1 | % 77
  cis''1 | % 78
  R1*4 | % 79-82
  \barNumberCheck 83
  r2 r4 e'4\cresc | % 83
  f'4 g'4 a'2 | % 84
  g'4 g'2 g'4 | % 85
  f'4 e'4 e'2~( | % 86
  e'2 d'2) | % 87
  e'1 | % 88
  R1*2\! | % 89-90
  % Page 182
  R1 | % 91
  \barNumberCheck 92
  r2 r4 e'4\pp | % 92
  e'4 e'4 fis'2~ | % 93
  fis'4 fis'4 gis'2 | % 94
  e'2 a'2~ | % 95
  a'4 g'4( fis'4 e'4 | % 96
  d'1) | % 97
  a'2 r2 | % 98
  R1 | % 99
  e'4 a'2 g'4 | % 100
  fis'4 d'4 d''2~ | % 101
  d''4 c''4 b'4 fis'8( g'8) | % 102
  a'2 r4 a'4 | % 103
  % Page 183
  a'4 a' b'2~ | % 104
  b'4 b' cis''2 | % 105
  a'2 d''~ | % 106
  d''4 c'' b'( a') | % 107
  g'1 | % 108
  a'1 | % 109
  R1*5 | % 110-114
  \barNumberCheck 115
  r2 r4 a'4\mf | % 115
  a'4 a' c''2 | % 116
  bes'4 a'2 g'4 | % 117
  % Page 184
  a'4 f'4 e'2 | % 118
  d'2 r2 | % 119
  R1*2 | % 120-121
  \barNumberCheck 122
  r4 f'4 f'4 f'4 | % 122
  a'2. g'4 | % 123
  f'4 e'4 d'4 d'4 | % 124
  cis'4 cis'2 e'4 | % 125
  e'4 e'4 g'2~ | % 126
  g'4 f'4 e'4 d'4 | % 127
  cis'4 f'4 e'2 | % 128
  fis'1~ | % 129
  fis'1 | % 130
}

cantoIIWords = \lyricmode {
  % Page 176
  Draw __ on, __ sweet night, __ draw on, sweet night,
  best friend un -- to those
  % Page 177
  cares That do a -- rise from pain -- ful
  me -- lan -- cho -- ly, from pain -- ful
  me -- lan -- cho -- ly,
  from pain -- ful me -- lan -- cho -- ly;
  My life so ill through
  % Page 178
  want of com -- fort fares,
  That un -- to thee, that un -- to thee I con -- se -- crate it
  whol -- ly, That un -- to thee, to
  % Page 179
  thee __ I con -- se -- crate __ it whol -- ly.
  Sweet __ night, draw on,
  sweet __ night, draw on,
  % Page 180
  sweet night, draw on,
  sweet __ night, draw "on -"
  my griefs, when
  % Page 181
  they __ be told
  To shades and dark -- ness, find some
  ease from pain -- ing;
  % Page 182
  And while thou all __ in si -- lence dost __ en -- fold,
  And while thou all in si -- lence dost en -- fold, And
  % Page 183
  while thou all __ in si -- lence, si -- lence dost
  en -- fold,
  I then shall have best time for
  % Page 184
  my com -- plain -- ing,
  I then shall have best time for my com -- plain -- ing,
  I then shall have __ best time for my com -- plain -- ing.
}

alto = {
  % Page 176
  R1 | % 1
  fis'1~\pp | % 2
  fis'2 e'4 d'4 | % 3
  cis'2. d'4 | % 4
  e'2 fis'2 | % 5
  d'2 d'2 | % 6
  e'1 | % 7
  r2 d'2~ | % 8
  d'2 b4 c'4 | % 9
  d'1~ | % 10
  d'1 | % 11
  r2 d'2 | % 12
  e'2 e'2 | % 13
  fis'1 | % 14
  R1 | % 15
  a'1~ | % 16
  % Page 177
  a'2 g'4 fis'4 | % 17
  e'2 d'2 | % 18
  d'1 | % 19
  R1 | % 20
  a1 | % 21
  b2 b2 | % 22
  cis'2 a2 | % 23
  d'1 | % 24
  R1 | % 25
  r2 a'2~ | % 26
  a'2 g'2~ | % 27
  g'2 fis'2~ | % 28
  fis'2 e'2~ | % 29
  e'4 d'4 d'2~ | % 30
  d'2 cis'2 | % 31
  f'4\cresc a'2 g'4 | % 32
  f'2. e'4 | % 33
  % Page 178
  d'8( e') f'4 f' e' | % 34
  f'1 | % 35
  r4\! e' f' g' | % 36
  a'2. g'4 | % 37
  f'4 e' d' d' | % 38
  cis'1~ | % 39
  cis'2 r2 | % 40
  R1 | % 41
  r4 e'4\f a'4. g'8 | % 42
  f'4 f' bes' a' | % 43
  g'4 f' g'2 | % 44
  a'4 f' a'4. g'8 | % 45
  f'4 f' g'4. f'8 | % 46
  % Page 179
  e'4 d'4 e'4 e'4 | % 47
  r2 d'2 | % 48
  g'4. f'8 e'4 cis'4 | % 49
  d'4 d'4 e'4 a'4 | % 50
  fis'4 d'4 fis'2\pp | % 51
  g'2 g'2 | % 52
  fis'1 | % 53
  % Sharp from the Altus of 1609, missing in the source
  fis'1~ | % 54
  fis'2 e'4 d'4 | % 55
  e'2 fis'2 | % 56
  e'2 e'2 | % 57
  d'1 | % 58
  b'1\cresc~ | % 59
  b'2 a'4 g'4 | % 60
  % Page 180
  a'2 g'2 | % 61
  a'2 d'2 | % 62
  d'1~ | % 63
  d'1 | % 64
  r2\! a'2\mf~ | % 65
  a'2 g'4 fis'4 | % 66
  e'1~ | % 67
  e'2 r2 | % 68
  R1*6 | % 69-74
  \barNumberCheck 75
  c'1\pp | % 75
  % Page 181
  c'2 c'2 | % 76
  b2 b2 | % 77
  a1 | % 78
  R1*4 | % 79-82
  \barNumberCheck 83
  r2 r4 a4\cresc | % 83
  d'4 e'4 f'2 | % 84
  e'4 e'2 d'4 | % 85
  c'2. b4 | % 86
  a4( gis4 a2) | % 87
  b4 b4\pp c'4 d'4 | % 88
  e'2 d'2 | % 89
  c'2 c'2 | % 90
  % Page 182
  b4 c'4 d'2~( | % 91
  d'4 c'4 b2) | % 92
  cis'1 | % 93
  r4 d'4 d'4 d'4 | % 94
  e'2. e'4 | % 95
  fis'2 d'2 | % 96
  g'2. g'4( | % 97
  % Sharp broken in the source, clear in the Altus of 1609
  fis'4 e'8 d'8 fis'4 e'4) | % 98
  d'1 | % 99
  R1 | % 100
  a2 a4 a4 | % 101
  b2. b4 | % 102
  cis'2 a2 | % 103
  % Page 183
  d'4.( c'8) b4( a) | % 104
  g1 | % 105
  R1*3 | % 106-108
  \barNumberCheck 109
  r4 f'4\cresc f' f' | % 109
  a'2. g'4 | % 110
  f'4 e' d' d' | % 111
  cis'4( d'2 cis'4) | % 112
  d'4 a' a' a' | % 113
  g'1 | % 114
  % Sharp from the Altus of 1609, missing in the source
  fis'2 r2\! | % 115
  R1*2 | % 116-117
  \barNumberCheck 118
  % Page 184
  r2 r4 a'4\mf | % 118
  f'4 f'4 bes'2~ | % 119
  bes'4 a'4 g'4 f'4 | % 120
  e'4 d'4 d'4( cis'4) | % 121
  d'2 r2 | % 122
  R1 | % 123
  r2 d'2 | % 124
  a'4 g'8( f'8) e'4.( d'8 | % 125
  cis'4) a4 r4 e'4 | % 126
  cis'4 d'4 e'4 f'8( g'8) | % 127
  a'4 d'4 e'2 | % 128
  d'1~ | % 129
  d'1 | % 130
}

altoWords = \lyricmode {
  % Page 176
  Draw __ on, sweet night, best friend un -- to those cares,
  draw __ on, sweet night, __ draw on, sweet night, best __
  % Page 177
  friend un -- to those cares
  That do a -- rise, a -- rise
  from __ pain -- ful __ me -- lan -- cho -- ly;
  My life so ill through
  % Page 178
  want of com -- fort fares,
  My life so ill through want of com -- fort fares, __
  That un -- to thee I con -- se -- crate it whol -- ly,
  That un -- to thee I con -- se --
  % Page 179
  crate it whol -- ly, That un -- to thee I con -- se -- crate it
  whol -- ly. Sweet night, draw on, sweet __ night, draw
  on, sweet night, draw on, sweet __ night, draw
  % Page 180
  on, sweet night, draw on, __
  sweet __ night, draw "on -" __
  my
  % Page 181
  griefs, when they be told
  To shades and dark -- ness, find some
  ease from pain -- ing,
  To shades and dark -- ness, find some
  % Page 182
  ease from pain -- ing; And while thou all in si -- lence dost en -- fold,
  And while thou all in si -- lence
  % Page 183
  dost en -- fold;
  I then shall have best time for my com -- plain -- ing,
  for my com -- plain -- ing,
  % Page 184
  I then shall have __ best time for my com -- plain -- ing,
  for my com -- plain -- ing,
  shall have best time for my com -- plain -- ing.
}

tenoreI = {
  % Page 176
  R1 | % 1
  d'1~\pp | % 2
  d'2 cis'4 b4 | % 3
  a2. b4 | % 4
  cis'2 d'2 | % 5
  b1 | % 6
  a2.( g4) | % 7
  fis1 | % 8
  r2 b2~ | % 9
  b2 a4 g4 | % 10
  fis2. g4 | % 11
  a2 b2 | % 12
  g2 g2 | % 13
  fis2 a2~ | % 14
  a2 fis4 g4 | % 15
  a1~ | % 16
  % Page 177
  a1 | % 17
  a2 a'2~ | % 18
  a'2 gis'2 | % 19
  a'2 a'2 | % 20
  d'1 | % 21
  R1*3 | % 22-24
  \barNumberCheck 25
  e'2 a'2~ | % 25
  a'4 g'4 fis'2~ | % 26
  fis'4 e'4 e'2~ | % 27
  e'4 d'4 d'2~ | % 28
  d'2 e'2 | % 29
  cis'4( a4) a'2~ | % 30
  a'2 r2 | % 31
  R1*2 | % 32-33
  % Page 178
  R1*2 | % 34-35
  \barNumberCheck 36
  c'2\cresc d'4 e' | % 36
  f'2. c'4 | % 37
  d'4 e' f' d' | % 38
  e'2. e'4\f | % 39
  a'4. g'8 f'2~ | % 40
  f'4 f' g'4. f'8 | % 41
  e'2. e'4 | % 42
  d'4. c'8 d'( e') f'4 | % 43
  c'1 | % 44
  c'1 | % 45
  R1 | % 46
  % Page 179
  r2 r4 a4 | % 47
  d'4. c'8 bes4. a8 | % 48
  g2 r4 e'4 | % 49
  a'4 f'4 e'4 e'4 | % 50
  d'4 d'4 r2 | % 51
  R1*2 | % 52-53
  \barNumberCheck 54
  d'1\pp~ | % 54
  d'2 cis'4 b4 | % 55
  cis'2 d'2 | % 56
  a2. g4 | % 57
  fis1 | % 58
  r4 g4\cresc g4 a4 | % 59
  b4 g4 d'2~ | % 60
  % Page 180
  d'4 d'4 d'4 e'4 | % 61
  fis'2 fis'2 | % 62
  g'2 g'2 | % 63
  fis'1 | % 64
  r2\! fis'2\mf~ | % 65
  fis'2 e'4 d'4 | % 66
  cis'1~ | % 67
  cis'2 e'2\pp~ | % 68
  e'2 d'4 c'4 | % 69
  b1 | % 70
  r4 b4\cresc c'4 d'4 | % 71
  e'4( f'4 g'2~ | % 72
  g'2) f'2 | % 73
  e'1 | % 74
  R1\! | % 75
  % Page 181
  R1*3 | % 76-78
  \barNumberCheck 79
  r4 cis'4\cresc d'4 e'4 | % 79
  f'2 e'2~ | % 80
  e'4 d'2 d'4 | % 81
  cis'4 d'4 e'4( d'4 | % 82
  cis'4) d'2 cis'4 | % 83
  d'4 b4 a4 b4 | % 84
  c'2 g2 | % 85
  a2. g4 | % 86
  f2 f2 | % 87
  R1*3\! | % 88-90
  % Page 182
  R1*2 | % 91-92
  \barNumberCheck 93
  r4 a4\pp a4 a4 | % 93
  b2 b2 | % 94
  cis'2 a2 | % 95
  d'2.( c'4) | % 96
  b4( a4 b2) | % 97
  a2 a'2 | % 98
  g'2. fis'4 | % 99
  e'2 e'2 | % 100
  d'1 | % 101
  d'2 d'4 d'4 | % 102
  e'2 e'2 | % 103
  % Page 183
  fis'2 d' | % 104
  g'2 e' | % 105
  d'4. c'8 b4 a | % 106
  g4 d' d' d' | % 107
  e'2 e' | % 108
  fis'4 d'\cresc d' d' | % 109
  f'2. e'4 | % 110
  d'4 c' bes bes | % 111
  a4 a2 a4 | % 112
  a4 a c'2~( | % 113
  c'2 bes) | % 114
  a1 | % 115
  r4\! c'4\mf c' c' | % 116
  d'2. d'4 | % 117
  % Page 184
  e'4 f'8( g'8) a'2 | % 118
  R1 | % 119
  r4 a4 b8( c'8) d'8( b8) | % 120
  cis'4 f'4 e'2 | % 121
  d'1 | % 122
  R1*2 | % 123-124
  \barNumberCheck 125
  r2 r4 cis'4 | % 125
  cis'4 cis'4 e'2~ | % 126
  % C natural as in the Sextus of 1609, sharp in the source
  e'4 d'4 c'4 f'4 | % 127
  e'4 d'4 d'4( cis'4) | % 128
  d'1~ | % 129
  d'1 | % 130
}

tenoreIWords = \lyricmode {
  % Page 176
  Draw __ on, sweet night, best friend un -- to those cares,
  Draw __ on, sweet night, best friend un -- to those cares,
  Draw __ on, sweet night, __
  % Page 177
  best friend __ un -- to those cares
  That do __ a -- rise __ from pain -- ful
  me -- lan -- cho -- ly; __
  % Page 178
  My life so ill through want of com -- fort fares,
  That un -- to thee, __ that un -- to thee I
  con -- se -- crate it whol -- ly,
  % Page 179
  That un -- to thee, to thee I con -- se -- crate it whol -- ly.
  Sweet __ night, draw on, sweet night, draw on,
  sweet night, draw on, draw on, __
  % Page 180
  sweet night, draw on, sweet night, draw on,
  sweet __ night, draw on, __
  sweet __ night, draw "on -"
  my griefs, when they __ be told.
  % Page 181
  To shades and dark -- ness, __
  find some ease from pain -- ing,
  To shades and dark -- ness, find some
  ease from pain -- ing;
  % Page 182
  And while thou all in si -- lence dost __ en -- fold, in si -- lence
  dost en -- fold, And while thou all in
  % Page 183
  si -- lence dost en -- fold, And while thou all in si -- lence
  dost en -- fold, I then shall have best time for my com -- plain -- ing,
  for my com -- plain -- ing,
  I then shall have, shall
  % Page 184
  have best time, best time for my com -- plain -- ing,
  I then shall have __ best time for my com -- plain -- ing.
}

tenoreII = {
  % Page 176
  R1*8 | % 1-8
  \barNumberCheck 9
  g1~\pp | % 9
  g2 fis4 e4 | % 10
  d2. e4 | % 11
  fis2 g2 | % 12
  e2 e2 | % 13
  d1 | % 14
  fis1~ | % 15
  fis2 e4 d4 | % 16
  % Page 177
  cis2 d2 | % 17
  e2 fis2 | % 18
  d2 d2 | % 19
  a2. g4 | % 20
  fis1 | % 21
  g1 | % 22
  a1 | % 23
  r2 d2 | % 24
  e2 e2 | % 25
  fis2 d2 | % 26
  g2. g4 | % 27
  a2 c'2 | % 28
  b1 | % 29
  a1 | % 30
  R1 | % 31
  d'4\cresc f'2 e'4 | % 32
  d'2. c'4 | % 33
  % Page 178
  bes4 a g g | % 34
  f1 | % 35
  R1*4\! | % 36-39
  \barNumberCheck 40
  r4 a4\f d'4. c'8 | % 40
  bes4. a8 g4 g | % 41
  a2 r2 | % 42
  bes2 bes2~ | % 43
  bes4 a g g | % 44
  f8 f c'4 f'4. e'8 | % 45
  d'4 d' e'4. d'8 | % 46
  % Page 179
  cis'4 d'4 d'4 cis'4 | % 47
  d'1~ | % 48
  d'2 r4 a4 | % 49
  a2 a2 | % 50
  r2 d'2\pp | % 51
  b2. cis'4 | % 52
  d'1 | % 53
  R1*2 | % 54-55
  \barNumberCheck 56
  r2 d'2 | % 56
  d'2 cis'2 | % 57
  d'1 | % 58
  g1\cresc~ | % 59
  g2 fis4 e4 | % 60
  % Page 180
  fis2 g2 | % 61
  d2 r2\! | % 62
  R1*2 | % 63-64
  \barNumberCheck 65
  d'1\mf | % 65
  a1~ | % 66
  a1 | % 67
  r2 c'2\pp~ | % 68
  c'2 b4 a4 | % 69
  gis1 | % 70
  r4 g4\cresc a4 b4 | % 71
  c'2 c'2~( | % 72
  c'4 b8 a8 b2) | % 73
  c'1 | % 74
  R1\! | % 75
  % Page 181
  R1*3 | % 76-78
  \barNumberCheck 79
  a1\cresc | % 79
  a4 b4 c'4 c4 | % 80
  f2. g4 | % 81
  a2 g2 | % 82
  a1 | % 83
  d1 | % 84
  R1*3\! | % 85-87
  \barNumberCheck 88
  r4 gis4\pp a4 b4 | % 88
  c'2 b2~ | % 89
  b4 a2 a4 | % 90
  % Page 182
  gis4 a4 b4 a4 | % 91
  gis4( a2 gis4) | % 92
  a2 r2 | % 93
  R1*5 | % 94-98
  \barNumberCheck 99
  r4 d4 d4 d4 | % 99
  e2. e4 | % 100
  fis2 d2 | % 101
  g2 d2 | % 102
  a2. g4 | % 103
  % Page 183
  fis4 d d'4. c'8 | % 104
  b2 g | % 105
  d'2. c'4 | % 106
  b1 | % 107
  e'1 | % 108
  a2 r2 | % 109
  R1*2 | % 110-111
  \barNumberCheck 112
  r2 a2\cresc | % 112
  fis2. fis4 | % 113
  g1 | % 114
  d2 r2\! | % 115
  R1*2 | % 116-117
  \barNumberCheck 118
  % Page 184
  r4 a4\mf a4 a4 | % 118
  bes2. a4 | % 119
  g4 f4 e4 d4 | % 120
  a1 | % 121
  d2 r2 | % 122
  r4 c'4 c'4 c'4 | % 123
  d'2 d'2 | % 124
  e'1 | % 125
  R1 | % 126
  a2 a4 a4 | % 127
  a1 | % 128
  a1~ | % 129
  a1 | % 130
}

tenoreIIWords = \lyricmode {
  % Page 176
  Draw __ on, sweet night, best friend un -- to those cares,
  Draw __ on, sweet
  % Page 177
  night, best friend un -- to those cares, un -- to those cares
  That do a -- rise from pain -- ful me -- lan -- cho -- ly;
  My life so ill through
  % Page 178
  want of com -- fort fares,
  That un -- to thee, that un -- to thee
  I con -- se -- crate it whol -- ly, That un -- to
  thee, that un -- to
  % Page 179
  thee I con -- se -- crate __ it whol -- ly.
  Sweet night, draw on, sweet night, draw on,
  sweet __ night, draw
  % Page 180
  on, draw on,
  sweet night, __
  sweet __ night, draw "on -"
  my griefs, when they be __ told.
  % Page 181
  To shades and dark -- ness,
  find some ease from pain -- ing,
  To shades and dark -- ness, __ find some
  % Page 182
  ease, some ease from pain -- ing;
  And while thou all in si -- lence dost en -- fold, And
  % Page 183
  while thou all in si -- lence, si -- lence dost
  en -- fold,
  for my com -- plain -- ing,
  % Page 184
  I then shall have best time for my com -- plain -- ing,
  I then shall have best time
  for my com -- plain -- ing.
}

basso = {
  % Page 176
  R1*14 | % 1-14
  \barNumberCheck 15
  d1~\pp | % 15
  d2 cis4 b,4 | % 16
  % Page 177
  a,2. b,4 | % 17
  cis2 d2 | % 18
  b,2 b,2 | % 19
  a,1 | % 20
  R1*2 | % 21-22
  \barNumberCheck 23
  a,1 | % 23
  b,2 b,2 | % 24
  cis2 a,2 | % 25
  d1 | % 26
  e1 | % 27
  fis2 d2 | % 28
  g1 | % 29
  a1~ | % 30
  a1 | % 31
  R1*2 | % 32-33
  % Page 178
  R1*2 | % 34-35
  \barNumberCheck 36
  f4\cresc a2 g4 | % 36
  f2. e4 | % 37
  d4 c bes, bes, | % 38
  a,1~ | % 39
  a,2 r2\! | % 40
  R1 | % 41
  r4 a,4\f a, a, | % 42
  bes,2 bes,2 | % 43
  c1 | % 44
  f2. f4 | % 45
  bes4. a8 g4 g | % 46
  % Page 179
  a1 | % 47
  R1 | % 48
  r4 g4 a4. g8 | % 49
  f4 d4 a2 | % 50
  d1 | % 51
  R1*9 | % 52-60
  % Page 180
  R1 | % 61
  \barNumberCheck 62
  r2 d2\cresc | % 62
  % C natural as in the Bassus of 1609, sharp added in the source and footnoted
  b,2. c4 | % 63
  d1 | % 64
  R1*3\! | % 65-67
  \barNumberCheck 68
  a,1\pp | % 68
  e1~ | % 69
  e1 | % 70
  e1\cresc | % 71
  e2 e2 | % 72
  d2 d2 | % 73
  c1 | % 74
  R1\! | % 75
  % Page 181
  R1*12 | % 76-87
  \barNumberCheck 88
  e1\pp | % 88
  e4 f4 g4 g,4 | % 89
  c2. d4 | % 90
  % Page 182
  e2 d2 | % 91
  e1 | % 92
  a,1 | % 93
  R1*4 | % 94-97
  \barNumberCheck 98
  r4 a,4 a,4 a,4 | % 98
  b,2. b,4 | % 99
  cis2 a,2 | % 100
  d2.( cis4) | % 101
  b,4( a,4 b,2) | % 102
  a,2 r2 | % 103
  % Page 183
  d2 d4 d | % 104
  e2. e4 | % 105
  fis2 d | % 106
  g2.( fis4) | % 107
  e4( d e2) | % 108
  d1 | % 109
  R1*5 | % 110-114
  \barNumberCheck 115
  r4 d4\mf d d | % 115
  f2. e4 | % 116
  d4 c bes, bes, | % 117
  % Page 184
  a,2 a,2 | % 118
  R1*3 | % 119-121
  \barNumberCheck 122
  r4 d4 d4 d4 | % 122
  f2. e4 | % 123
  d4 c4 bes,4 bes,4 | % 124
  a,1~ | % 125
  a,2 g,2 | % 126
  a,1~ | % 127
  a,1 | % 128
  d1~ | % 129
  d1 | % 130
}

bassoWords = \lyricmode {
  % Page 176
  Draw __ on, sweet
  % Page 177
  night, best friend un -- to those cares
  That do a -- rise from pain -- ful me -- lan -- cho -- ly; __
  % Page 178
  My life so ill through want of com -- fort fares, __
  I con -- se -- crate it whol -- ly, That un -- to thee, to
  % Page 179
  thee. I con -- se -- crate it whol -- ly.
  % Page 180
  Sweet night, draw on,
  draw "on -" __
  my griefs, when they be told
  % Page 181
  To shades and dark -- ness, find some
  % Page 182
  ease from pain -- ing; And while thou all in si -- lence dost __ en -- fold,
  % Page 183
  And while thou all in si -- lence dost __
  en -- fold,
  I then shall have best time for my com --
  % Page 184
  plain -- ing,
  I then shall have best time, best time for my __
  com -- plain -- ing.
}

\score {
  \new ChoirStaff <<
    \new Staff \with {
      instrumentName = "Canto I"
      midiInstrument = "choir aahs"
    } <<
      \global
      \new Voice = "cantoI" \cantoI
    >>
    \new Lyrics \lyricsto "cantoI" \cantoIWords
    \new Staff \with {
      instrumentName = "Canto II"
      midiInstrument = "choir aahs"
    } <<
      \global
      \new Voice = "cantoII" \cantoII
    >>
    \new Lyrics \lyricsto "cantoII" \cantoIIWords
    \new Staff \with {
      instrumentName = "Alto"
      midiInstrument = "choir aahs"
    } <<
      \global
      \new Voice = "alto" \alto
    >>
    \new Lyrics \lyricsto "alto" \altoWords
    \new Staff \with {
      instrumentName = "Tenore I"
      midiInstrument = "choir aahs"
    } <<
      \global
      \clef "treble_8"
      \new Voice = "tenoreI" \tenoreI
    >>
    \new Lyrics \lyricsto "tenoreI" \tenoreIWords
    \new Staff \with {
      instrumentName = "Tenore II"
      midiInstrument = "choir aahs"
    } <<
      \global
      \clef "treble_8"
      \new Voice = "tenoreII" \tenoreII
    >>
    \new Lyrics \lyricsto "tenoreII" \tenoreIIWords
    \new Staff \with {
      instrumentName = "Basso"
      midiInstrument = "choir aahs"
    } <<
      \global
      \clef bass
      \new Voice = "basso" \basso
    >>
    \new Lyrics \lyricsto "basso" \bassoWords
  >>
  \layout { }
  \midi {
    \tempo 2 = 56
  }
}
