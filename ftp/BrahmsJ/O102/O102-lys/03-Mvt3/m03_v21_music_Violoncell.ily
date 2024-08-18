%  work         : Double Concerto Op102
%  typesetter   : Sébastien MANEN
%  date         : Thursday 20 April 2023, 19:50
%###############################################################################
%#                          M U S I C   S E C T I O N                          #
%###############################################################################
musicVioloncellMvtIII = \relative c {
  \clef bass
  \key a \minor
  %	\transposition a
  % Bars 1 to 5
  a8-.\p^\solo c-. f-. a-.
  fis-. gis-. a-. c,-.
  c,4 r8 c'-.
  c,4 r8 c'-.
  e,4 r8 e'-.
  % Bars 6 to 10
  e,4 r8 e'-.
  g,4-.( a-.)
  g-.( b-.)
  e-.( f-.)
  e f8[ r16 d]
  % Bars 11 to 15
  a4 r
  a r
  c, r8 c'-.
  c,4 r8 c'-.
  e,4 r8 e'-.
  % Bars 16 to 20
  e,4 r8 e'-.
  g,4-.( a-.)
  g-.( b-.)
  e^\pizz f
  fis g8 g,
  % Bars 21 to 25
  c4 g'
  d g
  e\< a8 a,\!
  bes g\> c c,\!
  f c' f r
  % Bars 26 to 30
  R2
  f,8 c' f r
  r4 f,8(_\ppsempre^\arco e16 f)
  e4 d8( e16 d)
  e4 f8( e16 f)
  % Bars 31 to 35
  e4 d8( e16 d)
  e4 c8( d16 c)
  d2(
  g)(
  c,8) r r4
  % Bars 36 to 40
  R2
  d8\<^\pizz g d g\!
  d\f r r4 \mark \default
  \tuplet 6/4 4 {e16-.\ff^\arco^\tutti e'-. e,-. e'-. e,-. e'-. e,-. e'-. e,-. e'-. e,-. e'-. }
  a,-. b-. c8-. a16-. c-. f8-.
  % Bars 41 to 45
  a,16-. d-. gis8-. a,16-. e'-. c'-. b-.
  a8-. e-. f-. e-.
  a-. e-. f-. e-.
  c'-. g-. a-. g-.
  c-. g-. aes-. g-.
  % Bars 46 to 50
  e'-.->[ c-.] c-.-> a!-.
  a-.->[ f-.] f-.-> d-.
  c-. a-. e'-. e,-.
  a-. r r4^\solo
  R2
  % Bars 51 to 55
  R2*2^\tutti

  r8 c'\p^\pizz d d,
  g r r4^\solo
  R2*6
  % Bars 56 to 60

  % Bars 61 to 65
  \ni \mmrPos #-8 R2
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  \voiceTwo r4 r8. \oneVoice g16(-\offset X-offset -0.5 ^\arco\f^\tutti
  g,) g'( g,) g'( g,) g'( g,) g'(
  % Bars 66 to 70
  g,) g'( g,) g'( g,8) g_\pdim~
  g g4 g8\>~
  g <f g>4^\div <d g>8\!
  r4 g(\f^\solo
  c,2)~
  % Bars 71 to 75
  c~
  c~
  c4 f'8-.( e-.)
  d4( a)~
  a d,~
  % Bars 76 to 80
  d f
  g2~
  g4\< \tuplet 3/2 4 {
    b8^\pizz d g
    e g c a, e' cis'\!
    a, f' d' f, b dis
    % Bars 81 to 85
    g, c e f, a a,
    f' a a, cis a' a,
    f' a a,
  } d,4^\arco~
  d f \bar "||"
  \time 3/4 fis2 d4
  % Bars 86 to 90
  g2 g4 \bar "||"
  \time 4/4 a a d,( d'8)\noBeam d'(\f
  f\< e f e) e4.( d8)\! \bar "||"
  \timeMvtIII a,8-.\f r r4
  d8-. r r4
  % Bars 91 to 95
  <g, d' c'>8-. r r4
  r4 g8-.\p r
  c,2~
  c
  c~
  % Bars 96 to 100
  c
  c~\pp
  c~
  c~
  c4. e8( \mark \default
  % Bars 101 to 105
  a) r r4
  R2*3


  r16^\tutti c_\plegg-. e-. c-. e,8-. r
  % Bars 106 to 110
  r16 c'-. e-. c-. e,8-. r
  g'-. r a-. r
  g-. r b-. r^\solo
  e-._\dimmarkup r f-. r
  e-. r f-.[ r16 d-.]
  % Bars 111 to 115
  a8-. r r4
  R2*4
  % Bars 116 to 120
  \ni R2^\tutti
  R \no
  r4 r8. a16-.\mf^\solo \bar "||" \key d \minor
  a8-.[ r16 f-.] d8-.[ r16 bes-.]
  g4.. g16
  % Bars 121 to 125
  bes4.. bes16
  f8. g16 a4
  r8. e''16-. c8-.[ r16 a-.]
  f4.. b,16
  e4.. a,16
  % Bars 126 to 130
  d4 g,
  g\f^\pizz r
  g r
  g g
  r8 g'\f^\arco-. a-. a,-.
  % Bars 131 to 135
  d-.\p r r4
  d4^\pizz\f r
  d d
  r8 d^\arco-.\f f-. e-.
  a-.\p r r4
  % Bars 136 to 140
  R2
  e,8.\ff^\tutti e16 g8. g16
  bes4.. bes16
  f8. g16 a4
  r-\tweak X-offset #-2 ^\solo f\p^\pizz
  % Bars 141 to 145
  a r
  r8. e''16-.\ff-\offset X-offset #-5 ^\arco^\tutti c8-.[ r16 a-.]
  f4 g
  e f8. c16
  e4 a,
  % Bars 146 to 150
  r-\tweak X-offset #-2 ^\solo d,^\pizz\p
  a' r \mark \default
  r f'^\arco\pp~
  f c~
  c f~
  % Bars 151 to 155
  f c~
  c f~
  f bes,~
  bes b~
  b c(
  % Bars 156 to 160
  d) e(\<
  f\>) c~\!
  c cis(\<
  d)\> a\!~
  a d,~
  % Bars 161 to 165
  d g_\dimmarkup~
  g bes~
  bes c~
  c f,8 r
  R2*9
  % Bars 166 to 170

  % Bars 171 to 175


  \clef treble
  \ni \mmrPos #-4 R2
  \mmrPos #-6 R
  % Bars 176 to 180
  \mmrPos #-4 R
  \mmrPos #-6 R
  \mmrPos #-9 R
  \mmrPos #-4 R \no \mark \default
  r4 \clef bass d'\pp~
  % Bars 181 to 185
  d a~
  a d~
  d a~
  a d~\<
  d\! g,\>~
  % Bars 186 to 190
  g\! gis~
  gis a~
  a a~\pp
  a d~
  d b~
  % Bars 191 to 195
  b fis~
  fis dis~
  dis e~_\dimmarkup
  e g~
  g a(~
  % Bars 196 to 200
  a d,8) r16 a''\ff^\tutti
  a8( f!16) f( d) d( cis) cis(
  f) f( d) d( bes!) bes( a) a
  g4.. g16
  bes4.. bes16
  % Bars 201 to 205
  f8. g16 a4
  r8. a'16-. f8-.[ r16 d-.]
  bes4 c
  a bes8. f16
  a4 d,
  % Bars 206 to 210
  d''2\sf
  d\sf
  d4\sf d\sf
  d8-. r^\solo r4
  a2\sf^\tutti
  % Bars 211 to 215
  a\sf
  a4\sf a\sf
  a8-. r r4-\offset X-offset -1 ^\solo
  e8^\pizz^\tutti r r4
  R2*3
  % Bars 216 to 220

  \bar "||" \key a \minor \mark \default
  a,8-.^\arco\p^\solo c-. f-. a-.
  fis-. gis-. a-. r
  c,,4 r8 c'-.
  % Bars 221 to 225
  c,4 r8 c'-.
  e,4 r8 e'-.
  e,4 r8 e'-.
  g,4-.( a-.)
  g-.( b-.)
  % Bars 226 to 230
  e(-. f-.)
  e f8[ r16 d]
  a4 r
  a r
  c, r8 c'-.
  % Bars 231 to 235
  c,4 r8 c'-.
  e,4 r8 e'-.
  e,4 r8 e'-.
  g,4-.( a-.)
  g-.( b-.)
  % Bars 236 to 240
  e^\pizz f
  fis g8 g,
  c4 g'
  d g
  r8 g\< e a,\!
  % Bars 241 to 245
  bes\> g c c,\!
  f c' f r
  R2
  des,2\pp^\arco~
  des
  % Bars 246 to 250
  des'\pp(
  d!
  ees
  ees,)
  aes8^\pizz r r4
  % Bars 251 to 255
  R2*3


  gis2\p~^\arco
  gis
  % Bars 256 to 260
  \tuplet 3/2 8 {d!16(\f\<[ f b] f[ b d]) b[( d f] d[ f b]\!)}
  e,,2\sf
  a16-.\ff^\tutti b-. c8-. a16-. c-. f8-.
  a,16-. d-. gis8-. a,16-. e'-. c'-. b-.
  a8-. e-. f-. e-.
  % Bars 261 to 265
  a-. e-. f-. e-.
  c'-. g-. a-. g-.
  c-. g-. aes-. g-.
  e'->-.[ c-.] c->-. a!-.
  a->-.[ f-.] f->-. d-.
  % Bars 266 to 272
  c-. a-. e'\sf-. e,-.
  a'-.\sf[ a,-.] c'-.\sf c,-.
  d'-. r^\solo r4
  R2
  <<
    {
      e,,8([^\tutti fis)] fis( gis)
      gis([ b)] b( e)
      e( d4 e8)
    } \\ {
      e,4-\tweak X-offset #-1.5 _\mfdim( e\>
      e e
      e e)\!
    }
  >>
  % Bars 273 to 275
  r4 e'\f(^\solo \bar "||" \key a \major
  a,2)~
  a~
  % Bars 276 to 280
  a~
  a4 d'8(-.\mf cis-.)
  b4( fis)~
  fis b,~
  b d
  % Bars 281 to 285
  e2~
  e4 \tuplet 3/2 4 {
    \once \tupletDown gis,8^\pizz b e
    cis e a cis, e ais
    d, fis b d, fis bis
    e, a cis fis, d fis
    % Bars 286 to 290
    fis d fis fis ais, fis'
    fis d fis
  } b,4^\arco~
  b d, \bar "||" \time 3/4
  dis2_\crescmarkup b'4
  e,2 e4 \bar "||"
  % Bars 291 to 295
  \time 4/4 fis fis'( b,) r8 b'(\f
  d\< cis d cis) cis4.( b8)\! \bar "||"
  \timeMvtIII fis,8-.\f r r4
  b8-. r r4
  e,8-. r r4
  % Bars 296 to 300
  r e'8\p^\pizz r \bar "||"
  a,2\p^\arco~
  a~
  a~
  a~
  % Bars 301 to 305
  a
  d,_\piup~
  d~
  d
  \startMeasureCount d'
  % Bars 306 to 310
  d
  d
  d
  d_\crescmarkup
  d
  % Bars 311 to 314
  d
  d \stopMeasureCount
  cis4\p d\<
  dis e\!
  % Bars 315 to 320
  <<
    {
      s2
      b4 e,!^\div
      a4.( ais8)
      b4.( bis8)
    } \\ {
      eis4 fis\>
      b, e,8( d)\!
      cis4\p d\<
      dis e4*1/2 s4*1/2\!
    }
  >>
  <eis cis'>4\f fis^\unis
  <<b2 {s4-\tweak X-offset #-1 \sf\> s8 s16 s\!}>>
  % Bars 321 to 325
  cis4\p r4
  b4.\pp\> r8\!
  b4.\> r8\! \bar "||"
  cis4-.\f fis-.
  R2
  % Bars 326 to 330
  r8 f-! e-! d-!
  cis-. r e-. r
  a,-.\p r r fis'!-.\sfp
  e-. d-. cis-. b-.
  cis-. r r fis\sfp-.
  % Bars 331 to 335
  e-. d-. cis-. b-.
  cis-. cis'4\p e,8\<~
  e a4 e8\cresc~
  e cis'4 e,8~
  e a4 e8-.
  % Bars 336 to 340
  a,-.\f r r4
  R2
  a8-. r r4
  a8-. r r4
  a2\fermata \bar "|."
}
