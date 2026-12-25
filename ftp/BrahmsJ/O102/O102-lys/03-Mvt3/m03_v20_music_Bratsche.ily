%  work         : Double Concerto Op102
%  typesetter   : Sébastien MANEN
%  date         : Thursday 20 April 2023, 19:50
%###############################################################################
%#                          M U S I C   S E C T I O N                          #
%###############################################################################
musicBratscheMvtIII = \relative c {
  \clef alto
  \key a \minor
  %	\transposition a
  % Bars 1 to 5
  c8-.\p^\solo e-. a-. f'-.
  e-. d-. c-. a-.
  r <c, a'>-.^\div <c e>4
  r8 <c a'>-. <c e>4
  r8 <e c'>-. <e g>4
  % Bars 6 to 10
  r8 <e c'>-. <e g>4
  r8 <e b'>-. r <dis c'>-.
  r <e b'>-. r <dis a'>-.
  <e gis>-. <gis b>-. r <a b>-.
  r <gis b>-. <a b>-. <a f'>-.
  % Bars 11 to 15
  <c e>-.\noBeam e,-. a-. f'-.
  e-. d-. c-. <a c>-.\noBeam
  <c, a'>4 r8 <a' c>-.
  <c, a'>4 r8 <c' e>-.
  <e, c'>4 r8 <c' e>-.
  % Bars 16 to 20
  <e, c'>4 r8 <e' g>-.
  <g, e'>4-.( <fis dis'>-.)
  <g e'>-.( <b fis'>-.)
  <gis b> <a b>8-. c-.
  <a c>-. d-. <g, f'!>4
  % Bars 21 to 25
  <g e'>8 c r bes
  r a  r b!
  r c\< r cis\!
  r d(\> f e)\!
  f4 f,8^\pizz a
  % Bars 26 to 30
  bes d f c
  f, r f a
  bes d f a,
  r a\pp f' f,
  r a a' a,
  % Bars 31 to 35
  r a d f
  r e a e
  <d, c' f> r r4
  <g d'>8 r r4
  c,8_\pmarccresc g' d g
  % Bars 36 to 40
  c, g' d g\<
  d g d g\!
  <d a' f'>\f r r4 \mark \default
  \tuplet 6/4 4 {<e b'>16-.\ff^\arco^\tutti e'-. <e, b'>-. e'-. <e, b'>-. e'-. <e, b'>-. e'-. <e, b'>-. e'-. <e, b'>-. e'-. }
  <c e>16_\benmarc-. q-. <c a'>8-. q16-. q-. <f a>8-.
  % Bars 41 to 45
  <d gis>16-. q-. <d b'>8-. <c e>16-. q-. <c a'>8-.
  <a c>16 q <c a'>8 <a c>16 q <c a'>8
  <a c>16 q <c a'>8 q16 q <a' c>8
  <c, e>16 q <e c'>8 <c e>16 q <e c'>8
  <c e>16 q <e c'>8 q16 q <c' e>8
  % Bars 46 to 50
  g16 g <e c'>8 e16 e <c a'>8
  c16 c <a f'>8 a16 a <a f'>8
  <a e'>8-. <c a'>-. <b a'>-. <b gis'>-.
  <c a'>-. r r4^\solo
  R2
  % Bars 51 to 55
  R2*2^\tutti

  r8 ees\p^\pizz d c
  b r r4^\solo
  R2*6
  % Bars 56 to 60

  % Bars 61 to 65
  \ni \clef treble \mmrPos #-4 R2
  \mmrPos #-11 R
  \mmrPos #-11 R \no
  \voiceTwo r4 r8. \oneVoice \clef alto g16\f(^\arco^\tutti
  g') g,( f') g,( d') g,( g') g,(
  % Bars 66 to 70
  f') g,( d') g,( g'8)\noBeam <g, f'>_\pdim~
  q <g d'>4 g8~\>
  g <f g>4^\div <d g>8\!
  R2*8^\solo
  % Bars 71 to 75

  % Bars 76 to 80

  \ni \clef treble \mmrPos #-4 R2
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  % Bars 81 to 85
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  r4 \clef alto \tuplet 3/2 4 {
    a'8\f^\pizz f' a
    a, d f f, a d \bar "||"
    \time 3/4 d, a' d d, a' c fis, c' d
    % Bars 86 to 90
    b f'! g g, b g' g, b d \bar "||"
    \time 4/4 e, c' e e, c' e f, b d
  } fis, r
  a^\arco\f\<( g a g) g4.( f8)\! \bar "||"
  \timeMvtIII <e cis'>8-.\f r r4
  <fis d'>8-. r r4
  % Bars 91 to 95
  <d c' f!>8-. r r4
  r d'8\p^\pizz r
  c r r4
  R2
  c,8 r r4
  % Bars 96 to 100
  R2
  <<
    {
      c'4.(-\offset X-offset -3 ^\div^\arco g'8
      fis4. f8
      e4. d8
      c4. gis8 \mark \default
      % Bars 101
      a8)
    } \\ {
      % Bars 97 to 100
      c4.\pp( bes8
      a4. aes8
      g4. f8
      e4. d8
      % Bars 101 to 105
      c8)
    }
  >> r r e'\p^\pizz
  e d c c
  a r r4
  R2
  c8-.\p^\arco^\tutti r g-. r
  % Bars 106 to 110
  c-. r g-. r
  e'-. r dis-. r
  e-. r a-. r
  b-._\dimmarkup^\solo r b-. r
  b-. r b-. r
  % Bars 111 to 115
  e,-. r r4
  R2*4
  % Bars 116 to 120
  \ni \mmrPos #4 R2^\tutti
  \mmrPos #4 R \no
  r4 r8. a16\mf-.^\solo \bar "||" \key d \minor
  a8-.[ r16 f-.] d8-.[ r16 bes-.]
  g4.. g16
  % Bars 121 to 125
  f4.. f16
  f4 e
  r8. e'16-. c8-.[ r16 a-.]
  <f a>4 q8. q16
  <e g>4 q8. e16
  % Bars 126 to 130
  <fis d'>4 <g d'>
  g\f^\pizz r
  bes r
  e! e
  r8 <e d'>8-.\f^\arco <e cis'>-. q-.
  % Bars 131 to 135
  <d d'>-.\p r r4
  f,4\f^\pizz r
  gis gis
  r8 <d' d'>8^\arco\f-. q-. q-.
  a'-.\p f-. d-.\< cis-.
  % Bars 136 to 140
  f-. d-. bes-. g-.\!
  \tuplet 6/4 4 {
    <bes d>4.:16\ff^\tutti q:
    <bes des>: q:
  }
  <a c>4 <a cis>
  r4^\solo a\p^\pizz
  % Bars 141 to 145
  a r
  r8.-\offset X-offset -3 ^\tutti <c! e>16-.\ff^\arco <c e>8-.[ r16 q-.]
  \tuplet 6/4 4 {
    <a c>4.:16 <g b>:
    q:
  } <f a>8. <e a>16
  <e d'>4 <e cis'>
  % Bars 146 to 150
  r^\solo << {f^\pizz} \\ {d\p} >>
  <<{e} \\ {cis}>> r \mark \default
  R2*24
  % Bars 151 to 155

  % Bars 156 to 160

  % Bars 161 to 165

  % Bars 166 to 170

  % Bars 171 to 175

  \ni \clef treble \mmrPos #-10 R2
  \mmrPos #-8 R
  \mmrPos #-8 R
  \mmrPos #-4 R
  % Bars 176 to 180
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-6 R
  \mmrPos #-4 R \mark \default \no
  r4 \clef alto a'\pp^\arco(
  % Bars 181 to 185
  d) a'(
  d,) a(
  d) a'(
  d,) d\<(
  fis)\! g(\>
  % Bars 186 to 190
  d)\! d(
  e,) e(
  a) a(\pp
  d) a'(
  a,) \hairpinShorten #'(0 . 1) b(\<
  % Bars 191 to 195
  dis\>) fis(\!
  b,) fis(
  c') b(_\dimmarkup
  <fis' a>) <e g>(
  <g, e'>) q(
  % Bars 196 to 200
  <fis a>) r8. <a a'>16\ff^\tutti
  a'8( f!16) f( d) d( cis) cis(
  f) f( d) d( bes!) bes( d,) d
  \tuplet 6/4 4 {
    <d bes'>4.:16 q:
    <des bes'>4.:16 q:
  }
  % Bars 201 to 205
  <c a'>4 <cis a'>
  r8. <c! a'>16-. <a' c>8-.[ r16 q-.]
  \tuplet 6/4 4 {
    <d f>4.:16 <g, e'>:
    <c e>: <f, d'>:
  }
  <e cis'>4 <d a'>8. <d' d'>16
  % Bars 206 to 210
  q8\sf( c'!16) c( bes) bes( a) a(
  bes8)\sf( a16) a( g) g( f) f(
  e)\sf e( b) b( e)\sf e( b) b(
  e8-.) r^\solo r8. <a, a'>16^\tutti
  q8\sf( g'16) g( f) f( e) e(
  % Bars 211 to 215
  f8)(\sf e16) e( d) d( c) c(
  b)\sf b( fis) fis( b)\sf b( fis) fis(
  b8-.) r^\solo r4
  e,8^\pizz^\tutti r r4
  R2*3
  % Bars 216 to 220

  \bar "||" \key a \minor \mark \default
  c8-.\p^\arco^\solo e-. a-. f'-.
  e-. d-. c-. r
  r <<{a-.^\div} \\ {c,}>> <c e>4
  % Bars 221 to 225
  r8 <<{a'-.} \\ {c,}>> <c e>4
  r8 <e c'>-.^\unis <e g>4
  r8 <e c'>-. <e g>4
  r8 <e b'> r <c c'>
  r <e b'> r <a b>
  % Bars 226 to 230
  <<
    {
      b4(^\div d
      b d8. f16)
      e8-.
    } \\ {
      gis,4( a
      gis a8 b)
      c8-.
    }
  >>
  e,-.^\unis[ a-. f'-.]
  e-. d-. c-. <a c>-.\noBeam
  <c, a'>4 r8 <a' c>8-.
  % Bars 231 to 235
  <c, a'>4 r8 <c' e>-.
  <e, c'>4 r8 <c' e>-.
  <e, c'>4 r8 <e' g>-.
  <g, e'>4-.( <fis dis'>-.)
  <g e'>-.( <b fis'>-.)
  % Bars 236 to 240
  <gis b> <a b>8-. c-.
  <a c>-. d-. <g, f'!>4 \mark \default
  <g e'>8 c r bes
  r a r b!
  r b\< c cis\!
  % Bars 241 to 245
  d\> des c bes!\!
  a4 r
  R2
  <<
    {
      f'4^\div( ees
      ges f)
      % Bars 246 to 250
      aes2(
      f)(
      \hideNotes ees)^\unis
      s
      s8 s s4
    } \\ {
      % Bars 244 to 245
      aes,4_\pdolce( c
      bes aes)
      % Bars 246 to 250
      f'2(
      ces)(
      \oneVoice ees)\pp~
      ees~
      ees8-. r r4
    }
  >>
  % Bars 251 to 255
  R2*3


  gis,2\p~
  gis
  % Bars 256 to 260
  \tuplet 3/2 8 {
    d16[(\f\< f b] f[ b d]) b[( d f] d[ f b])
    d,,[( f b] f[ b d]) b[( d f] d[ f b])\!
  }
  <c, e>16\ff^\tutti q <c a'>8 q16 q <f a>8
  <d gis>16 q <d b'>8 <c e>16 q <c a'>8
  <a c>16 q <c a'>8 <a c>16 q <c a'>8
  % Bars 261 to 265
  <a c>16 q <c a'>8 q16 q <a' c>8
  <c, e>16 q <e c'>8 <c e>16 q <e c'>8
  <c e>16 q <e c'>8 <e c'>16 q <c' e>8
  g16 g <e c'>8 e16 e <c a'>8
  c16 c <a f'>8 a16 a <f d'>8
  % Bars 266 to 270
  <a e'>8-. <c a'>-. <b a'>-.\sf <b g'>-.
  \beamOffset #'(0.5 . 0.5) <c g'>\sf-. <c f>-. <g f'>-.\sf <g e'>-.
  <f a>-. r^\solo r4
  R2
  e'4\mf^\tutti e8(-\tweak X-offset #0 \dimD\> d)
  % Bars 271 to 275
  d( b) b( gis)
  gis4 gis\!
  R2 \bar "||" \key a \major
  R2*7
  % Bars 276 to 280

  % Bars 281 to 285
  \ni \clef treble \mmrPos #-6 R2
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  % Bars 286 to 290
  \mmrPos #-4 R \no
  r4 \clef alto \tuplet 3/2 4 {
    fis8\f^\pizz d' fis
    fis, b d d, fis b \bar "||"
    \time 3/4 dis,_\crescmarkup fis b dis, fis b dis, a' b
    gis d'! e gis, cis e e, gis d' \bar "||"
    % Bars 291 to 295
    \time 4/4 cis, a' cis cis, a' cis d, gis b
  } dis, r
  fis8\f^\arco( e fis e) e4.( d!8) \bar "||"
  \timeMvtIII <cis ais'>8-.\f r r4
  <dis b'>8-. r r4
  <d! b' d a'>8-. r r4
  % Bars 296 to 300
  r b'8\p^\pizz r8 \bar "||"
  a8 r r4
  R2*9
  % Bars 301 to 305

  % Bars 306 to 310

  \ni \clef treble \mmrPos #-4 R2
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  % Bars 311 to 315
  \mmrPos #-4 R
  \mmrPos #-4 R \clef alto \no
  a4.\p^\arco( ais8)\<
  b4.( bis8)\!
  cis cis,4(\> fis8)~
  % Bars 316 to 320
  fis4 e8( d)\!
  cis4\p d\<
  dis e\!
  cis32[(\mf eis gis eis)] cis[( eis gis eis]) cis[( eis gis cis]) d[( a fis d)]
  a'8-.\sf r r4
  % Bars 321 to 325
  a8-.\p r r4
  R2*2
  \bar "||"
  <cis, a'>4-.\f <fis a>-.
  R2
  % Bars 326 to 330
  r8 <a a'>8-! q-! q-!
  q-. r <d e>-. r
  <cis e>-.\p r r a'-.\sfp
  a-. gis-. a-. <e d'>-.
  <e cis'>-. r r a-.\sfp
  % Bars 331 to 335
  a-. gis-. a-. <e d'>-.
  <e cis'>-. e4\p <d e>8\<~
  q <cis e>4\! <e gis>8_\cresc~
  q <e a>4 <gis b>8~
  q <a cis>4 <gis e'>8-.
  % Bars 336 to 340
  <a e'>8-.\f r r4
  R2
  <a, e' cis'>8-. r r4
  q8-. r r4
  <e cis'>2\fermata \bar "|."
}
