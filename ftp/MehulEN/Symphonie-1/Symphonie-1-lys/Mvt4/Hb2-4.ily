\version "2.11.61"      %Méhul - Symphonie 1 solm %Hautbois2 - 4ème mvt

\relative c''{
  \clef treble





  \Dtime \Dkey \DstringTempo
  \partial 4. r8 r4 R1
  g4\p bes g r
  R1
  fis4 a fis r
  R1 * 16	% +1
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  <<
    \tag #'partie <<
      {
        \set fontSize = #-4 \transpose c c \relative c''
        {r2 <g bes>4^"Clar." <bes d> \unset fontSize}
      } \\ {R1 }
    >>
    \tag #'score {R1}
  >>
  g4\p bes g r
  R1
  fis4 a fis r
  R1 * 4
  %
  %
  %
  r2 r8 c'-.\f c-. c-.
  \appoggiatura {c32[ d]} \mark #1 ees8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c4 r
  r2 r8 c-. c-. c-.
  \appoggiatura {c32[ d]} ees8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c4 r
  r8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c4 r
  r8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c4 r
  r8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c8 ees-. ees-. ees-.
  ees1 ~
  ees4 d c bes
  bes bes r2
  r2 r8 g'-. g-. g-.
  \appoggiatura {g32[ a]} bes8 bes-. bes-. bes-. \appoggiatura {bes32[ a]} g4 r
  r2 r8 g-. g-. g-.
  \appoggiatura {g32[ a]} bes8 bes-. bes-. bes-. \appoggiatura {bes32[ a]} g4 r
  r8 bes-. bes-. bes-. \appoggiatura {bes32[ a]} g4 r
  r8 bes-. bes-. bes-. \appoggiatura {bes32[ a]} g4 r
  r8 bes-. bes-. bes-. \appoggiatura {bes32[ a]} g4 r
  r a g f
  f r r gis
  a r r a
  b r r a
  gis r r f
  f1 ~
  f4 r r2
  R1 * 2
  %
  r2 r8 a-. a-. a-.
  bes(\fp a) a-. a-. a4 r
  R1 * 4
  %
  %
  \tag #'partie \pageTurn
  d,4\p f d r
  R1
  cis4 e cis r
  R1 * 11	%% +1
  %
  %
  %
  %
  %
  %
  %
  %
  <<
    \tag #'partie <<
      {R1 | r2 } \\ {
        \set fontSize = #-4 \transpose c c \relative c'
        {\stemUp r2 r4_"Basson" r8 r32 a( b cis) | d2 \stemNeutral \unset fontSize}
      }
    >>
    \tag #'score {R1 | r2}
  >>
  bes'\f
  a g
  f4 d2\ff c8 bes
  a2\ff bes
  a4 r f'2
  e d
  c4 a'2\ff g8 f
  e2\ff f
  e4 cis d b                    %%% SOURCE: ees
  c!4 a bes! a8 gis
  a4 r r a(\p
  b) r r b(
  cis) r r cis(
  d) r r dis(
  e) r r dis(
  e) r r dis(
  e) r r e(
  d!) r r2
  R1 * 6
  %
  %
  %
  %

  d,2(\p\< e\!
  f\> e)\!
  d2(\< e\!
  f\> e)\!
  d2(\< e\!
  f\> g)\!
  a4 r r2
  R1 * 4
  %
  %
  %
  ees'!1\f ~
  ees ~
  ees ~
  ees2 ~ ees8 c c c
  bes1
  c
  d ~
  d4 f e e
  f r r2
  R1 * 3
  %
  %
  r8 ees,\ff ees ees g4 ees
  r8 g g g bes4 g
  r8 ees' ees ees g4 ees
  r8 c' c c ees4 c
  r2 bes,
  c1
  d ~
  d4 f e e
  f8\noBeam d d d f( d) d-. d-.
  a( d) d-. d-. d4 cis
  d8\noBeam d d d f( d) d-. d-.
  a( d) d-. d-. d4 cis
  R1 * 4
  %
  %
  %
  r2 r8 des des des
  des des des des des4 f
  f r r8 des des des
  des des des des des4 f
  R1 * 5
  %
  %
  %
  %
  r2 a,4\p cis
  fis r r2
  r fis,4 a
  d r r2
  r fis,4 a
  d r r2
  r fis,4 a
  g r r2
  r g4 bes
  ees r r2
  r g,4 bes
  aes r r2
  r gis4 b
  a r r2
  r a4 c
  bes r r2
  r ais4 cis
  b r r2
  r \crescTextCresc b4\< d
  c r r2
  r c4 a
  b r r2
  r b4 d
  c2 r
  r c4 a
  b2\! r8 b\ff b b
  b4. c8 d ees f fis
  fis2( g8)\noBeam b, b b
  b4. c8 d ees f fis
  fis2( g4) r
  R1 * 4
  %
  %
  %
  c,4\p ees c r
  R1
  b4 d b r
  R1 * 8
  %
  %
  %
  %
  %
  %
  %
  r2 r8 f'\f f f
  \appoggiatura {f32[ g]} aes8 aes-. aes-. aes-. \appoggiatura {aes32[ g]} f4 r
  r2 r8 f f f
  \appoggiatura {f32[ g]} aes8 aes-. aes-. aes-. \appoggiatura {aes32[ g]} f4 r
  r8 aes-. aes-. aes-. \appoggiatura {aes32[ g]} f4 r
  r8 aes-. aes-. aes-. \appoggiatura {aes32[ g]} f4 r
  r8 aes-. aes-. aes-. \appoggiatura {aes32[ g]} f8 aes aes aes
  aes1 ~
  aes4 g f ees
  ees8 c c c \appoggiatura { c32[ d]} ees4 r
  r2 r8 c-. c-. c-.
  \appoggiatura {c32[ d]} ees8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c4 r
  r2 r8 c-. c-. c-.
  \appoggiatura {c32[ d]} ees8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c4 r
  r8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c4 r
  r8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c4 r
  r8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c4 r
  r4 d c bes
  bes r r8 bes' bes bes
  \appoggiatura {bes32[ a]} g4 r r8 bes bes bes
  \appoggiatura {bes32[ a]} g4 r r8 bes bes bes
  \appoggiatura {bes32[ a]} g4 r r8 g g g
  f1 ~
  f ~
  f4 r r2
  R1
  r4 c( bes a
  bes) r r2
  g4\p bes g r
  R1
  fis4 a fis r
  R1 * 12
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  r2 ees''\f
  d c
  bes4 g2( f8 ees)
  d2 ees
  d4 r bes'2
  a g
  f4 d'2( c8 bes)
  a2 bes
  a4 fis g e
  f! d ees! d8 cis
  d4 r r2
  R1 * 3
  %
  %
  r4 b(\p c) r
  r b( c) r
  r b( c) r
  R1 * 18
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  aes'1\f ~
  aes ~
  aes ~
  aes2 ~ aes8 f f f
  ees1
  f
  g ~
  g4 g g fis
  g r r2
  R1 * 3
  %
  %
  aes1\ff ~
  aes ~
  aes ~
  aes2 ~ aes8 f f f
  ees1
  f
  g ~
  g4 g g fis
  g r r2
  r8 g g g g4 fis
  g r r2
  r8 g g g g4 fis
  e1\ff ~
  e4 r r2
  r8 a-. a-. a-. bes( a) a-. a-.
  a1 ~
  a4 r r2
  r2 r8 fis,-. fis-. fis-.
  g( fis) fis-. fis-. fis4 r
  r2 r8 fis fis fis
  g4 r r2
  R1 * 3
  %
  %
  r8 d'-. d-. d-. ees( d) d-. d-.
  d2( cis)
  d8( bes) bes bes d\noBeam bes bes bes
  g4 r r8 a a a
  bes4 r r fis'
  g r r a,
  bes r r fis'
  g r r a,
  bes r r2
  r4 c' bes c
  bes fis g fis
  g r r2 \bar "|."
}
