%  work         : Double Concerto Op102
%  typesetter   : Sébastien MANEN
%  date         : Thursday 20 April 2023, 19:50
%###############################################################################
%#                          M U S I C   S E C T I O N                          #
%###############################################################################
musicSoloCelloMvtIII = \relative c' {
  \clef bass
  \key a \minor
  %	\transposition a
  % Bars 1 to 5
  a8(\p e'16-.) e-. dis8( d16-.) d-.
  c8( b16-.) b-. a8( e16-.) e-.
  f8( e16-.) e-. a8( e16-.) e-.
  f8( e16-.) e-. a-. c-. e-. c-.
  a8( g16-.) g-. c8( g16-.) g-.
  % Bars 6 to 10
  aes8( g16-.) g-. \clef tenor c-. e-. g-. e-.
  c8-- b16-. c-. b8-- c16-. b-.
  c8--\< b16-. c-. b( a') g-. fis-.\!
  e8-- d16-. e-. d8-- e16-. d-.
  e8--\> d16-. e-. d( f) d-. b-.\!
  % Bars 11 to 15
  c( e) c-. a-. \clef bass a,8-. r
  R2*9
  % Bars 16 to 20

  % Bars 21 to 25
  \clef tenor e''8(\p d16 e) d4
  f16( e d e) d4
  g8(\< f16 e) g4~\!
  g8(\> a16 bes a8 g)
  f4\! r
  % Bars 26 to 30
  R2*3


  \clef treble a'8(\pp gis16 a) a,4
  c8(_\dimmarkup b16 c) c'4~
  % Bars 31 to 35
  c8( b16 c) f,,4
  a8( gis16 a) a'4
  c8(\p a4 f8)
  d( b f d) \clef tenor
  e8-._\benmarccresc \tuplet 3/2 8 {d16( e d} f8-.) \tuplet 3/2 8 {d16( e d}
  % Bars 36 to 40
  e8-.) \tuplet 3/2 8 {d16( e d} a'8-.) \tuplet 3/2 8 {d,16( e d} \clef bass
  d,8-.) \tuplet 3/2 8 {g,16( g' g,} d'8-.) \tuplet 3/2 8 {g,16( g' g,)}
  \tuplet 6/4 4 {d'\f f' d, f' d, f' d, f' d, f' d, f'} \mark \default
  e,8-. r r4
  R2*6
  % Bars 41 to 45

  % Bars 46 to 50
  \ni \clef treble \mmrPos #-4 R2
  \mmrPos #-6 R
  \mmrPos #-6 R \no
  r4 \clef bass <a, e' a>->\f
  <f a d a'>-> <d a' f' a>->
  % Bars 51 to 55
  <a' e' a>8-. r r4
  R2*2

  r4 <f g d'>->\f
  <ees c' g'>-> <c c' ees a>->
  % Bars 56 to 60
  <g' d' b'>8-. r r <f' aes>16-. g,-.
  <fis' a!>4.-> <f aes>16-. g,-.
  <d' f>4->( g,8)-. <f' aes>16-. g,-.
  <fis' a!>4.-> <f aes>16-. g,-.
  <f' d'>4.-> <f aes>16-. g,-.
  % Bars 61 to 65
  <g' f'>4.-> <g, f'>16-. c,-.
  <f'  des'>4.-> <c e>16-. c,-.
  <e' c'>4.-> <ees c'>16-. c,-.
  <ees' c'>-. c,( <c' a'>) c,( <a' fis'>) c,( <fis ees'>8-.)
  <g d'>8-. r r4
  % Bars 66 to 70
  R2*3


  r4 \shape #'((0 . 1.5)(0 . 2)(0 . 1)(0 . 0)) Slur g(\f
  <c e> <d g>
  % Bars 71 to 75
  <e c'>) <a f'>8-.( <g e'>-.)
  <f d'>4 <f a>8-.( <d b'>8-.)
  <e g>4 <f a>~
  q <a f'>8-.( <g  e'>-.)
  <<{d'[( a])} \\ {f4}>> <f' a>8-.( <e g>-.)
  % Bars 76 to 80
  <a, f'>( <g e'> <f d'>) <d a'>(
  <e c'> <d b'>) <d b'>( <c a'>)
  <c a'>4 <b g'>8( d') \clef tenor
  g( e) cis-.( a-.)
  a[( d)] b-.( f)-.
  % Bars 81 to 85
  g([ c)] a(-. cis-.)
  d( f) a4(~
  a8 f) f-.([ e-.)]
  a( g f d) \bar "||"
  \time 3/4 r4 r r8 \clef bass d(
  % Bars 86 to 90
  <a f'> <g e'>) q4.( <f d'>8) \bar "||"
  \time 4/4 <e c'>8( <d b'> <e c'> <d b'>) q4.( <c a'>8)
  <b g'>4 r4 r2 \bar "||"
  \timeMvtIII r8 a'(\f b16-.) a,-. cis'8
  r \clef tenor d8( e16-.) d,-. fis'8
  % Bars 91 to 95
  r8 f!( c'16-.) d,,-. a''8(
  f16-.) d,-. d'8( \clef bass g,16-.) g,-. d''8(
  c-.)\noBeam \clef tenor g(\p a b
  c d e g) \clef treble
  r8 \tuplet 3/2 8 {g'16( bes, g'} \tuplet 6/4 4 {fis a, fis' f aes, f'}
  % Bars 96 to 100
  \tuplet 6/4 4 {e g, e' d f, d'} \tuplet 3/2 8 {c e, c'} g8)
  r c,( c'4)~
  c r
  r8 e,( e'4)~ \open
  e4 r \clef bass \mark \default
  % Bars 101 to 105
  a,,8(\p e'16-.) e-. dis8( d16-.) d-.
  c8( b16-.) b-. a8-> c,,16-. e'-.
  f8-> c,16-. e'-. a8-> <c,, a'>16-. e'-.
  f8-> <c, a'>16-. e'-. a-. c-. e-. c-.
  a8 \clef tenor r r4
  % Bars 106 to 110
  \ni \mmrPos #-4 R2 \clef treble
  \mmrPos #-4 R
  \mmrPos #-4 R \clef tenor \no
  e'8-.\p r r16 b'-._\legg a-. b-.
  gis8-. r16 b-. a-. a-. f-. d-.
  % Bars 111 to 115
  a-. a'-. g!-. a,-. fis'-. a-. f-. a,-.
  e'-. a-. d,-. a-. cis_\dimmarkup-. c-. b-. bes-. \clef bass
  a-. e-. dis-. d-. cis-. c-. b-. bes-.
  a8-. e-. dis-. d-.
  cis-. r r8. d16-.
  % Bars 116 to 120
  cis8-. r r4
  R2
  r4 r8. \clef tenor a'''16-._\ffsempre \bar "||" \key d \minor
  a8-.[-. r16 <f a>-.] q8[-. r16 q-.]
  \tuplet 3/2 4 {
    q4( <e g>8) <d f>( <e g> <f a>)
    % Bars 121 to 125
    <f a>4( <ees g>8) <des f>( <ees g> <f a>)
  }
  <c a'>4 <cis e!>
  r8. <c! g'>16-. <e g>8-.[ r16 q-.]
  \tuplet 3/2 4 {
    q4( <d f>8) <b! d>( <c e> <d f>)
    q4( <c e>8) \once \tupletUp  <a c>( <b! d> <c e>)
  } \clef bass
  % Bars 126 to 130
  <fis, a>4 g8. <g, g''>16\noBeam
  q2
  <<
    {
      \voiceOne g''8( \tuplet 3/2 8 {f!16 g f ees f ees d ees d)}
      \tuplet 6/4 4 {cis16(\> d cis d\! e! d) cis( d cis d e d)}
    }
    \new Voice {
      \voiceTwo g,,2
      g4 g
    }
  >> \oneVoice
  \tuplet 3/2 8 {<g cis'>16( d'' cis)} r8 r8. \clef tenor <d, d''>16
  % Bars 131 to 135
  q2
  <<
    {
      \voiceOne d''8( \tuplet 3/2 8 {c16 d c bes c bes a bes a)}
      \tupletDown \tuplet 6/4 4 {gis16(\> a gis a\! b a) gis( a gis a b a) \tupletNeutral}
    }
    \new Voice {
      \voiceTwo d,,2
      d4 d
    }
  >> \oneVoice
  \tuplet 3/2 8 {<d gis'>16( a'' gis)} r8 r8. \clef bass a,16
  a8( \tuplet 3/2 8 {f16 g f} \tuplet 6/4 4 {d e d cis d cis)}
  % Bars 136 to 140
  f8( \tuplet 3/2 8 {d16 e d} \tuplet 6/4 4 {bes c! bes g a g)}
  e8 r r4
  R2*2

  r4 \tuplet 3/2 4 {r8 a\p( gis}
  % Bars 141 to 145
  \tuplet 3/2 4 {a cis f)} e4
  R2*4



  % Bars 146 to 150
  \tuplet 3/2 4 {r8 a,(\p c! bes d f)}
  e4 r \mark \default
  r \tuplet 3/2 4 {r8 a,\((\pp c)}
  \tuplet 3/2 4 {f( a) c~} c4\)
  r4 \tuplet 3/2 4 {r8 a,\(( c)}
  % Bars 151 to 155
  \tuplet 3/2 4 {f( a) c~} c4\)
  r4 \tuplet 3/2 4 {r8 des,\(( f)}
  \tuplet 3/2 4 {a( c) f~} f4\)
  r4 \tuplet 3/2 4 {r8 \clef tenor g,\(( d')}
  \tuplet 3/2 4 {f( aes) d~} d4\)
  % Bars 156 to 160
  r4 r8 \clef bass c,,,16(_\legg c' \clef tenor
  f a! c f a4)
  r4 r8 a,,16( a'
  fis a d fis a4)
  r4 r8 \clef bass a,,16(_\dimmarkup d
  % Bars 161 to 165
  fis a c ees) r4
  r r8 g,,16( bes
  des g bes des) r4
  r4 r8 a,(\f
  a') a4 gis8(
  % Bars 166 to 170
  a) a4 a,8(
  d) f4 d8(
  f) d4 a8(
  a') a4 gis8(
  a) a4 \clef tenor a8(
  % Bars 171 to 175
  a')\noBeam <g,! cis>8. <f d'>16( <d f'> <f d'>)
  <<{a8 a4} \\ {a8 a4}>> r8
  R2
  r4 r16 \clef bass a(\f c a
  g f e f a c f d
  % Bars 176 to 180
  f c a g f[ e]) d,( f
  a c e a c[ a]) bes,( d
  f, a c f a f) g,8\noBeam
  a16( e' a cis e8)\>\noBeam a,, \mark \default
  d,16( a' d a)\! d,(\p a' d a)
  % Bars 181 to 185
  d,8 r \clef tenor \tuplet 6/4 4 {a'''16(_\legg f! d a d f}
  a8) r \clef bass \tuplet 6/4 4 {d,,,16( a' d fis d a}
  d,8) r \clef tenor \tuplet 6/4 4 {a'''16( f! d a d f}
  a8) r \tuplet 6/4 4 {d,,16( g bes! d g bes}
  fis8) r \clef bass \tuplet 6/4 4 {g,,16( d' g bes! d g}
  % Bars 186 to 190
  d8) r \tuplet 6/4 4 {gis,,16( b e gis b e}
  b8) r \tuplet 6/4 4 {a,16( e' a cis e g!}
  a,8) r \clef tenor fis'16( d a fis
  d8) r \tuplet 6/4 4 {a''16( f! d a d f}
  a8) r \clef bass dis,16( b fis dis
  % Bars 191 to 195
  b8) r \clef tenor \tuplet 6/4 4 {b''16( fis d! b d fis}
  b8) r \tuplet 6/4 4 {dis,,16( fis b dis fis b!}
  fis8) r \clef bass \tuplet 6/4 4 {e,,16( b' g' b_\dimmarkup e g}
  c,!8) r \tuplet 6/4 4 {g,16( b e g b e}
  g,8) r \tuplet 6/4 4 {a,16( e' g a cis e}
  % Bars 196 to 200
  a,8) r r4
  R2*9
  % Bars 201 to 205

  % Bars 206 to 210
  \ni \clef treble \mmrPos #-4 R2
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  r8 \clef bass <<{s8 a} \\ {\tuplet 3/2 8 {d,16([-\tweak X-offset #-3.0 \ff cis d] f[ e f])}}>> \tuplet 3/2 8 {d,16[( cis d])}
  a'8-. \clef treble r r4
  % Bars 211 to 215
  \ni \mmrPos #-6 R2
  \mmrPos #-7 R \no
  \voiceOne r8 \oneVoice \clef bass \tuplet 6/4 4 {a'16[(\ff gis a c b c)]} \tuplet 3/2 8 {a,16[( gis a])}
  e'8-. \clef treble r r4
  \ni \mmrPos #-4 R2
  % Bars 216 to 220
  \mmrPos #-4 R
  \mmrPos #-6 R \bar "||" \mark \default \key a \minor \clef bass \no
  a8(\p e'16-.) e-. dis8( d16-.) d-.
  c8( b16-.) b-. a8( e16-.) e-.
  f8( e16-.) e-. a8( e16-.) e-.
  % Bars 221 to 225
  f8( e16-.) e-. a-. c-. e-. c-.
  a8( g16-.) g-. c8( g16-.) g-.
  aes8( g16-.) g-. \clef tenor c-. e-. g-. e-.
  c8-- b16-. c-. b8-- c16-. b-.
  c8-- b16-. c-. b( a') g-. fis-.
  % Bars 226 to 230
  e4 r
  R2*7
  % Bars 231 to 235



  \ni \clef treble \mmrPos #-4 R2
  \mmrPos #-4 R
  % Bars 236 to 240
  \mmrPos #-4 R
  \mmrPos #-4 R \mark \default \no
  b4\rest \clef bass \tuplet 6/4 4 {g,16(_\legg d' bes' d cis d)}
  d,8 r \tuplet 6/4 4 {g,16( d' b'! d cis d)}
  g,8 r \tuplet 6/4 4 {e,16( e' g e g e')}
  % Bars 241 to 245
  d8 r r4
  r4 \clef tenor \tuplet 6/4 4 {r16 f,(^\moltoleggiero_edolce g a bes c)}
  \tuplet 6/4 4 {d( e f g f e)} \tuplet 3/2 8 {a( f c} a8)
  r4 \clef bass \tuplet 6/4 4 {r16 des,(_\piup ees f ees des)}
  \clef tenor \tuplet 6/4 4 {ges( bes des ges f ees)} \tuplet 3/2 8 {f([ des aes]} f8)
  % Bars 246 to 250
  r4 \tuplet 3/2 8 {f'16([ des aes]} f8)
  r4 \tuplet 3/2 8 {aes16([ ces f]} aes8)
  r4 \tuplet 3/2 8 {ces16([ aes ees]} ces8)
  r8 \tuplet 3/2 8 {g'!16([ ees bes] \clef bass g[ ees bes]} ees,8)
  gis8-._\marcecrescmolto \tuplet 3/2 8 {fisis16([ gis fisis]} gis8-.) \tuplet 3/2 8 {fisis16([ gis fisis]}
  % Bars 251 to 255
  gis8-.) \tuplet 3/2 8 {fisis16([ gis fisis]} gis8-.) \tuplet 3/2 8 {fisis16([ gis fisis]}
  gis8-.) \tuplet 3/2 8 {fisis16([ gis fisis]} gis8-.) \tuplet 3/2 8 {fisis16([ fisis' fisis,]}
  gis8-.) \tuplet 3/2 8 {fisis16([ fisis' fisis,]} gis8-.) \tuplet 3/2 8 {
    fisis16([ fisis' fisis,)]
    gis([ b e] b[\< e gis]) e[( gis b] gis[ b e])
    gis,,[( b e] b[ e gis]) e[( gis b] gis[ b e]\!)
  } \clef tenor
  % Bars 256 to 260
  gis2\f\startTrillSpan~
  \afterGrace gis {fis16[\stopTrillSpan gis]}
  a8 r r4
  R2*5
  % Bars 261 to 265



  \ni \clef treble \mmrPos #-4 R2
  \mmrPos #-6 R
  % Bars 266 to 270
  \mmrPos #-4 R
  \mmrPos #-4 R \no \clef bass
  r8 \tuplet 3/2 8 {
    d,,,16\f[( a' f']) e,[( g g']) g[( g, e])
    g([ d' g]) g[( d g,]) d[( d' f]) f[( d d,])
  }
  e8-. r \clef treble r4
  % Bars 271 to 275
  \ni \mmrPos #-6 R2
  \mmrPos #4 R \no \clef tenor
  r4  e'(\f \bar "||" \key a \major
  cis' e
  a) d8-.( cis-.)
  % Bars 276 to 280
  b4 fis8-.( gis-.)
  e4 fis~
  fis d'8-.( cis-.)
  b([ fis]) \clef treble fis'(-. e-.)
  d( cis) b \clef tenor fis(\noBeam
  % Bars 281 to 285
  <cis a'> <b gis'>) q( <a fis'>)
  q4 <gis e'>8( b)
  <a e'>( cis) ais-.( fis-.)
  fis([ d')] gis,-.( bis-.)
  cis4 fis,8-.( ais-.)
  % Bars 286 to 290
  b([ d]) fis,(-. ais-.)
  b([ d]) d-.( cis-.)
  fis( e) d4 \bar "||"
  \time 3/4 r r r8 \clef bass b(
  <fis d'>_\crescmarkup <e cis'>) q4.( <d b'>8) \bar "||"
  % Bars 291 to 295
  \time 4/4 <cis a'>8( <b gis'> <cis a'> <b gis'>) q4.( <a fis'>8)
  <gis e'>4 r r2 \bar "||"
  \timeMvtIII r8 fis'(\f gis16-.) fis,-. ais'8-.
  r b( cis16-.) b,-. dis'8-.
  r a'( fis16-.) d,!-. d'8(
  % Bars 296 to 300
  fis16-.) d,-. d'8( b16-.) e,-. b'8( \bar "||"
  a-.) r r4
  r r8 \clef tenor e32(_\pdolce\< a cis e\!
  fis8\> e)\! r e,32(\< a cis e\!
  f!8\> e\!) r4
  % Bars 301 to 305
  r r8 a,32(_\piup\< d fis a\!
  b8\> a)\! r a,32(\< d fis a\!
  bes8\> a)\! r4
  r r8 e32(\< b gis b\!
  fis'\>[ b, a b\!] e[ b gis b)] r8 gis'32([ d b d]
  % Bars 306 to 310
  fis[ d a d] e[ d gis, d']) r8 e32([\< d b d]\!
  fis[\> d a d]\! e[ d gis, d']) r8 b'32[( d, b d]
  a'[ d, b d] gis[ d b d]) r8 e32([ d b d]
  gis_\crescmarkup[ d b d] fis[ d a d]) r4
  r r8 eis32[( d b d]
  % Bars 311 to 315
  gis[ d b d] fis[ d a d]) r4
  R2
  a'32\p\<([ cis e cis]) a[ a cis a] fis[ fis a fis] d[ d fis d]
  b([ dis fis dis]) b[ b dis b] \clef bass gis[ gis b gis] e[ e gis e]\!
  cis\f\>([ eis gis eis)] cis[( eis gis eis]) cis[( eis gis eis]) cis[( fis a fis)]
  % Bars 316 to 320
  d([ fis a fis]) d[( fis b fis]) e[( gis b gis]) e[( gis b e])\! \clef tenor
  e8(\p\< eis) fis4(~
  fis8 fisis) gis4~\!
  gis8 \clef treble cis4(\f fis8)
  e32(\sf\> d cis b a gis fis e \clef bass d cis b a gis fis e d)\!
  % Bars 321 to 325
  cis(\p d e fis gis a b bis \clef treble cis d e fis gis a b! cis)
  e(\pp dis cis b a gis fis e \clef tenor a gis fis e dis cis b a)
  e'( dis cis b a gis fis e \clef bass a gis fis e dis cis b a) \bar "||"
  cis8-. r r4
  R2*2
  % Bars 326 to 330

  \clef tenor \tuplet 6/4 4 {fis'16(\f e d cis b a) gis'( fis e d cis b)}
  \tuplet 3/2 4 {
    a8( e'-.) e-. dis( e-.) e-.
    fis( e-.) e-. dis( e-.) e-.
    a,( e'-.) e-. dis( e-.) e-.
    % Bars 331 to 335
    fis( e-.) e-. dis( e-.) e-.
    fis( e-.) e-. dis( e-.) e-.
    fis( e-.) e-. dis( e-.) e-.
    fis( e-.) e-. fis( e-.) e-.
    fis( e-.) e-. fis( e-.) e-.
  }
  % Bars 336 to 340
  a,-. r r4
  R2
  \clef bass <a, e' cis'>8-. r r4
  q8-. r r4
  a2\fermata \bar "|."
}
