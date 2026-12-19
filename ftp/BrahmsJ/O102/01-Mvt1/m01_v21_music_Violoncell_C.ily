%  work         : Double Concerto Op102
%  typesetter   : Sébastien MANEN
%  date         : Thursday 20 April 2023, 19:50
%###############################################################################
%#                          M U S I C   S E C T I O N                          #
%###############################################################################
musicVioloncellMvtI = \relative c' {
  \clef bass
  \key a \minor
  %	\transposition a
  % Bars 1 to 5
  e4._\fmarc d8 b4 r
  c4. b8 e,4 r
  a-. r b-. r
  c-. a-. f'-. d-.
  R1\fermata
  % Bars 6 to 10
  R1*51
  % Bars 11 to 15

  % Bars 16 to 20

  % Bars 21 to 25

  % Bars 26 to 30

  % Bars 31 to 35

  % Bars 36 to 40

  % Bars 41 to 45

  % Bars 46 to 50

  % Bars 51 to 55

  % Bars 56 to 60
  \mark \default
  a,4.-\tweak X-offset #-2 \ff b8 c4 r
  d4. e8 f4 r
  g2 a4. f8
  b4. g8 c4. a8
  % Bars 61 to 65
  d2-> dis->
  \tupletUp \tuplet 3/2 2 {\tupletOffset #5.5 e2-> d!4-. c( b) a-.}
  d2-> dis->
  \tuplet 3/2 2 {\tupletOffset #5.5 e2-> d!4-. c( g) c,-.}
  \tupletOffset #2.5 \tuplet 3/2 2 {f2\< b,4 e2 a,4} \tupletNeutral
  % Bars 66 to 70
  d2 c\!
  b8:16-\tweak X-offset #-3.7 \ff\< dis: fis: a:\! \shape #'((0 . -0.5)(0 . -0.5)(0 . -0.5)(0 . -0.5)) Slur c4.(\> b8)\!
  b,8:16\< e: g: ais!:\! \shape #'((0 . -0.5)(0 . -0.5)(0 . -0.5)(0 . -0.5)) Slur c4.\>( b8)\!
  cis,8:16 e: a!: cis: dis,2
  e8:16 g: ais: b: b,2
  % Bars 71 to 75
  c2->\p c->
  c-> c->
  d!-\alterBroken shorten-pair #'(()(0 . -8)) \< e
  f g\!
  aes4-.\f bes2-> c4-.
  % Bars 76 to 80
  f,-. r f,-. r
  c''8-.\sf c4 c8~ c-.\sf c4 c8(
  bes)-.\sf bes4 bes8( g-.)\sf g4 g8 \mark \default
  c,2\f g'
  c4-! c-! r2
  % Bars 81 to 85
  c,2 e
  a4-! d,-! r2
  c2 g'
  c4-! c-! r2
  c,2 g'
  % Bars 86 to 90
  c4-! f,-! r2
  bes4-! bes,-! r2
  c4-! r r2
  r r4 f16(\f\> a c f\! \mark \default
  f,8) r f16( a c f f,8) r f16( a c f)
  % Bars 91 to 95
  f,4 e8 d e c f16( a c f
  f,8) r f16( a c f f,8) r f16( a c f)
  d,4 c8 b! c f, f'4(
  f,)-! c'2\sf e16( f g a
  bes a g fis) g( a bes c d c bes a) bes4(
  % Bars 96 to 100
  c,) c2 f,4~
  f f'2 f4~
  f f~ f8-. r r4
  r fis2 fis4~
  fis8-. r r4 r c'->
  % Bars 101 to 105
  a-> fis-> dis-> c->
  b2:16\sf c4 r
  e,2:16\sf f!4 r
  e'4-! d-! c-! d-!
  e-! d-! c-! e-!
  % Bars 106 to 110
  f2\sf e8( c b a)
  bes'2\sf a8( f e d)
  d'( b!) e( c) f( d) e-. e,-.
  r4 f8( d) e-. e,-. r4
  f''8( d) r4 fis8( dis) r4
  % Bars 111 to 115
  e-! r e,,-! r \mark \default
  a4-\tweak X-offset #0.2 \fp\>-. r8 b-. c4-.\! r
  r2 c,4^\pizz r8 d
  e4 r r2
  e4 r r2
  % Bars 116 to 120
  d'4-.\fp\>^\arco r8 e-. f4-.\! r
  r2 f,4^\pizz r8 g
  a4 r r2
  a4 r r2
  b'4\p-\offset X-offset 0.5 ^\pizz r b, r
  % Bars 121 to 125
  b' r b, r
  e_\crescpocoapoco r e, r
  e' r e, r
  e'2^\arco -\tweak DynamicText.self-alignment-X #LEFT \pcrescD\< a,
  a d,\!
  % Bars 126 to 130
  c8-.\f r r4 r r8 a'\mf-\tweak X-offset #-6 ^\pizz
  d,4 r dis r
  e\f r r r8 c'\mf
  b4 r a r
  e'\p r8 e, e'4 r8 e,
  % Bars 131 to 135
  e'4 r r e,
  a8\mf c e gis, a c f gis,
  a\< c fis a\! gis'\> d b gis\!
  a4 a,\p r a
  r a' b,\f r
  % Bars 136 to 140
  e8\p g! b dis, e4 r
  e8\< g cis e\! a,,4\f r
  d\p r r2
  R1
  d4_\dimmarkup r r2
  % Bars 141 to 145
  R1*2
  \mark \default
  g,4 r r2
  R1*2

  % Bars 146 to 150
  R1^\gp
  c4 r r2
  R1
  d4_\dimmarkup r r2
  g4 r g r
  % Bars 151 to 155
  R1*2

  g,4\p r g r
  g r r2
  g4 r g r
  % Bars 156 to 160
  g r r c,-.^\arco(
  r cis-. r a'-.)
  r d,(-. r f-.\<
  r fis-. r d)-.\!
  r f!2.\sf\>
  % Bars 161 to 165
  e1( -\tweak DynamicText.self-alignment-X #LEFT \pdimD
  d2 g)
  c,( c')
  << f,1\pp {s2. s4\>} >>
  f1(
  % Bars 166 to 170
  fis2)\! r2
  g4\p^\pizz r g r
  g r r2
  g4 r g r
  g_\dimmarkup r r2
  % Bars 171 to 175
  c,4 r r2 \mark \default
  r4 b'-.\mf-\tweak X-offset #-4.5 ^\arco r e-.
  r d-. r f!-.
  r e-. r a-.
  r g-. r g,4\p~
  % Bars 176 to 180
  g1~
  g
  g_\dimmarkup~
  g
  g4^\pizz r r2
  % Bars 181 to 185
  R1
  c4 r r2
  R1
  fis,4\p r r2
  gis4_\dimmarkup r r2
  % Bars 186 to 190
  bes4 r a r
  aes r g r
  fis r r2
  r r4 g\p
  gis a e f
  % Bars 191 to 195
  fis g!8 gis a e\< f! fis
  g! gis a e f! fis\! r4 \mark \default
  g4\f r r2
  R1*3

  % Bars 196 to 200

  g2-\tweak X-offset #-6 ^\arco\f b
  e4-! a,-! r2
  g2 d'
  g4-! g-! r2
  % Bars 201 to 205
  g,2 d'
  g4-! c,-! r2
  f4-! f,-! r2
  g4-! r r2
  r r4 c16(_\fbenmarc e g c
  % Bars 206 to 210
  c,8-.) r c16( e g c c,8-.) r c16( e g c)
  c4 b8 a b g c,16( e g c
  c,8) r c16( e g c c,8) r c16( e g c)
  a4 g8 fis g c, c'4(
  c,-!) g2\sf b16( c d e
  % Bars 211 to 215
  f e d cis) d( e f g a g f e) f( a d e
  f d a g) f( a d e f d a f) c4~
  c c2 c4~
  c c~ c8-. r r4
  r cis2 cis4~
  % Bars 216 to 220
  cis8-. r r4 r g''->
  e-> cis-> ais-> g-> \mark \default
  fis,2\mf g4 r
  b2 c!4 r
  d,2\p e2~
  % Bars 221 to 225
  e1
  fis2 g~
  g1
  e4\f-\tweak X-offset #1 ^\pizz r fis r
  g r cis, r
  % Bars 226 to 230
  R1
  e'4 r fis, r
  R1
  <<
    {
      b1^\div^\arco~
      b~
      % Bars 231 to 235
      b(
      ais)
      b~
      b~
      b~
      % Bars 236 to 240
      b
      cis
      gis'4(-\tweak X-offset #-4 ^\pp cis, fis b,
      eis ais, dis gis,
      cis)
    } \\ {
      g2(\fp fis
      e d)(
      % Bars 231 to 235
      cis1)(
      fis)
      g2( fis
      e d)
      cis1~
      % Bars 236 to 240
      cis_\dimmarkup~
      cis~
      cis~
      cis~
      cis4
    }
  >> r4 r2
  % Bars 241 to 245
  R1 \mark \default
  d1\p~
  d2. r4
  r2 r4 r8 cis'\pp-\tweak X-offset #-5 ^\pizz
  d ees r bes c! d r4
  % Bars 246 to 250
  g,2(^\arco d'
  g2.) r4
  r2 r4 r8 fis,^\pizz
  g aes r ees f! g r4
  cis,2-\tweak X-offset #-2.2 \mf^\arco( d
  % Bars 251 to 255
  ees4-!) d-! r2
  gis( a
  bes4-!) a-! r2
  aes4-! g-! r2
  ges4_\crescmarkup ges'2 f4
  % Bars 256 to 260
  ees, ees'2 des4
  ces\ff ces'2 ces,4
  ees,1\sf
  ees2-\offset X-offset #-1.3 \sf~ ees8 \clef tenor ees''-\tweak X-offset #-2.7 \ff-.[ des-. c-.]
  bes4 \clef bass ges2 bes4
  % Bars 261 to 265
  ges ees2 ges4
  bes,4-!-\tweak X-offset #-2.5 \sf r r2
  bes4-!\sf r r8 bes'-. aes-. g-.
  f4-.\sf r g-.\sf r
  \markEO #'(0 . 1.5) aes-\tweak X-offset #-1 _\benmarc-. f-. des'-. bes-.
  % Bars 266 to 270
  \tuplet 3/2 2 {ees,-. f-. g-. aes-. bes-. c~}
  c des,-. bes'-. g-.
  \tuplet 3/2 2 {c,-. d-. e!-. f-. g-. aes-.}
  \tuplet 3/2 2 {bes-. c-. des-. ees,-. f-. g-.} \mark #11
  aes,1\fpp(
  % Bars 271 to 275
  gis)(
  e!)~
  e(
  c)~
  c(
  % Bars 276 to 280
  aes')(
  gis)
  e\pp~
  e_\dimmarkup~
  e~
  % Bars 281 to 285
  e
  e'-\tweak X-offset #3 _\crescmolto
  e
  c2. bes4-!-\tweak X-offset #-2 \f
  a-! r8 bes'-! a4-! r8 bes-!
  % Bars 286 to 290
  a4-!-\tweak X-offset #1 _\crescmarkup r a-! r
  d,-! r d-! r
  g,-! r r2
  e4-! r r2 \mark \default
  a4.-\tweak X-offset #0.5 \ff b8 c4 r
  % Bars 291 to 295
  d4. e8 f4 r
  g2 a4. f8
  b4. g8 c4. a8
  d2 dis
  \tupletUp \tupletOffset #6 \tuplet 3/2 2 {e2-> d!4-. c( b) a-.}
  % Bars 296 to 300
  d2 dis
  \once \tupletOffset #6 \tuplet 3/2 2 {e2-> d!4-. c( g) c,-.}
  \tuplet 3/2 2 {f2 d4 g2 e4} \tupletNeutral
  a2 f,
  e\p e
  % Bars 301 to 305
  e e
  fis gis
  a( dis,)\<
  \hairpinShorten #'(0 . 2) e1\>
  a8\mf^\pizz c e gis, a c f gis,
  % Bars 306 to 310
  a c fis\< a\! gis'\> d b gis\!
  a4 r a,8 c f c
  aes4 r c'8\f\> a! fis d\!
  g4\p r g r
  ges\< r c, r
  % Bars 311 to 315
  f\! r b,!\f r
  r2 b4\p r \bar "||" \key a \major \mark \default
  e r r2
  R1*2

  % Bars 316 to 320
  R1^\gp
  a,4\p r r2
  R1
  b4 r r2
  e,4 r r2
  % Bars 321 to 325
  R1*2

  e4\p r e r
  e r r2
  e4 r e r
  % Bars 326 to 330
  e r r a(-.-\tweak X-offset #-2 ^\arco
  r ais-. r fis-.)
  r b(-. r d-.)
  r dis(-. r b-.)
  r4 \hairpinShorten #'(0 . 4) d,!2.\sf\>(
  % Bars 331 to 335
  cis2)\pp( cis'
  b e,)
  a1(
  d,)\dimD\>~
  d2 dis~
  % Bars 336 to 340
  dis( e4)\! r
  e\p^\pizz r e r
  e r r2
  e4 r e r
  e4 r r2
  % Bars 341 to 345
  r4 a\pp r2 \mark \default
  r4 gis-.\mf-\tweak X-offset #-4 ^\arco r cis-.
  r b-. r d-.
  r cis-. r fis-.
  r e-. r e,\p~
  % Bars 346 to 350
  e1~
  e
  e_\dimmarkup~
  e
  e4\p-\tweak X-offset #2 ^\pizz r r2
  % Bars 351 to 355
  R1
  a4 r r2
  R1
  dis,4\p r r2
  eis4_\dimmarkup r r2
  % Bars 356 to 360
  g4 r fis r
  f r e r
  dis r r2
  r r4 e-\tweak X-offset #-0.7 _\pmarc
  eis fis cis d
  % Bars 361 to 365
  dis e!8 eis fis cis\< d! dis
  e! eis fis cis d! dis\! r4
  e4\f r r2
  R1*3

  % Bars 366 to 370
  \mark \default
  e2\f-\tweak X-offset #-6 ^\arco gis
  cis4-! fis,-! r2
  e2 b'
  e4-! e-! r2
  % Bars 371 to 375
  e,2 b'
  e4-! a,-! r2
  d4-! d,^! r2
  e'4-! r r2
  r2 r4 a,16\f\>( cis e a\!
  % Bars 376 to 380
  a,8) r a16( cis e a a,8) r a16( cis e a)
  a4 gis8 fis gis e a,16( cis e a
  a,8) r a16( cis e a a,8) r a16( cis e a)
  fis4 e8 dis e a, a'4(
  a,-!) <e' d'>2-\tweak X-offset #-1.5 \sf gis,16( a b cis
  % Bars 381 to 385
  d cis b ais) b( cis d e fis e d cis) d( fis b cis
  d b fis e) d( fis b cis d b fis d) a4~
  a a'2 a4~
  a a~ a8-. r r4
  r gis2 gis4~
  % Bars 386 to 390
  gis8-. r r4 r a->
  e-> c-> a-> c,-\tweak X-offset #1 -> \bar "||" \key a \minor \mark \default
  b'2\ff c4 r8 b'-.
  c4-. r8 b,-. c4-. r
  e,2 f4 r8 e'-.
  % Bars 391 to 395
  f4-. r8 e-. f4-. r8 d-.
  e'(-\offset X-offset -1 _\sempref d b) e,(\noBeam d[ b)] c( b
  e,)\noBeam c''( b e,) e'( d4) c8(
  b4) a8( g4) f8( e4)
  d( c b e)
  % Bars 396 to 400
  a,4-.\fp r8 b-. c4-. r
  r2 c,4^\pizz r8 d
  e4 r r2
  e4 r r2
  e'2^\arco e
  % Bars 401 to 405
  e e
  f4\p r f, r
  f' r f, r
  bes'_\crescpocoapoco r bes, r
  bes' r bes, r
  % Bars 406 to 410
  b'!2 b,!
  c' c,
  cis'_\crescmarkup d
  a d,
  c!4\mf c( e) e(
  % Bars 411 to 415
  f) f( g,) g
  a1\fp
  a2._\dimmarkup bes4
  f4(\p\> bes2.)
  f4(\pp a2) r4
  % Bars 416 to 420
  d,2\f g
  c4-! c,-! r2
  d'4-! d,-! r2
  e'4-.\f r r a,\p^\pizz
  c\< e a\! e,\f
  % Bars 421 to 425
  f' e, f' e
  d' dis e e,,
  f' e, f' e
  d' dis e a,
  f' fis e a,
  % Bars 426 to 430
  d, r b r
  c r e r
  a4-.^\arco r8 e-. a4-. r8 e-.
  a4-. r f-. d-.
  a-. r a-. r
  % Bar 431
  a1\fermata \bar "|."
}
