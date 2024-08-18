%  work         : Double Concerto Op102
%  typesetter   : Sébastien MANEN
%  date         : Thursday 20 April 2023, 19:50
%###############################################################################
%#                          M U S I C   S E C T I O N                          #
%###############################################################################
musicKontrabassMvtI = \relative c' {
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
  \tuplet 3/2 2 {
    \tupletOffset #5.5 e2-> d!4-. c( g) c,-.
    \tupletOffset #2.5 f2\< b,4 \tupletOffset #2.5 e2 a,4
  } \tupletNeutral
  % Bars 66 to 70
  d2 c\!
  b8-\tweak X-offset #-3.7 \ff\<-. dis-. fis-. a-.\! c4.(\> b8)\!
  b,8\<-. e-. g-. ais!-.\! c4.\>( b8)\!
  cis,8-. e-. a!-. cis-. dis,2
  e8-. g-. ais-. b-. b,2
  % Bars 71 to 75
  c2->\p c->
  c-> c->
  d!-\alterBroken shorten-pair #'(()(0 . -8)) \< e
  f g\!
  aes4-.\f bes2-> c4-.
  % Bars 76 to 80
  f,-. r f,-. r
  c'4 r r2
  R1 \mark \default
  c2\f g'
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
  r r4 f,\f\>( \mark \default
  f'8)\! r f,4(\> f'8)\! r f,4(
  % Bars 91 to 95
  f'4) e8 d e c f,4(\>
  f'8)\! r f,4(\> f'8)\! r f,4(
  d'4) c8 b! c f, f'4(
  f,)-! c'2\sf c4~
  c c2 c4~
  % Bars 96 to 100
  c c2 f,4~
  f f'2 f4~
  f f~ f8-. r r4
  r fis2 fis4~
  fis8-. r r4 r c'->
  % Bars 101 to 105
  a-> fis-> dis-> c->
  b2\sf c4 r
  e,2\sf f!4 r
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
  R1*3


  % Bars 116 to 120
  d4-.\fp\> r8 e-. f4-.\! r
  R1*3


  b4\p^\pizz r b, r
  % Bars 121 to 125
  b' r b, r
  e_\crescpocoapoco r e, r
  e' r e, r
  e'2^\arco -\tweak DynamicText.self-alignment-X #LEFT \pcrescD\< a,
  a d\!
  % Bars 126 to 130
  c8-.\f r r4 r2
  R1
  e4\f^\pizz r r r8 c\mf
  b4 r a r
  e'\p r e4 r
  % Bars 131 to 135
  e r r e,
  a\p a r a
  r a e\f r
  r a\p r a
  r a' b,\f r
  % Bars 136 to 140
  r e\p r e
  r e a,\f r
  d\p r r2
  R1*4

  % Bars 141 to 145

  \mark \default
  R1*3


  % Bars 146 to 150
  R1^\gp
  R1*9



  % Bars 151 to 155





  % Bars 156 to 160
  r2 r4 c-.^\arco\p(
  r cis-. r a-.)
  r d(-. r f-.\<
  r fis-. r d)-.\!
  r f!2.\sf\>
  % Bars 161 to 165
  e1( -\tweak DynamicText.self-alignment-X #LEFT \pdimD
  d2 g,)
  c1
  <<f,1\pp {s2. s4\>} >>
  f1(
  % Bars 166 to 170
  fis2)\! r2
  R1*5



  % Bars 171 to 175
  \mark \default
  r4 b-.\mf-\tweak X-offset #-4.5 ^\arco r e-.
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
  R1*4

  % Bars 191 to 195

  \mark \default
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
  r r4 c4(_\fbenmarc
  % Bars 206 to 210
  c'8) r c,4( c'8) r c,4(
  c'4) b8 a b g c,4(
  c'8) r c,4( c'8) r c,4(
  a'4) g8 fis g c, c'4(
  c,-!) g2\sf g4~
  % Bars 211 to 215
  g g2 g4~
  g g2 c4~
  c c2 c4~
  c c~ c8-. r r4
  r cis2 cis4~
  % Bars 216 to 220
  cis8-. r r4 r g''->
  e-> cis-> ais-> g-> \mark \default
  fis,2\mf g4 r
  b2 c!4 r
  R1*22
  % Bars 221 to 225

  % Bars 226 to 230

  % Bars 231 to 235

  % Bars 236 to 240

  % Bars 241 to 245
  \mark \default
  R1*2

  r2 r4 r8 cis\pp-\tweak X-offset #-5 ^\pizz
  d ees r bes c! d r d
  % Bars 246 to 250
  g,8 r r4 r2
  R1
  r2 r4 r8 fis'
  g aes r ees f! g r g
  cis,4\mf r d r
  % Bars 251 to 255
  ees4 d r2
  gis,4  r a r
  bes4 a r2
  aes4 g r2
  ges'4_\crescmarkup r r f
  % Bars 256 to 260
  ees r r  des
  ces\ff r r ces
  ees4\sf r r2
  ees4\sf r r8 \clef tenor ees'\ff-.^\arco des-. c-.
  bes4 \clef bass ges2 bes4
  % Bars 261 to 265
  ges ees2 ges4
  bes,4-!-\tweak X-offset #-2.5 \sf r r2
  bes4-!\sf r r8 bes'-. aes-. g-.
  f4-.\sf r g-.\sf r
  aes_\benmarc-. f-. des'-. bes-.
  % Bars 266 to 270
  \tuplet 3/2 2 {ees,-. f-. g-. aes-. bes-. c~}
  c des,-. bes'-. g-.
  \tuplet 3/2 2 {
    c,-. d-. e!-. f-. g-. aes-.
    bes-. c-. des-. ees,-. f-. g-.
  } \mark #11
  aes,1\fpp(
  % Bars 271 to 275
  gis)(
  e!)~
  e(
  c')~
  c(
  % Bars 276 to 280
  aes)(
  gis)
  e\pp~
  e_\dimmarkup~
  e~
  % Bars 281 to 285
  e
  e'-\tweak X-offset #3 _\crescmolto
  e
  c2. bes4-!-\tweak X-offset #-2 \f
  a-! r8 bes'-! a4-! r4
  % Bars 286 to 290
  r2 a4-!_\crescmarkup r
  d,-! r d-! r
  g,-! r r2
  e4-! r r2 \mark \default
  a4.\ff b8 c4 r
  % Bars 291 to 295
  d4. e8 f4 r
  g2 a4. f8
  b4. g8 c4. a8
  d2 dis
  \tupletUp \tupletOffset #6 \tuplet 3/2 2 {e2-> d!4-. c( b) a-.}
  % Bars 296 to 300
  d2 dis
  \once \tupletOffset #6 \tuplet 3/2 2 {
    e2-> d!4-. c( g) c,-.
    f2 d4 g2 e4
  } \tupletNeutral
  a2 f,
  e\p e'
  % Bars 301 to 305
  e e
  fis gis
  a( dis,)\<
  \hairpinShorten #'(0 . 2) e\> e,
  a4\p a^\pizz r a
  % Bars 306 to 310
  r a e\f r
  a\p r a' r
  aes r d,\f r
  g4\p r g r
  ges\< r c, r
  % Bars 311 to 315
  f\! r b,! r
  r2 b4\p r \bar "||" \key a \major \mark \default
  e r r2
  R1*2

  % Bars 316 to 320
  R1^\gp
  R1*25



  % Bars 321 to 325

  % Bars 326 to 330

  % Bars 331 to 335

  % Bars 336 to 340

  % Bars 341 to 345
  \mark \default
  r4 gis,-.\mf-\tweak X-offset #-4 ^\arco r cis-.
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
  dis4\p r r2
  eis4_\dimmarkup r r2
  % Bars 356 to 360
  g4 r fis r
  f r e r
  dis r r2
  R1*4

  % Bars 361 to 365


  e4\f r r2
  R1*3

  % Bars 366 to 370
  \mark \default
  e,2\f-\tweak X-offset #-6 ^\arco gis
  cis4-! fis,-! r2
  e2 b'
  e4-! e-! r2
  % Bars 371 to 375
  e,2 b'
  e4-! a,-! r2
  d4-! d'-! r2
  e,4-! r r2
  r2 r4 a,4(\f\>
  % Bars 376 to 380
  a'8)\! r a,4( a'8) r a,4(
  a'4) gis8 fis gis e a,4(
  a'8) r a,4( a'8) r a,4(
  fis'4) e8 dis e a, a'4(
  a,-!) e2-\tweak X-offset #-1.5 \sf e'4~
  % Bars 381 to 385
  e e2 e4~
  e e2 a,4~
  a a'2 a4~
  a a~ a8-. r r4
  r gis2 gis4~
  % Bars 386 to 390
  gis8-. r r4 r a->
  e-> c-> a-> c-> \bar "||" \key a \minor \mark \default
  b2\ff c4 r8 b'-.
  c4-. r8 b,-. c4-. r
  e,2 f4 r8 e'-.
  % Bars 391 to 395
  f4-. r8 e-. f4-. r8 d-.
  e,8-\offset X-offset -1 _\sempref e4 e e e8~
  e e4 e e e8~
  e e4 e e e8~
  e4 e2 e'4
  % Bars 396 to 400
  a,4-.\fp r8 b-. c4-. r
  R1*5



  % Bars 401 to 405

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
  d2\f g
  c,4-! c-! r2
  d4-! d-! r2
  e4-.\f r r2
  R1
  % Bars 421 to 425
  r2 r4 e\f^\pizz
  d' dis e r
  r2 r4 e,
  d' dis e r
  f fis e r
  % Bars 426 to 430
  d, r b r
  c r e r
  a4-.^\arco r8 e-. a4-. r8 e-.
  a4-. r f-. d-.
  a-. r a-. r
  % Bar 431
  a1\fermata \bar "|."
}
