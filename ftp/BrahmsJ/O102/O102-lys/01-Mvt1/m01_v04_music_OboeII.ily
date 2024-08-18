%  work         : Double Concerto Op102
%  typesetter   : Sébastien MANEN
%  date         : Thursday 20 April 2023, 19:50
%###############################################################################
%#                          M U S I C   S E C T I O N                          #
%###############################################################################
musicOboeIIMvtI = \relative c'' {
  \clef treble
  \key a \minor
  %	\transposition a
  % Bars 1 to 5
  e4._\fmarc^\tutti d8 b4 r
  c4. b8 e,4 r
  c'-. r gis-. r
  a-. a-. a-. a-.
  \textLengthOn <>_\markup {(in modo d'un recit.)} \ni R1\fermata^\markup {Solo-Vlc.} \no R1*17
  % Bars 6 to 10

  % Bars 11 to 15

  % Bars 16 to 20

  % Bars 21 to 25


  \clef "bass" \mmrPos #8 \ni R1
  \mmrPos #4 R
  \mmrPos #4 R
  % Bars 26 to 30
  << \mmrPos #6 R1 {s2 s4^\tutti \clef treble s}>>
  \mmrPos #4 R1
  \mmrPos #4 R
  \mmrPos #6 R
  \mmrPos #4 R \no
  % Bars 31 to 35
  \textLengthOn \ni R1\fermata \no <>_\markup {\center-column { \lower #1 \line {Solo-Viol. u.} \line {Solo-Vlc.}}} R1*20 \textLengthOff
  % Bars 36 to 40

  % Bars 41 to 45

  % Bars 46 to 50

  % Bars 51 to 55

  \ni \mmrPos #-6 R1
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  % Bars 56 to 60
  \mmrPos #-4 R \mark \default \no
  c4.\ff^\tutti d8 c4 r
  a4. gis8 a4 r
  d4-. b-. c4.-> c8
  d4. d8 c4. c8
  % Bars 61 to 65
  b2-> a->
  e'2.-> c4
  b2-> a->
  g2.-> e'4
  \tuplet 3/2 2 {c2 d4 b2 c4}
  % Bars 66 to 70
  a2 a
  a->\ff a->
  g-> g->
  a a
  g dis
  % Bars 71 to 75
  e4-.\p r r2
  R1*3


  r4 des'2->\f c4-.
  % Bars 76 to 80
  aes-! r d,!-! r
  e-! r r2
  R1 \mark \default
  g8\f g4 g8( f) f4 f8(
  f4)-. e-. r2
  % Bars 81 to 85
  bes'8 bes4 bes8( bes) bes4 bes8(
  a4)-. a-. r2
  e'8 e4 e8( d) d4 d8(
  des4-.) c-. r2
  e8 e4 e8( d) d4 d8(
  % Bars 86 to 90
  c4)-! c-! r2
  a4-! a-! r g-!
  r f-! r2
  r r4 c'(\f \mark \default
  b!8) r c4( bes8) r a4(
  % Bars 91 to 95
  b!2 c4) c(
  b!8) r c4( bes8) r a4(
  g8) g4 g8( a) a4 a8(
  c4-.) bes2\sf bes4~
  bes bes2 bes4(~
  % Bars 96 to 100
  bes8 a) bes4.( d8) ees4\f(~
  ees16 f! ees d) ees4(~ ees16 d c b!) c4~
  c a~ a8-. r r4
  r a2 a4~
  a8-. r r4 r2
  % Bars 101 to 105
  R1
  a2(\sf a4-.) r
  d2(\sf d4-.) r
  r2 r4 f(
  e b c b)
  % Bars 106 to 110
  r2 c8(\sf\> e gis a)\!
  r2 f,8(\sf\> a cis d)\!
  r2 r4 r16 e,( gis b
  e8-.) r a,-. r r16 e( gis b e8-.) r
  a,-. r r4 r a16( c dis fis)
  % Bars 111 to 115
  \afterGrace d!1\trill( {c16[ d])} \mark \default
  c4-. r^\solo r2
  R1*19
  % Bars 116 to 120

  % Bars 121 to 125

  % Bars 126 to 130

  % Bars 131 to 135

  \ni \mmrPos #-2 R1
  \mmrPos #-2 R
  \mmrPos #-2 R
  \mmrPos #-2 R
  % Bars 136 to 140
  \mmrPos #-2 R
  \mmrPos #-2 R \no
  a2\pp( c
  ees c)
  << c1~ {s2 s_\dimmarkup} >>
  % Bars 141 to 145
  c1(
  a2) r \mark \default
  R1*3


  % Bars 146 to 150
  R1_\gp
  R1*19
  % Bars 151 to 155

  % Bars 156 to 160

  % Bars 161 to 165

  % Bars 166 to 170
  \ni \mmrPos #-4 R1
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  % Bars 171 to 175
  \mmrPos #-4 R \no \markWhiteout \mark \default
  r2 r4 c(\f
  cis-.) d2( a4)
  r2 r4 f'(
  fis-.) g(~ g16 f e d) r4
  % Bars 176 to 180
  R1
  r2 r4 f4(~_\pespr
  f8 bes,!)\! a4.( g8) f4~
  f\dimD f2 f4 -\tweak X-offset #-1 \pp\<(~
  \hairpinShorten #'(0 . 3) f1\>~
  % Bars 181 to 185
  f2\! d)
  R1*11
  % Bars 186 to 190

  % Bars 191 to 195

  \mark \default
  \ni \mmrPos #-4 R1
  \mmrPos #-8 R \no
  d'8\f-. d4 d8( c) c4 c8(\<
  % Bars 196 to 200
  c2\>)( b4)\! r
  f'8^\tutti f4 f8( f) f4 f8(
  e4)-. e-. r2
  d8 d4 d8( c) c4 c8(
  c4-.) b-. r2
  % Bars 201 to 205
  d8 d4 d8( c) c4 c8(
  bes4)-. bes-. r2
  bes4-. bes-. r a-.
  r c-. r2
  e,4.( c'8) c( e) e4(
  % Bars 206 to 210
  d8) r e4( b8) r c4(
  a b8 c g4) e'(
  d8) r e4( b8) r c4(
  fis g8 a g4) c,(
  e-.) d2-> d4~
  % Bars 211 to 215
  d d2 d4(~
  d8 cis) d4.( a'8) bes4(\sf~
  bes16 c! bes a) bes4(~ bes16 a  g fis) g4~
  g e4~ e8-. r r4
  r e2 e4~
  % Bars 216 to 220
  e8-. r r4 r bes->
  bes-> bes-> e-> e-> \mark \default
  R1*13
  % Bars 221 to 225

  % Bars 226 to 230

  % Bars 231 to 235
  \ni \mmrPos #-4 R1
  \mmrPos #-4 R \no
  r2 r8 d(\p cis b)
  r2 r8 g( a b)
  r2 r8 g'( fis e)
  % Bars 236 to 240
  R1*6
  % Bars 241 to 245
  \mark \default
  R1*8

  % Bars 246 to 250




  \ni \mmrPos #-6 R1
  % Bars 251 to 255
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  r8 cis-.\f d-. e-. f!-. r r4
  r8 b,-. c!-. d-. ees-. r r4
  R1*3
  % Bars 256 to 260


  f4.->_\ffmarc ees8  c4 r
  des4.-> c8 f,4 r^\tutti
  R1*2
  % Bars 261 to 265

  c'4._\ffmarc^\solo bes8 g4 r
  aes4. g8 c,4 r^\tutti
  aes'-. r bes-. r
  aes-. f2 bes4~
  % Bars 266 to 270
  bes ees,2 aes4~
  aes des,2 g4~
  g c,2 f4-.
  des-. r ees-. r \mark #11
  R1*14-\tweak X-offset #2.5 ^\solo
  % Bars 271 to 275

  % Bars 276 to 280

  % Bars 281 to 285



  \ni \mmrPos #4 R1
  \mmrPos #4 R \no
  % Bars 286 to 290
  cis'4\ff-! r c-! r
  a-! r c-! r
  b-! r r2
  d4-! r r2 \mark \default
  c4.\ff^\tutti d8 c4 r
  % Bars 291 to 295
  a4. gis8 a4 r
  d4-. b-. c4.-> c8
  d4. d8 c4. c8
  b2 a
  e'2. c4
  % Bars 296 to 300
  b2 a
  g2. c4
  a2 g
  c,4-. r r2
  R1*13-\tweak X-offset #-1 ^\solo
  % Bars 301 to 305

  % Bars 306 to 310

  % Bars 311 to 315

  \mark \default \bar "||" \key a \major
  \ni \mmrPos #-4 R1
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  % Bars 316 to 320
  R1_\gp
  R1*19
  % Bars 321 to 325

  % Bars 326 to 330

  % Bars 331 to 335

  % Bars 336 to 340
  \ni \mmrPos #-4 R1
  \mmrPos #-4 R
  \mmrPos #-6 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  % Bars 341 to 345
  \mmrPos #-4 R \no \mark \default
  \voiceTwo r2 r4 \oneVoice a'\f(
  ais-.) b2( fis4)
  r2 r4 d'(
  dis)-. e(~ e16 d cis b) r4
  % Bars 346 to 350
  R1
  r2 r4 d4\p(~
  d8 cis) d4.( ais8) b4~
  b r4 r2
  R1*13
  % Bars 351 to 355



  % Bars 356 to 360

  % Bars 361 to 365


  \ni \mmrPos #-6 R1
  \mmrPos #-6 R \no
  b8-.\f b4 b8( a) a4 a8\<~(
  % Bars 366 to 370
  a2\> gis4)\! r \mark \default
  d'8^\tutti d4 d8( d) d4 d8(
  cis4-.) cis-. r2
  b8 b4 b8( a) a4 a8(
  a4-.) gis-. r2
  % Bars 371 to 375
  gis'8 gis4 gis8( fis) fis4 fis8(
  b,4)-. e-. r2
  cis4-. e-. r d-.
  r cis-. r2
  r r4 cis(
  % Bars 376 to 380
  b8) r cis4( gis8) r a4(
  b2.) cis4(
  b8) r cis4( gis8) r a4(
  dis e8 fis e4) a,(
  cis-.) b2-> b4~
  % Bars 381 to 385
  b b2 b4(~
  b8 ais) b4.( fis'8) g4\sf~(
  g16 a g fis) g4(~ g16 fis e dis) e4(
  cis) cis~ cis8-. r r4
  r d2 d4~
  % Bars 386 to 390
  d8-. r r4 r2
  R1 \mark \default \bar "||" \key a \minor
  dis2\ff\trill e8( c b a)
  g4 r8 a-. g4-. r4
  gis'2\trill a8( f e d)
  % Bars 391 to 395
  c4 r8 d-. c4-. r
  R1
  e,8\f e4 e e e8~
  e e4 e e e8~
  e4 e-. r2
  % Bars 396 to 400
  R1*10^\solo
  % Bars 401 to 405

  % Bars 406 to 410
  \ni \mmrPos #-4 R1
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  r2 gis\f
  a4-.\f r r2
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
  r2 r4 a-.\f
  % Bars 426 to 430
  d2 dis
  e gis,
  a4-. r a-. r
  a-. r f-. a-.
  c-. r c-. r
  % Bar 431
  \ni R1\fermata \bar "|."
}
