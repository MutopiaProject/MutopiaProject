%  work         : Double Concerto Op102
%  typesetter   : Sébastien MANEN
%  date         : Thursday 20 April 2023, 19:50
%###############################################################################
%#                          M U S I C   S E C T I O N                          #
%###############################################################################
musicHornIIMvtI = \relative c' {
  \clef treble
  \key a \minor
  \transposition e
  % Bars 1 to 5
  \mark \markup {\abs-fontsize #16 "in E"} c4._\fmarc^\tutti c8 c4 r
  c4. c8 c4 r
  b'-. r bes-. r
  c,-. c-. bes'-. bes-.
  \textLengthOn <>_\markup {(in modo d'un recit.)} \ni R1\fermata^\markup {Solo-Vlc.} \no R1*17 \textLengthOff
  % Bars 6 to 10

  % Bars 11 to 15

  % Bars 16 to 20

  % Bars 21 to 25


  \ni \clef bass \mmrPos #4 R1
  \mmrPos #4 R
  \mmrPos #4 R \clef treble \no
  % Bars 26 to 30
  c,,1~-\tweak X-offset #-2 \p^\tutti
  c~
  c~
  c~
  c2. r4
  % Bars 31 to 35
  \textLengthOn \ni R1\fermata \no <>_\markup {Solo-Viol. u. Solo-Vlc.} R1*20 \textLengthOff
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
  c'4.\f^\tutti ees8 c4 r
  bes'4. bes8 des4 r
  R1
  r2 c4. c8
  % Bars 61 to 65
  g2-> d'->
  c,2.-> c4
  g'2-> d'->
  ees,2.-> ees4
  r2 r4 c'
  % Bars 66 to 70
  des2 c
  g,->\ff b'->
  g,-> c'->
  c, b
  c g
  % Bars 71 to 75
  c4-.\p r r2
  R1*3


  r4 a'2->\f e4-.
  % Bars 76 to 80
  e-! r e-! r
  ees-! r r2
  R1 \mark \default
  ees'4\f ees2 ees4~
  ees r r2
  % Bars 81 to 85
  ees4 ees2 ees4~
  ees r r2
  R1*6
  % Bars 86 to 90



  \ni \mmrPos #-4 R1 \markWhiteout \mark \default
  \mmrPos #-4 R
  % Bars 91 to 95
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  \voiceTwo r2 r4 \oneVoice des\f(
  f-.) c2-> c4-.
  R1
  % Bars 96 to 100
  r2 r4 b~
  b b2 b4~
  b b~ b8-. r r4
  r b2 b4~
  b8-. r r4 r2
  % Bars 101 to 105
  R1
  b2\sf c4-. r
  e,2\sf f4-. r
  r2 r4 f'(
  ees des) c2
  % Bars 106 to 110
  b2(\sf c4-.) r
  e2(\sf f4-.) r
  r2 bes,4-. g-.
  r bes-. g-. r
  bes-. r b-. r
  % Bars 111 to 115
  c-. r c,-. r \mark \default
  R1*26^\solo
  % Bars 116 to 120

  % Bars 121 to 125

  % Bars 126 to 130

  % Bars 131 to 135

  % Bars 136 to 140


  \ni \mmrPos #-4 R1
  \mmrPos #-4 R
  \mmrPos #-4 R
  % Bars 141 to 145
  \mmrPos #-4 R
  \mmrPos #-4 R \mark \default
  \mmrPos #-4 R1 \no
  r4 r8 ees8\p~ ees4.\< ees8~
  <<ees1 {s4\> s s s\!}>>
  % Bars 146 to 150
  R1_\gp
  R1*25



  % Bars 151 to 155

  % Bars 156 to 160

  % Bars 161 to 165

  % Bars 166 to 170

  % Bars 171 to 175
  \mark \default
  R1*5
  % Bars 176 to 180

  \ni \mmrPos #-4 R1
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  % Bars 181 to 185
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  R1*4

  % Bars 186 to 190


  \ni \mmrPos #-8 R1 \no
  d'2\rest r4 c,-._\pmamarc
  r c-. r c-.
  % Bars 191 to 195
  r8 c-. r c-. r c-. r c-.
  r c-. r c-. r c-. r4 \mark \default
  R1*2

  ees8-.\f ees4 ees8( bes') bes4 bes8(\<
  % Bars 196 to 200
  des2.)\> r4\!
  ees,8^\tutti ees4 ees8( g) g4 g8(
  c4-.) c-. r2
  ees,8 ees4 ees8( bes') bes4 bes8(
  des4-.) des-. r2
  % Bars 201 to 205
  ees,8 ees4 ees8( bes') bes4 bes8(
  ees4-.) r4 r2
  c4-. r  r bes-.
  r ees,-. r2
  R1
  % Bars 206 to 210
  r2 r4 c'(
  bes2 ees,4) r
  r2 r4 c'(
  bes2 ees,4) r
  r ees2\sf ees4-.
  % Bars 211 to 215
  R1
  r2 r4 c\sf~
  c c-. r c~\ff
  c c~ c8-. r r4
  r c2 c4~
  % Bars 216 to 220
  c8-. r r4 r c'->
  c-> ees,-> ees-> c-> \mark \default
  R1*7-\tweak X-offset #3 ^\solo
  % Bars 221 to 225




  r2 ees\fp~
  % Bars 226 to 230
  ees1
  r2 c2\fp~
  c1
  R1*13
  % Bars 231 to 235

  % Bars 236 to 240

  % Bars 241 to 245
  \mark \default
  R1*4
  % Bars 246 to 250
  \ni \mmrPos #-4 R1
  \mmrPos #-4 R \no
  R1*10
  % Bars 251 to 255

  % Bars 256 to 260


  \ni \mmrPos #4 R1
  \mmrPos #4 R
  \mmrPos #-4 R
  % Bars 261 to 265
  \mmrPos #-4 R \no
  c'4-!\f r^\solo r ees,-!
  c'-! r r2^\tutti
  R1*6
  % Bars 266 to 270



  \mark #11
  R1*8^\solo
  % Bars 271 to 275

  % Bars 276 to 280


  \ni \clef bass \mmrPos #4 R1
  \mmrPos #4 R
  \mmrPos #4 R
  % Bars 281 to 285
  \mmrPos #4 R
  \mmrPos #4 R \clef treble \no
  R1
  \ni \mmrPos #-4 R1
  \mmrPos #-4 R \no
  % Bars 286 to 290
  r2 c4-!\ff r
  bes-! r bes-! r
  g-! r r2
  c,4-! r r2 \mark \default
  c4.\ff^\tutti ees8 c4 r
  % Bars 291 to 295
  bes'4. bes8 des4 r
  R1
  r2 c4. c8
  g2 d'
  c,2. c4
  % Bars 296 to 300
  g'2 d'
  ees,2. r4
  r bes'-. ees,-. r
  R1
  \mmrnDown R1*10^\solo
  % Bars 301 to 305

  % Bars 306 to 310




  \ni \mmrPos #-4 R1
  % Bars 311 to 315
  \mmrPos #-4 R
  \mmrPos #4 R \bar "||" \mark \default \no
  c1\pp
  r4 r8 c8~ c4. c8\<~
  <<c1 {s4\> s s\! s}>>
  % Bars 316 to 320
  R1_\gp
  R1*2

  g1(_\dimmarkup
  c,)~\>
  % Bars 321 to 325
  c4\! r r2
  R1*20
  % Bars 326 to 330

  % Bars 331 to 335

  % Bars 336 to 340

  % Bars 341 to 345
  \mark \default
  \ni \mmrPos #-4 R1
  \mmrPos #-4 R
  \mmrPos #4 R
  \mmrPos #4 R
  % Bars 346 to 350
  \mmrPos #4 R \no
  d''2\rest d4\rest bes(-\offset X-offset 0.5 \p~
  bes8 c) bes4.( a8) g4~
  g_\dimmarkup g2 g4~
  g1~
  % Bars 351 to 355
  g2( c,4) r
  R1*11



  % Bars 356 to 360

  % Bars 361 to 365


  \ni \mmrPos #4 R1
  \mmrPos #6 R  \no
  c8\f-. c4 c8( g') g4 g8(\<
  % Bars 366 to 370
  bes2.)\> r4\! \mark \default
  c,8^\tutti c4 c8( e) e4 e8(
  a4-.) a-. r2
  c,8 c4 c8( g') g4 g8(
  bes4-.) bes-. r2
  % Bars 371 to 375
  c,8 c4 c8( g') g4 g8(
  c4-.) c-. r2
  c4-. c-. r bes-.
  r c,-. r2
  c2( c,4) r
  % Bars 376 to 380
  r2 r4 a''(
  g2 c,4) r
  r2 r4 a'(
  g2 c,4) r
  r c2\sf c4-.
  % Bars 381 to 385
  R1
  r2 r4 c'\sf~
  c c-. r a\f~
  a a~ a8-. r r4
  r g,2 g4~
  % Bars 386 to 390
  g8-. r r4 r2
  R1 \bar "||" \mark \default
  g2\sf c4 r8 g'-.
  c,4-. r8 g'-. c,4-. r
  e'2 f4 r8 e-.
  % Bars 391 to 395
  f4-. r8 e-. f4-. r
  c,8\f c4 c c c8~
  c c4 c c c8~
  c c4 c c c8~
  c4 c2 c4-.
  % Bars 396 to 400
  \mmrnDown R1*18^\solo
  % Bars 401 to 405

  % Bars 406 to 410

  % Bars 411 to 415



  R1
  r2 r4 r
  % Bars 416 to 420
  R1*4



  \ni \mmrPos #-4 R1
  % Bars 421 to 425
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  % Bars 426 to 430
  r4 bes'-.\f r b-.
  r c-. r c,-.
  c-. r r2
  r bes'4-. bes-.
  c-. r c-. r
  % Bar 431
  \ni R1\fermata \bar "|."
}
