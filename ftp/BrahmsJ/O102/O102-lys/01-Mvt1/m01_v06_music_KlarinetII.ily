%  work         : Double Concerto Op102
%  typesetter   : Sébastien MANEN
%  date         : Thursday 20 April 2023, 19:50
%###############################################################################
%#                          M U S I C   S E C T I O N                          #
%###############################################################################
musicKlarinetIIMvtI = \relative c''' {
  \clef treble
  \key c \minor
  \transposition a
  % Bars 1 to 5
  g4._\fmarc^\tutti f8 d4 r
  ees4. d8 g,4 r
  fis-. r f-. r
  ees-. g-. c-. c-.
  \textLengthOn <>_\markup {(in modo d'un recit.)} \ni R1\fermata^\markup {Solo-Vlc.} \no R1*17 \textLengthOff
  % Bars 6 to 10

  % Bars 11 to 15

  % Bars 16 to 20

  % Bars 21 to 25


  \ni \clef "bass" \mmrPos #-6 R1
  \mmrPos #-4 R
  \mmrPos #4 R
  % Bars 26 to 30
  << \mmrPos #-8 R1 {s2 s4-\offset X-offset -2 ^\tutti \clef treble s }>>
  \mmrPos #-4 R1
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  % Bars 31 to 35
  \textLengthOn \ni R1\fermata \no <>^\markup { \center-column { \lower #1 \line {Solo-Viol.u.} \line {Solo-Vlc.}}} \mmrnDown R1*20 \textLengthOff

  % Bars 36 to 40

  % Bars 41 to 45

  % Bars 46 to 50

  % Bars 51 to 55

  \ni \mmrPos #-4 R1
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  % Bars 56 to 60
  \mmrPos #-4 R \mark \default \no
  ees4.\ff^\tutti bes8 g'4 r
  aes,4. b8 c4 r
  aes4-. aes-. aes4.-> aes8
  f4. f8 g4. g8
  % Bars 61 to 65
  aes2-> a->
  g2.-> g4
  aes2-> a->
  bes2.-> g4
  \tuplet 3/2 2 {c2 g4 bes2 g4}
  % Bars 66 to 70
  aes2 g
  fis\ff-> fis->
  g-> g->
  g a
  bes4 r r2
  % Bars 71 to 75
  R1*4



  r4 aes2->\f ces4-.
  % Bars 76 to 80
  f,!-! r f-! r
  g-! r r2
  R1 \mark \default
  des'8\f des4 des8~ des des4 des8~
  des4-. des-. r2
  % Bars 81 to 85
  des8 des4 des8~ des des4 des8(
  c4-.) c-. r2
  des8 des4 des8~ des des4 des8(
  fes4-.) ees-. r2
  des8 des4 des8~ des des4 des8(
  % Bars 86 to 90
  ees4)-! ees-! r2
  ges,4-! ges-! r f-!
  r aes-! r2
  r r4 ees'(\f \markWhiteout \mark \default
  d!8) r ees4( des8) r c4(
  % Bars 91 to 95
  d!2 des4) ees(
  d!8) r ees4( des8) r c4(
  d! ees8 f ees4) aes,(
  c-.) bes2\sf bes4~
  bes bes2 bes4(^~
  % Bars 96 to 100
  bes8 a) bes4.( f'8) ges4(\f~
  ges16 aes! ges f) ges4(~ ges16 f ees d!) ees4~
  ees c4~ c8-. r r4
  r c2 c4~
  c8-. r r4 r2
  % Bars 101 to 105
  R1
  fis,2(\sf g4-.) r
  b2(\sf c4-.) r
  r2 r4 d(
  ees d ees d)
  % Bars 106 to 110
  r2 b8(\sf\> c d ees)\!
  r2 aes,8(\sf\> c e f)\!
  R1
  g,16( b d e f8)-. r r4 g,16( b d e
  f8-.) r r4 c,16( ees! fis a c ees! fis a)
  % Bars 111 to 115
  \afterGrace d,1\trill_( {c16[ d])} \mark \default
  ees4-. r^\solo r2
  R1*5
  % Bars 116 to 120


  \ni \mmrPos #-4 R1
  \mmrPos #-4 R \no
  fis,2(\p g
  % Bars 121 to 125
  gis a)
  b(_\crescpocoapoco c
  cis d)
  fis,( g
  aes! c)
  % Bars 126 to 130
  c8-.\f r r4 r2
  R1*5
  % Bars 131 to 135

  r4 ees-.\p r ees-.\<
  r ees-. d\sf-. r
  r ees-. r ees-.\<
  r ees-. c-.\sf r
  % Bars 136 to 140
  r bes-. r bes-.\<
  r bes-. e-.\sf r
  R1*2

  c2(\pp ees_\dimmarkup
  % Bars 141 to 145
  ges1
  ees \markWhiteout \mark \default
  f4) r r2
  R1*2

  % Bars 146 to 150
  R1_\gp
  bes,1\espressivo_\dolce~
  bes\<
  a2(_\dimD\> c)~
  c( bes)\!
  % Bars 151 to 155
  R1*10
  % Bars 156 to 160

  % Bars 161 to 165
  \ni \mmrPos #-4 R1
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  % Bars 166 to 170
  \voiceOne r2 \oneVoice r4 bes_\pdolce~
  bes8 r a4~ a8 r aes4\<(~
  aes\> f8)\! r r4 bes~
  bes8 r a4~ a8\< r aes4~\!
  aes\dimD\>( g2.)~
  % Bars 171 to 175
  g4\! r r2 \mark \default
  R1*3


  r2 r4 aes'4(\fp~
  % Bars 176 to 180
  aes8 des,) c4.( bes8) aes4~
  aes aes2(\> f4)\!
  R1*3


  % Bars 181 to 185
  r2 f'(\pp\<~
  << f1~ {s2\> s\!} >>
  f2 bes,)
  ees1(\pp
  d
  % Bars 186 to 190
  bes2 a
  aes! g)
  ges1_\dimmarkup~
  ges4 r r2
  R1*3
  % Bars 191 to 195

  \mark \default
  R1*2

  f'8-.\f f4 f f f8~\<
  % Bars 196 to 200
  f2.\> r4\!
  f8^\tutti f4 f f f8~
  f4-. f-. r2
  f8 f4 f8( ees) ees4 ees8~
  ees4-. d-. r2
  % Bars 201 to 205
  f8 f4 f8( ees) ees4 ees8(
  des4-.) des-. r2
  bes4-. bes-. r c-.
  r bes-. r2
  g,4.( ees'8) ees( ees') ees4(
  % Bars 206 to 210
  c8) r ees4( ces8) r bes4(
  a2 aes4) ees'(
  c8) r ees4( ces8) r bes4(
  ees2~ ees4) g,(
  bes-.) aes2-> aes4~
  % Bars 211 to 215
  aes aes2 aes4~(
  aes8 g) aes4.( e'8) f4\sf(~
  f16 ees des c) des4(~ des16 c bes a) bes4~
  bes bes~ bes8-. r r4
  r bes2 bes4~
  % Bars 216 to 220
  bes8-. r r4 r e,->
  des'-> des-> e-> e-> \mark \default
  R1*13
  % Bars 221 to 225

  % Bars 226 to 230

  % Bars 231 to 235
  \ni \mmrPos #-4 R1
  \mmrPos #-4 R
  \mmrPos #-6 R
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  % Bars 236 to 240
  r2 r8 gis,(_\dimmarkup a b)
  r a( b cis) r b( cis d)
  R1*4
  % Bars 241 to 245
  \mark \default
  \ni \mmrPos #-4 R1
  \mmrPos #-4 R \no
  r4 r8 gis,_\pmarc-. a-. b-. c-. r
  R1
  % Bars 246 to 250
  f1_\dolce~
  f2. r4
  r r8 cis_\marc-. d-. e-. f-. r
  R1*4

  % Bars 251 to 255


  r4 r8 b,-.\f c-. d-. e-. r
  r4 r8 a,-. bes!-. c-. d-. r
  cis,2(_\pcresc e)
  % Bars 256 to 260
  R1
  fis2( fis')
  bis,4-! r r cis-!
  bis-! r r2^\tutti
  cis2( e,)
  % Bars 261 to 265
  a( cis,)
  ees'!4._\ffmarc des8^\solo bes!4 r
  ces4. bes8 ees,4^\tutti r
  ces'-. r g-. r
  aes2 aes
  % Bars 266 to 270
  bes ges
  aes fes
  g! ees
  fes4-. r bes,-. r \mark #11
  ces-.^\solo r r2
  % Bars 271 to 275
  R1*8
  % Bars 276 to 280



  \ni \mmrPos #-4 R1
  \mmrPos #-4 R \no
  % Bars 281 to 285
  r2 r4 c'\p~
  c1_\crescmarkup~
  c(
  g2) r
  R1
  % Bars 286 to 290
  c4-!\ff r c-! r
  c-! r c-! r
  d-! r r2
  d4-! r r2 \mark \default
  ees4.\ff^\tutti bes8 g'4 r
  % Bars 291 to 295
  aes,4. b8 c4 r
  aes-. aes-. aes4.-> aes8
  f4. f8 g4. g8
  aes2 a
  g2. g4
  % Bars 296 to 300
  aes2 a
  bes2. g4
  aes2 d,
  ees c
  R1*5^\solo
  % Bars 301 to 305




  r4 ees'-.\p r ees-.\<
  % Bars 306 to 310
  r ees-. d-.\sf r
  r ees-.\p r ees-.
  r \hairpinShorten #'(-0.5 . -0.5) ees\<-. c-.\sf r
  r des-.\p r des-.
  r \hairpinShorten #'(-0.5 . -0.5) des-.\< bes-.\sf r
  % Bars 311 to 315
  r ees-. \stemOffset #-1 c2~-\offset X-offset 0.5 \fp\>
  \stemOffset #-1 c4\! r r2 \bar "||" \key c \major \mark \default
  R1*3


  % Bars 316 to 320
  R1_\gp
  bes1\pp~
  bes(
  a)~_\dimmarkup
  a2\> g2~
  % Bars 321 to 325
  g4\! r r2
  R1*20
  % Bars 326 to 330

  % Bars 331 to 335

  % Bars 336 to 340

  % Bars 341 to 345
  \mark \default
  \ni \mmrPos #-4 R1
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  r2 r4 f'4(\fp~
  % Bars 346 to 350
  f8 bes,) a4.( g8) f4~
  f a2\>( g4)\!
  R1*3


  % Bars 351 to 355
  r2 d'\pp(~
  d1~
  d2 g,)
  c1\pp(
  f,
  % Bars 356 to 360
  e2 d~
  d c~
  c1_\dimmarkup~
  c4) r r2
  R1*5
  % Bars 361 to 365




  d'8-.\f d4 d d d8\<~
  % Bars 366 to 370
  d2.\> r4\! \mark \default
  d8^\tutti d4 d d d8~
  d4-. d-. r2
  d8 d4 d8( c) c4 c8(
  c4-.) b-. r2
  % Bars 371 to 375
  d8 d4 d8( c) c4 c8(
  bes4-.) bes-. r2
  cis4-. cis-. r a-.
  r c!-. r2
  r r4 c(
  % Bars 376 to 380
  a8) r c4( aes8) r g4(
  fis2 f4) c'(
  a8) r c4( aes8) r g4(
  c2.) e,4(
  g-.) f2-> f4~
  % Bars 381 to 385
  f a2 a4~(
  a8 cis) d4.( cis8) d4\sf(~
  d16 c! bes a) bes4(~ bes16 a g fis) g4(
  g) g~ g8-. r r4
  r d'2 d4~
  % Bars 386 to 390
  d8-. r r4 r2
  R1 \mark \default \bar "||" \key c \minor
  c2\ff\trill bes8( ees d c)
  bes4 r8 c-. bes4-. r
  d2\trill c8( aes g f)
  % Bars 391 to 395
  ees4 r8 b'-. c4-. r8 c-.
  g8\f g4 g g g8~
  g g4 g g g8~
  g g4 g g g8~
  g4 g2 g4-.
  % Bars 396 to 400
  R1*6^\solo
  % Bars 401 to 405

  c,2(-\offset X-offset -0.5 \pp cis
  d ees)
  f( fis
  g aes)~
  % Bars 406 to 410
  aes_\crescmarkup a~
  a bes~
  bes aes!~
  aes b
  c4-.\f r r2
  % Bars 411 to 415
  R1*3


  R1
  r2 r4 r
  % Bars 416 to 420
  R1*4



  \ni \mmrPos #-4 R1
  % Bars 421 to 425
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  r2 r4 c-.\f
  % Bars 426 to 430
  c2 c
  c b
  c4-. r c-. r
  c-. r aes-. c-.
  ees-. r ees,-. r
  % Bar 431
  c1\fermata \bar "|."
}
