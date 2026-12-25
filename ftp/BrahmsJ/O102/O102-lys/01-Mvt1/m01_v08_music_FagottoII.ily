%  work         : Double Concerto Op102
%  typesetter   : Sébastien MANEN
%  date         : Thursday 20 April 2023, 19:50
%###############################################################################
%#                          M U S I C   S E C T I O N                          #
%###############################################################################
musicFagottoIIMvtI = \relative c {
  \clef bass
  \key a \minor
  %	\transposition a
  % Bars 1 to 5
  e4._\fmarc^\tutti d8 b4 r
  c4. b8 e,4 r
  a-. r b-. r
  c-. a-. f'-. d-.
  \textLengthOn <>_\markup {(in modo d'un recit.)} \ni R1\fermata^\markup {Solo-Vlc.} \no R1*17 \textLengthOff
  % Bars 6 to 10

  % Bars 11 to 15

  % Bars 16 to 20

  % Bars 21 to 25


  \ni \mmrPos #8 R1
  \mmrPos #4 R
  \mmrPos #4 R
  % Bars 26 to 30
  <<\mmrPos #8 R1 {s2 s4 \clef treble s^\tutti }>>
  <<\mmrPos #4 R1 {s2 s4 \clef tenor s}>>  \no
  r4 b'(-\offset X-offset -1 \p\<_\dolce d\> cis)\!
  a1~
  a2. r4^\solo
  % Bars 31 to 35
  \textLengthOn \ni R1\fermata \no <>_\markup { \center-column { \lower #1 \line {Solo-Viol. u.} \line {Solo-Vlc.} } } R1*20 \textLengthOff

  % Bars 36 to 40

  % Bars 41 to 45

  % Bars 46 to 50

  % Bars 51 to 55

  \ni \mmrPos #-8 R1
  \mmrPos #-4 R
  \clef tenor \mmrPos #-4 R
  <<\mmrPos #-4 R1 {s2 s4 \clef bass s}>>
  % Bars 56 to 60
  \mmrPos #-8 R1 \clef bass \no \mark \default
  a,4.\ff^\tutti b8 c4 r
  d4. e8 f4 r
  g,2 a4. f8
  b4. g8 c4. a8
  % Bars 61 to 65
  d2-> dis->
  \tuplet 3/2 2 {e2-> d!4-. c4( b) a-.}
  d2-> dis->
  \tuplet 3/2 2 {
    e2-> d!4-. c( g) c-.
    f,2 b4 e,2 a4
  }
  % Bars 66 to 70
  d,2 c'
  b8\ff-. dis-.\< fis-. a-.\! c4.\>( b8)\!
  b,-.\< e-. g-. ais-.\! c4.(\> b8)\!
  cis,-. e-. a!-. cis-. dis,2
  e8-. g-. ais-. b-. b,2
  % Bars 71 to 75
  c8(\p^\solo e g bes)\< des4.(\> c8)\!
  c,8( f aes b!)\< des4.(\> c8)\!
  d,8(\< f aes bes) e,2
  f8( aes c f) g,2\!
  aes,4\f-. bes2-> c4-.
  % Bars 76 to 80
  f,-! r f-! r
  c'-! r r2
  R1 \mark \default
  g'8\f g4 g8( f) f4 f8(
  f4-.) e-. r2
  % Bars 81 to 85
  g8 g4 g8( e) e4 e8(
  a4-.) d,-. r2 \clef tenor
  e'8 e4 e8( d) d4 d8(
  g,4-.) c-. r2
  e8 e4 e8( d) d4 d8(
  % Bars 86 to 90
  c4-!) f,-! r2 \clef bass
  a4-! a-! r bes-!
  r c-! r2
  c,2(-\offset X-offset -1.5 \f c,4) f'( \markWhiteout \mark \default
  b!8) r8 f4( bes8) r a4(
  % Bars 91 to 95
  g2 e4) f(
  b!8) r f4( bes8) r f4(
  d!) c8 b! c f, f'4(
  f,)-. c'2\sf c4~
  c c2 c4~
  % Bars 96 to 100
  c c4.( \clef tenor d'8) ees4(\f~
  ees16 f! ees d) ees4(~ ees16 d c b!) c4~
  c a4~ a8-. r r4
  r \clef bass fis,2 fis4~
  fis8-. r r4 r c'->
  % Bars 101 to 105
  a-> fis-> dis-> c->
  \dynEO #'(0.4 . 0.8) b2\sf c4-. r
  e2\sf f!4-. r
  r2 r4 d'(
  e d c e)
  % Bars 106 to 110
  r2 gis8(\sf\> a b c)\!
  r2 f,8(\sf\> a g! f)\!
  R1
  e16( gis b cis d8-.) r r4 e,16( gis b cis
  d8-.) r8 r4 a,16( c! dis fis a c dis fis)
  % Bars 111 to 115
  \afterGrace b,1(\trill {a16[ b)]} \mark \default
  a4-. r^\solo r2
  R1*5
  % Bars 116 to 120


  \ni \clef treble \mmrPos #-4 R1
  \mmrPos #-4 R \clef bass \no
  dis,2(\p e
  % Bars 121 to 125
  eis fis)
  gis(_\crescpocoapoco a
  ais b)
  dis,( e
  f! d)
  % Bars 126 to 130
  c8-.\f r r4 r2
  R1*5
  % Bars 131 to 135

  r4 \clef tenor a'-.\p r a-.\<
  r a-.\! e-.\sf r
  r a-. r a-.\<
  r a-.\! \clef bass b,-.\sf r
  % Bars 136 to 140
  r e-. r e-.\<
  r e-.\! a,-.\sf r
  d1\pp~
  d
  R1*3
  % Bars 141 to 145

  \mark \default
  g4.(_\pdolce a8 b2)
  r4 r8 g8(\< a4. b8\!
  g4.\> a8 b2\!)
  % Bars 146 to 150
  R1_\gp
  c,4._\dolce( d8 e2)
  r4 r8 c8(\< d4. e8)
  d1\dimD\>
  << g {s4 s s\! s} >>
  % Bars 151 to 155
  R1
  r2 r4 g4~_\pdolce
  g8 r fis4~ fis8 r f4~(\<
  f\> d8)\! r r4 g~
  g8 r fis4~ fis8 r f4(\<~
  % Bars 156 to 160
  f\> e8)\! r r2
  R1*4
  % Bars 161 to 165
  \ni \clef tenor \mmrPos #-4 R1
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  % Bars 166 to 170
  r2 \clef bass r4 g_\pdolce~
  g8 r fis4~ fis8 r f4~(\<
  f\> d8)\! r r4 g~
  g8 r fis4~ fis8\< r f4~\!
  f\>( e2)\! r4
  % Bars 171 to 175
  R1 \mark \default
  r2 r4 \clef tenor c'(\f
  cis-.) d2( a4)
  r2 r4 f'(
  fis-.) g4(~ g16 f e d)  f4\fp(~
  % Bars 176 to 180
  f8 bes,) a4.( g8) f4~
  f \clef bass d2\>( g,4)\!
  R1
  r2 r4 d'4-\offset X-offset 1.5 \pp(~
  d1~
  % Bars 181 to 185
  d2 g,4) r
  R1
  r2 c\pp(
  fis,1
  gis
  % Bars 186 to 190
  bes2 a
  aes g)
  fis1_\dimmarkup~
  fis4 r r2
  R1*3
  % Bars 191 to 195

  \mark \default
  R1*2

  g2\f d'\<
  % Bars 196 to 200
  g2.\> r4\!
  g,2 b
  e4-! a,-! r2
  g2 d'
  g4-! g-! r2
  % Bars 201 to 205
  g, d'
  g4-! c,-! r2
  f4-! f,-! r f-.
  r g-. r2
  g2. c,4(
  % Bars 206 to 210
  c'8) r c,4( c'8) r c,4(
  c') b8 a b g c,4(
  c'8) r c,4( c'8) r c,4(
  a') g8 fis g c, c'4(
  c,-.) g'2-> g4~
  % Bars 211 to 215
  g g2 g4~
  g f'4.( a8) bes4\sf(~
  bes16 c! bes a) bes4(~ bes16 a g fis) g4~
  g c,,~ c8-. r r4
  r4 cis2 cis4~
  % Bars 216 to 220
  cis8-. r r4 r bes''->
  bes-> bes-> cis-> bes-> \mark \default
  R1*7^\solo
  % Bars 221 to 225




  r2 cis,\fp~
  % Bars 226 to 230
  cis1
  r2 fis,\fp~
  fis1
  R1*4

  % Bars 231 to 235


  r2 r8 \clef tenor b'8(\p cis d)
  R1*8 \clef treble

  % Bars 236 to 240

  % Bars 241 to 245
  \mark \default
  \ni \mmrPos #-2 R1
  \mmrPos #-2 R \no
  r4 r8 \clef bass eis,-._\pmarc fis-. gis-. a-. r
  R1*3
  % Bars 246 to 250


  r4 \clef tenor r8 ais_\marc-. b-. cis-. d-. r
  R1*2

  % Bars 251 to 255
  r2 \clef bass r8 cis,-.\f d-. d,-.
  R1
  r2 r8 gis'-.\f a-. a,-.
  r2 r8 fis'-. g!-. g,-.
  R1 \clef tenor
  % Bars 256 to 260
  ges'2(_\pcresc bes)
  ees,( ees')
  f4._\ffmarc-> ees8 c4 r
  des4.-> c8 f,4 r^\tutti \clef bass
  bes, ges2 bes4
  % Bars 261 to 265
  ges ees2 ges4
  bes,1\sf^\solo
  bes2~ bes8 bes'-.^\tutti aes-. g-.
  f4-. r g-. r
  aes-. f-. des'-. bes-.
  % Bars 266 to 270
  \tuplet 3/2 2 {ees,-. f-. g-. aes-. bes-. c~}
  c des,-. bes'-. g-.
  \tuplet 3/2 2 {
    c,-! d-! e!-!  f-! g-! aes-!
    bes-. c-. des-. ees,-. f-. g-.
  } \mark #11
  aes-.^\solo r r2
  % Bars 271 to 275
  R1*8 \clef treble
  % Bars 276 to 280



  \ni \mmrPos #4 R1
  \mmrPos #4 R
  % Bars 281 to 285
  \mmrPos #4 R
  \mmrPos #4 R \no
  \clef bass a'1(_\pcresc
  c,2) r
  R1
  % Bars 286 to 290
  a'4\ff-! r a,-! r
  d-! r d,-! r
  g-! r r2
  e4-! r r2 \mark \default
  a4.\ff^\tutti b8 c4 r
  % Bars 291 to 295
  d4. e8 f4 r
  g,2 a4. f8
  b4. g8 c4. a8
  d2 dis
  \tuplet 3/2 2 {e2 d!4-. c( b) a-.}
  % Bars 296 to 300
  d2 dis
  \tuplet 3/2 2 {
    e2 d!4-. c( g) c,-.
    f2 d4 g2 e4
  }
  a2 f
  R1*5^\solo
  % Bars 301 to 305




  r4 \clef tenor a'4-.\p r a-.\<
  % Bars 306 to 310
  r a-. e-.\sf r
  r a-.\p r a-.
  r \clef bass aes-.\< d,-.\sf r
  r g-.\p r g-.
  r ges-.\< c,\sf-. r
  % Bars 311 to 315
  r f-. b,!2\fp\>~
  b4\! r r2 \bar "||" \key a \major \mark \default
  e4._\pdolce( fis8 gis2)
  r4 r8 e( fis4.\< gis8\!
  e4.\> fis8\! gis2)
  % Bars 316 to 320
  R1_\gp
  a,4.(_\pp b8 cis2)
  r4 r8 a(\< b4. cis8)\!
  b1\dimD(
  e1\>)~
  % Bars 321 to 325
  e4\! r r2
  R1*14 \clef tenor
  % Bars 326 to 330

  % Bars 331 to 335

  % Bars 336 to 340
  \ni \mmrPos #-4 R1
  \mmrPos #-4 R
  << \mmrPos #-7 R {s2. \clef treble s4 } >>
  \mmrPos #-4 R1
  \mmrPos #-4 R
  % Bars 341 to 345
  \mmrPos #-4 R \no \mark \default
  \voiceTwo r2 r4 \oneVoice \clef bass a\f(
  ais-.) b2( fis4)
  r2 r4 \clef tenor d'(
  dis)-. e4(~ e16 d cis b) d4(~\fp
  % Bars 346 to 350
  d8 g,) fis4.( e8) d4~
  d \clef bass b2(\> e4)\!
  R1*5
  % Bars 351 to 355


  r2 \shape #'((0 . 1.5)(0 . -0.5)(0 . -0.5)(0 . 0)) Slur a,-\offset X-offset -0.5 \pp(
  dis,1
  eis
  % Bars 356 to 360
  g2 fis
  f e
  dis1)~_\dimmarkup
  dis4 r r2
  R1*5
  % Bars 361 to 365




  e2\f b'
  % Bars 366 to 370
  e2. r4 \mark \default
  e,2-\tweak X-offset #1.8 ^\tutti gis
  cis4-! fis,-! r2
  e2 b'
  e4-! e-! r2
  % Bars 371 to 375
  e, b'
  e4-! a,-! r2
  d4-! d,-! r d'-.
  r e-. r2
  r r4 a,(
  % Bars 376 to 380
  a'8) r a,4( a'8) r a,4(
  a') gis8 fis gis e a,4(
  a'8) r a,4( a'8) r a,4(
  fis') e8 dis e a, a'4(
  a,-.) e2-> e4~
  % Bars 381 to 385
  e e2 e4~
  e \clef tenor b''4.( ais8) b4(~\sf
  b16 a! g fis) g4(~ g16 fis e dis) e4~
  e \clef bass a,~ a8-. r r4
  r gis2 gis4~
  % Bars 386 to 390
  gis8-. r r4 r a'->
  e-> c-> a-> c,-> \bar "||" \key a \minor \mark \default
  b2\ff c4 r8 b'-.
  c4-. r8 b-. c4-. r
  e,2 f4 r8 e-.
  % Bars 391 to 395
  f4-. r8 e-. f4-. r8 d-.
  e''([\f d b)] c([ b e,]) e e~
  e e4 e e e8~
  e e4 e e e8~
  e4 e2 e4-.
  % Bars 396 to 400
  R1*8^\solo




  % Bars 401 to 405



  d2\pp( ees
  e! f)~
  % Bars 406 to 410
  f_\crescmarkup fis~
  fis g~
  g f!~
  f d
  c4-.\f r r2
  % Bars 411 to 415
  R1*3


  R1
  r2 r4 r
  % Bars 416 to 420
  R1*4 \clef treble



  \ni \mmrPos #-4 R1
  % Bars 421 to 425
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  r2 r4 \clef bass a'-.\f
  % Bars 426 to 430
  d,,2 b
  c e
  a4-. r  a-. r
  a-. r f'-. d-.
  a-. r a-. r
  % Bar 431
  a1\fermata \bar "|."
}
