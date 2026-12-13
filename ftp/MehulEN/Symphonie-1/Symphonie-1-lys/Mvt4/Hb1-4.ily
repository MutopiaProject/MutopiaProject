\version "2.11.61"      %Méhul - Symphonie 1 solm  %Hautbois1 - 4ème mvt

\relative c''{
  \clef treble




  \Dtime \Dkey \DstringTempo
  \partial 4. r8 r4
  R1
  bes4\p d bes r
  R1
  a4 c a r
  R1 * 4
  %
  %
  %
  r2 r4 g'(
  ees d c) r
  R1
  r2 r4 d(\f
  a' g fis) r
  r2 r4 d(
  a' g fis) r
  R1 * 3
  %
  %
  r2 r8 cis-. cis-. cis-.
  cis(\ff d) d-. d-. d4 r
  R1
  bes4\p d bes r
  R1
  a4 c a r
  r2 r4 d,(
  g a bes) r
  R1 * 2
  %
  r2 r8 c-.\f c-. c-.
  \appoggiatura {c32[ d]} \mark #1 ees8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c4 r
  r2 r8 c-. c-. c-.
  \appoggiatura {c32[ d]} ees8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c4 r
  r8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c4 r
  r8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c4 r
  r8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c8 ees-. ees-. ees-.
  g1 ~
  g4 f ees d
  cis cis r2
  r2 r8 g'-. g-. g-.
  \appoggiatura {g32[ a]} bes8 bes-. bes-. bes-. \appoggiatura {bes32[ a]} g4 r
  r2 r8 g-. g-. g-.
  \appoggiatura {g32[ a]} bes8 bes-. bes-. bes-. \appoggiatura {bes32[ a]} g4 r
  r8 bes-. bes-. bes-. \appoggiatura {bes32[ a]} g4 r
  r8 bes-. bes-. bes-. \appoggiatura {bes32[ a]} g4 r
  r8 bes-. bes-. bes-. \appoggiatura {bes32[ a]} g4 r
  r c bes a
  gis r r gis
  a r r a
  b r r a
  gis r r gis
  a1 ~
  a4 r r2
  R1 * 2
  %
  r2 r8 a-. a-. a-.
  bes(\fp a) a-. a-. a4 r
  r2 r4 a(\p
  g f e) r
  R1 * 2
  %
  f4\p a f r
  R1
  e4 g e r
  R1 * 3
  %
  %
  r2 r8 a,_\markup{\italic "dol."} a a
  bes( a) a-. a-. d a f' a,
  d a a a bes( a) a-. a-.
  bes( a) a-. a-. e' a, g' a,
  e' a, a a bes( a) a-. a-.
  f4 r r2
  R1 * 2	%% 1
  <<
    \tag #'partie << {R1 | r2 } \\ {\set fontSize = #-4 \transpose c c \relative c' 	{\stemUp r2 r4_"Basson" r8 r32 a( b cis) | d2 \stemNeutral \unset fontSize}} >>
    \tag #'score {R1 | r2}
  >>
  bes'\f
  a g
  f4\ff d2 c8 bes
  a2\ff bes
  a4 r f'2
  e d
  c4\sfz a'2 g8 f
  e2\sfz f
  e4 cis d b                    %%% SOURCE: ees
  c!4 a bes! a8 gis
  a4 r r cis(\p
  d) r r d(
  e) r r e(
  f) r r fis(
  g) r r fis(
  g) r r fis(
  g) r r g(
  f!) r r2
  R1 * 6
  %
  %
  %
  %
  \tag #'partie \pageBreak
  f,2(\p\< g\!
  a\> g)\!
  f2(\< g\!
  a\> g)\!
  f2(\< g\!
  a\> bes)\!
  a4 d2 cis4
  d r r2
  R1 * 3
  %
  %
  g1\f ~
  g ~
  g
  ges2 ~ ges8 ees ees ees
  d1
  ees
  f
  f4 d' d cis
  d r r2
  R1 * 3
  %
  %
  r8 ees,,\ff ees ees g4 ees
  r8 g g g bes4 g
  r8 ees' ees ees g4 ees
  r8 c' c c ees4 c
  r2 d,
  ees1
  f ~
  f4 d' d cis
  d8\noBeam d, d d f( d) d-. d-.
  a( d) d-. d-. f4 e                        %%% SOURCE: a( d) d-. d-. f4 ees
  f8\noBeam d d d f( d) d-. d-.
  a( d) d-. d-. f4 e
  R1
  r8 g!\f g g aes4( g)
  R1
  r8 f f f ges4( f)
  r2 r8 des des des
  des des des des des4 f
  f r r8 des des des
  des des des des des4 f
  R1
  r8 ees\f ees ees fes4( ees)
  R1
  r8 cis cis cis d4( cis)
  R1
  r2 a4\p cis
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
  r ees4 fis
  g r r2
  r d4 f
  ees2 r
  r ees4 fis
  g2\! r8 b,\ff b b
  b4. c8 d ees f fis
  fis2( g8)\noBeam b, b b
  b4. c8 d ees f fis
  fis2( g4) r
  R1 * 4
  %
  %
  %
  ees4\p g ees r
  R1
  d4 f d r
  R1 * 5
  %
  %
  %
  %
  r2 r8 g\p g g
  ees( g) b,-. d-. c4 r
  R1
  r2 r8 f\f f f
  \appoggiatura {f32[ g]} aes8 aes-. aes-. aes-. \appoggiatura {aes32[ g]} f4 r
  r2 r8 f f f
  \appoggiatura {f32[ g]} aes8 aes-. aes-. aes-. \appoggiatura {aes32[ g]} f4 r
  r8 aes-. aes-. aes-. \appoggiatura {aes32[ g]} f4 r
  r8 aes-. aes-. aes-. \appoggiatura {aes32[ g]} f4 r
  r8 aes-. aes-. aes-. \appoggiatura {aes32[ g]} f8 aes aes aes
  c1 ~
  c4 bes aes g
  fis8 c c c \appoggiatura { c32[ d]} ees4 r
  r2 r8 c-. c-. c-.
  \appoggiatura {c32[ d]} ees8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c4 r
  \tag #'partie \pageBreak r2 r8 c-. c-. c-.
  \appoggiatura {c32[ d]} ees8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c4 r
  r8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c4 r
  r8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c4 r
  r8 ees-. ees-. ees-. \appoggiatura {ees32[ d]} c4 r
  r4 f ees d
  cis r r8 bes' bes bes
  \appoggiatura {bes32[ a]} g4 r r8 bes bes bes
  \appoggiatura {bes32[ a]} g4 r r8 bes bes bes
  \appoggiatura {bes32[ a]} g4 r r8 bes bes bes
  f1 ~
  f ~
  f4 r r2
  R1
  r4 a( bes fis
  g) r r2
  bes,4\p d bes r
  R1
  a4 c a r
  R1 * 3
  %
  %
  r2 r8 d_\markup{\italic "dol."} d d
  ees( d) d-. d-. g d bes' d,
  g d d d ees( d) d-. d-.
  ees( d) d-. d-. a' d, c' d,
  a' d, d d ees( d) d-. d-.
  bes4 r r2
  r8 fis( g a) a( bes) bes( c)
  bes4 r r2
  R1
  r2 ees'\f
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
  r4 gis( a) r
  r gis( a) r
  r gis( a) r
  R1 * 8
  %
  %
  %
  %
  %
  %
  %
  r8 g( fis g a d, e fis)
  g4 r r2
  r8 g( fis g a d, e fis)
  g4 r r2
  r8 g( fis g) r a( gis a)
  bes4 g2 fis4
  g r r2
  R1 * 3
  %
  %
  c1\f ~
  c ~
  c
  ces2 ~ ces8 aes aes aes       %%% SOURCE: a a a
  g1
  aes
  bes ~
  bes4 bes a a
  bes r r2
  R1 * 3
  %
  %
  c1\ff ~
  c ~
  c
  ces2 ~ ces8 aes aes aes       %%% SOURCE: a a a
  g1
  aes
  bes ~
  bes4 bes a a
  bes r r2
  r8 g g g bes4 d
  bes r r2
  r8 g g g bes4 d
  e1\ff ~
  e4 r r2
  r8 a,-. a-. a-. bes( a) a-. a-.
  a1 ~
  a4 r r2
  r2 r8 a,-. a-. a-.
  bes( a) a-. a-. a4 r
  r2 r8 a a a
  bes4 r r2
  R1 * 3
  %
  %
  r8 d-. d-. d-. ees( d) d-. d-.
  d2( cis)
  d8( bes) bes bes d\noBeam d d d
  bes4 r r8 fis' fis fis
  g4 r r a
  bes r r fis
  g r r a
  bes r r fis
  g r r2
  r4 c bes c
  bes a bes a
  bes r r2 \bar "|."
}
