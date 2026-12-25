%  work         : Double Concerto Op102
%  typesetter   : Sébastien MANEN
%  date         : Thursday 20 April 2023, 19:50
%###############################################################################
%#                          M U S I C   S E C T I O N                          #
%###############################################################################
musicOboeIMvtI = \relative c'' {
  \clef treble
  \key a \minor
  %	\transposition a
  % Bars 1 to 5
  \partCombineApart e4. d8 b4 \partCombineAutomatic r
  \partCombineApart c4. b8 e,4 \partCombineAutomatic r
  dis'-. r d-. r
  c-. e-. d-. f-.
  R1\fermata
  % Bars 6 to 10
  R1*22
  % Bars 11 to 15

  % Bars 16 to 20

  % Bars 21 to 25

  % Bars 26 to 30


  r2 r4 cis(_\pdolce
  b) cis( gis) a(_\<
  a'2_\> e4\!) r
  % Bars 31 to 35
  R1\fermata
  R1*25
  % Bars 36 to 40

  % Bars 41 to 45

  % Bars 46 to 50

  % Bars 51 to 55

  % Bars 56 to 60
  \mark \default
  a4.-\tweak X-offset #-2 \ff g8 e4 r
  f4. e8 c4 r
  f4-. f-. f4.-> a8
  g4. f8 e4. e8
  % Bars 61 to 65
  f2-> fis->
  \partCombineApart e2.-> \partCombineAutomatic e4
  f2-> fis->
  g2.-> g4
  \tupletUp \tuplet 3/2 2 {a2 f4 g2 e4} \tupletNeutral
  % Bars 66 to 70
  f2 e
  \dynEO #'(0.8 . 2) dis->\ff dis->
  e-> e->
  e fis
  b, a
  % Bars 71 to 75
  g4-.\p r r2
  R1
  r4 r8 \aIIXoffset #-4 bes_\p_\<( des4. c8)
  r4 r8 f( des4. c8)\!
  r4 f2->\f aes4-.
  % Bars 76 to 80
  d,!-! r aes-! r
  c-! r r2
  R1 \mark \default
  e8\f e4 e8( d) d4 d8(
  des4)-. c-. r2
  % Bars 81 to 85
  e8 e4 e8( d) d4 d8(
  cis4)-. \once \partCombineApart a-. r2
  g'8 g4 g8( f) f4 f8(
  f4-.) e-. r2
  g8 g4 g8( f) f4 f8(
  % Bars 86 to 90
  ees4)-! ees-! r2
  c4-! c-! r bes-!
  r a-! r2
  r r4 a'(\f \mark \default
  g8) r a4( e8) r \partCombineApart \oneVoice f4(
  % Bars 91 to 95
  g2 \voiceOne c,4) \partCombineAutomatic a'(
  g8) r a4( e8) r c4(
  f8) f4 f8( f) f4 f8(
  a4-.) g2\sf g4~
  g g2 g4(~
  % Bars 96 to 100
  g8 fis) g4.( fis8) \partCombineChords g4(~
  g16 \partCombineUnisono f! ees d) \partCombineAutomatic ees4(~ ees16 d c b!) c4~
  c c~ c8-. r r4
  r c2 c4~
  c8-. r r4 r2
  % Bars 101 to 105
  R1
  dis2^(-\tweak X-offset #-1 \sf e4-.) r
  gis2^(-\tweak X-offset #-1 \sf a4-.) r
  r2 r4 \oneVoice \shape #'((0 . 0)(1 . 0)(2.2 . 0)(3.5 . 0)) Slur a(
  g! f \voiceOne e2)
  % Bars 106 to 110
  r2 gis8(\sf\> a b c)\!
  r2 cis,8(\sf\> d e f)\!
  R1
  \beamOffset #'(-0.5 . -0.5) e16( gis b cis \stemOffset #-1 d8-.) r r4 \shape #'( () ((0 . 0)(0 . -1)(0 . -2)(-0.8 . -2.7)) ) Slur e,16( gis b cis
  d8-.) r r4 r a,16( c! dis fis)
  % Bars 111 to 115
  \afterGrace gis1\trill( {fis16[ gis])} \mark \default
  a4-. r r2
  R1*25
  % Bars 116 to 120

  % Bars 121 to 125

  % Bars 126 to 130

  % Bars 131 to 135

  % Bars 136 to 140


  c,2\pp( ees
  g fis)
  \partCombineApart R1
  % Bars 141 to 145
  R
  R \mark \default
  \partCombineAutomatic \aIIXoffset #-4 g4.^\espressivo-\tweak X-offset #0 \pdolceD( f8 d2)
  r4 r8 g(_\< f4. d8\!
  g4._\> f8 d2)\!
  % Bars 146 to 150
  R1^\gp
  R1*25
  % Bars 151 to 155

  % Bars 156 to 160

  % Bars 161 to 165

  % Bars 166 to 170

  % Bars 171 to 175
  \mark \default
  r2 r4 \aIIXoffset #-3.5 c(\f
  cis-.) d2( a4)
  r2 r4 f'(
  fis-.) g(~ g16 f e d) r4
  % Bars 176 to 180
  R1
  r2 r4 a'4(\p\<~
  a8\> e)\! f4.( cis8) d4~
  d\dimD d2 c4\pp\<(~
  << c1~ {s4\> s\! s s }>>
  % Bars 181 to 185
  c2\! b)
  \partCombineApart bes1(~
  bes
  a2) r \partCombineAutomatic
  R1*8
  % Bars 186 to 190

  % Bars 191 to 195

  \mark \default
  R1*2

  b'8-\tweak X-offset #-1 \f-. b4 b8( a) a4 a8(\<
  % Bars 196 to 200
  aes2\>)( g4)\! r
  b8 b4 b8( a!) a4 a8(
  gis4)-. \once \partCombineApart e-. r2
  b'8 b4 b8( a) a4 a8(
  aes4-.) g-. r2
  % Bars 201 to 205
  b8 b4 b8( a) a4 a8(
  d,4)-. g-. r2
  e4-. g-. r f-.
  r e-. r2
  g,4.( e'8) e( g) g4(
  % Bars 206 to 210
  fis8) r g4( f8) r e4(
  d2.) g4(
  fis8) r g4( f8) r e4(
  c'2 g4) e(
  g-.) f2-> f4~
  % Bars 211 to 215
  f f2 f4(~
  f8 e) f4.( cis'8) \partCombineApart \once \oneVoice d4(~
  d16 c! bes a) \partCombineAutomatic bes4(~ bes16 a  g fis) g4~
  g g4~ g8-. r r4
  r g2 g4~
  % Bars 216 to 220
  g8-. r r4 r \once \partCombineApart bes,->
  cis-> e-> g-> bes-> \mark \default
  R1*15
  % Bars 221 to 225

  % Bars 226 to 230

  % Bars 231 to 235

  \partCombineAutomatic
  r2 r8 fis(\p e d)
  r2 r8 b( cis d)
  r2 r8 b'( a g)
  % Bars 236 to 240
  r2 r8 gis(_\dimmarkup fis eis)
  r ais( gis fis) r b( ais gis)
  R1*4
  % Bars 241 to 245
  \mark \default
  R1
  r2 r4 r8 eis-._\pmarc
  fis-. gis-. a-. r r2
  R1*2
  % Bars 246 to 250

  r2 r4 r8 ais-.
  b-. cis-. d-. r r2
  R1
  r2 r4 r8 fis,-._\f
  % Bars 251 to 255
  g-. a-. bes-. r r2
  R1
  r8 cis,-.\f d-. e-. f!-. r r4
  r8 b,-. c!-. d-. ees-. r r4
  R1*3
  % Bars 256 to 260


  \markEO #'(-2.5 . 1) f4.->_\ffmarc ees8  c4 r
  des4.-> c8 f,4 r
  R1*2
  % Bars 261 to 265

  \markEO #'(-3.5 . 2) c''4._\ffmarc bes8 g4 r
  aes4. g8 c,4 r
  c-. r c-. r
  c-. f2 des4~
  % Bars 266 to 270
  des ees2 c4~
  c des2 bes4~
  bes c2 aes4-.
  f-. r \once \partCombineApart ees-. r \mark #11
  R1*16
  % Bars 271 to 275

  % Bars 276 to 280

  % Bars 281 to 285

  % Bars 286 to 290
  a'4-\tweak X-offset #-2 \ff-! r e-! r
  f-! r fis-! r
  g-! r r2
  gis4-! r r2 \mark \default
  a4.-\tweak X-offset #0.5 \ff g!8 e4 r
  % Bars 291 to 295
  f4. e8 \once \partCombineApart a,4 r
  f'4-. f-. f4.-> a8
  g4. f8 e4. e8
  f2 fis
  \once \partCombineApart e2. e4
  % Bars 296 to 300
  f2 fis
  g2. e4
  f2 b,
  a4-. r r2
  R1*13
  % Bars 301 to 305

  % Bars 306 to 310

  % Bars 311 to 315

  \mark \default \bar "||" \key a \major
  e'4._\espressivo_\pdolce( d8 b2)
  r4 r8 e( d4. b8_\<
  e4._\> d8 b2)\!
  % Bars 316 to 320
  R1^\gp
  R1*25
  % Bars 321 to 325

  % Bars 326 to 330

  % Bars 331 to 335

  % Bars 336 to 340

  % Bars 341 to 345
  \mark \default
  r2 r4 a'\f(
  ais-.) b2( fis4)
  r2 r4 d(
  dis)-. e(~ e16 d cis b) r4
  % Bars 346 to 350
  R1
  r2 r4 \partCombineApart \once \oneVoice fis'4(~ % \shape #'((0 . -3)(0 . -1.5)(0 . 0)(0 . 0)) Slur
  fis8 cis) d4.( ais8) b4~
  b-\tweak X-offset #1.8 ^\dimmarkup  b2 a!4-\tweak X-offset #-2 \pp~
  a1~(
  % Bars 351 to 355
  a2 gis) \partCombineAutomatic
  R1*13

  % Bars 356 to 360

  % Bars 361 to 365




  gis'8-.\f gis4 gis8( fis) fis4 fis8(\<
  % Bars 366 to 370
  f2\> e4)\! r \mark \default
  gis8 gis4 gis8( fis!) fis4 fis8(
  eis4-.) \once \partCombineApart cis-. r2
  gis'8 gis4 gis8( fis) fis4 fis8(
  f4-.) e-. r2
  % Bars 371 to 375
  b'8 b4 b8( a) a4 a8(
  g4)-. g-. r2
  g4-. g-. r fis-.
  r a-. r2
  r r4 e(
  % Bars 376 to 380
  dis8) r e4( d8) r \shape #'(() ((0 . -0.7)(0 . -0.7)(0 . -0.7)(0 . -0.7))) Slur cis4(
  fis \beamOffset #'(-0.5 . -0.5) gis8 a e4) e(
  dis8) r e4( d8) r \shape #'((0 . -0.8)(0 . -0.5)(0 . -0.5)(0 . -0.8)) Slur cis4(
  a'2 e4) cis(
  e-.) d2-> d4~
  % Bars 381 to 385
  d d2 d4(~
  d8 cis) d4.( ais'8) \partCombineApart \once \oneVoice b4~(
  b16 a! g fis) \partCombineAutomatic g4(~ g16 fis e dis) \once \oneVoice  e4~
  e e~ e8-. r r4
  r f2 f4~
  % Bars 386 to 390
  f8-. r r4 r2
  R1 \mark \default \bar "||" \key a \minor
  \aIIXoffset #-5 dis2-\tweak extra-offset #'(-2 . 0.5) \ff\trill \beamOffset #'(0.5 . 0.5) e8( c b a)
  g4 r8 dis'-. e4-. r4
  \aIIXoffset #-4.5 gis2\trill a8( f e d)
  % Bars 391 to 395
  c4 r8 gis'-. a4-. r
  R1
  e8\f e4 e e e8~
  e e4 e e e8~
  e4 e-. r2
  % Bars 396 to 400
  R1*13
  % Bars 401 to 405

  % Bars 406 to 410



  r2 f\f
  e4-.\f r r2
  % Bars 411 to 415
  R1*14
  % Bars 416 to 420

  % Bars 421 to 425




  r2 r4 \partCombineApart a,-.
  % Bars 426 to 430
  \partCombineAutomatic a'2 a
  \once \partCombineApart e e
  \once \partCombineApart a,4-. r \once \partCombineApart a-. r
  \once \partCombineApart a-. r d-. f-.
  a-. r a-. r
  % Bar 431
  R1\fermata \bar "|."
}
