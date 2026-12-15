\version "2.26.0"

\include "defs.ily"

celloMvtIV = \relative c'
{
  \clef bass
  \key c \minor
  \grace {s16 s}
  d4.\ff r8 |
  r4 g,16 f ees d |
  ees d c bes c bes a g |
  aes8 aes'16 g f g f ees |
  d ees f g f ees d c |
  bes4 bes |
  bes\ff r |
  d-. f-. |
  bes-.\sf r |
  bes,\sf r |
  bes2\sf\fermata |
  ees8\p^\pizz r r4 |
  bes'8 r r4 |
  bes,8 r r4 |
  ees8 r r4 |
  ees8 r d r |
  ees4 r8 e8 |
  f d ees a, |
  bes4 r |
  ees r |
  bes' r |
  bes, r |
  ees r |
  ees8 r d r |
  ees r r e |
  f-. d-. ees-. a,-. |
  bes4-. r |
  R2*3 |
  r4.\fermata aes'8\p^\pizz |
  g r r4 |
  aes8 r r4 |
  bes8 r bes r |
  ees, r r4 |
  bes8\ff^\arco bes bes r |
  R2 |
  bes4.\p r8 |
  r4.\fermata aes'8^\pizz
  g r r4 |
  aes8 r r4 |
  bes8 r bes r |
  ees, r r4 |
  r8
  \once \override Staff.DynamicText.self-alignment-X = #LEFT
  ees-.\pDolce ees-. ees-. |

  \repeat volta 2
  {
    ees4( d8) r |
    R2*2 |
    r8 bes'( aes f |
    g4.) c,8( |
    f bes, ees d) |
  }
  \alternative
  {
    {
      bes4 r |
      r8 ees-. ees-. ees-. |
    }
    {
      bes4 r8
    }
  }

  \repeat volta 2
  {
    bes'8( |
    aes bes b c) |
    ees,4( d8) r |
    \override DynamicTextSpanner.style = #'none
    \crescTextCresc
    r bes(\< d f) |
    \crescHairpin
    aes4.\fermata\p bes8(\p |
    ees bes g ees) |
    c4.( ces8 |
    bes d f aes) |
    g( bes) ees,-.
  }

  \repeat volta 2
  {
    r8 |
    R2*3 |
    \tuplet 3/2 {r8 c'-.\p bes-.} \tuplet 3/2 {aes-. g-. f-.} |
    \crescTextCresc
    \tuplet 3/2 {ees-.\< ees'-. ees-.} \tuplet 3/2 {f-. f-. f-.} |
    \crescHairpin
    \tuplet 3/2 {ees-. ees-. des-.} \tuplet 3/2 {c-. c-. c-.} |
    \tuplet 3/2 {c-. c-. ces-.} \tuplet 3/2 {bes-. bes-. bes-.} |
    \tuplet 3/2 {bes-. a-. bes-.} bes,8-.
  }

  \repeat volta 2
  {
    bes16( c) |
    \tuplet 3/2 {d8-. d( ees)} \tuplet 3/2 {f-. f( g)} |
    aes4 r8 bes16( c) |
    \crescTextCresc
    \tuplet 3/2 {d8-.\< d( ees)} \tuplet 3/2 {f-. f( g)} |
    \crescHairpin
    aes4.\fermata\p bes,8 |
    \crescTextCresc
    \tuplet 3/2 {ees8\< ees ees} \tuplet 3/2 {ees8 ees ees} |
    \crescHairpin
    \tuplet 3/2 {ees8 ees ees} \tuplet 3/2 {ees8 ees ees} |
    \tuplet 3/2 {ees8\p ees ees} \tuplet 3/2 {ees8 ees ees} |
    ees4 r8
  }

  r8 |
  ees,4\p^\pizz r |
  bes' r |
  bes, r |
  ees r |
  \crescTextCresc
  ees\< d |
  \crescHairpin
  ees r8\! e |
  \dimTextDecresc
  f\> d ees a, |
  \dimHairpin
  bes\p bes' bes, r |
  ees,16\f^\arco f g aes bes c d ees |
  f g aes g f ees d c |
  bes c d ees f g aes f |
  g aes bes c bes aes g f |
  ees g f ees d bes c d |
  ees\sf d ees des c d e c |
  f ees d bes ees d ees a, |
  bes ees g bes bes,8 r |
  R2 |
  bes8-.\f bes-. bes-. r |
  R2 |
  bes4.\p\fermata r8 |
  g'8^\pizz r r4 |
  aes8 r r4 |
  bes8 r bes, r |
  ees16-.\f^\arco bes'-. aes-. g-. f-. ees-. d-. c-. |
  bes a bes c d ees f e |
  f g aes g f ees d c |
  bes8 aes'16 g f ees d ees |
  bes4.\f\fermata r8 |
  g16 aes bes c d ees f g |
  aes g f ees d c bes aes |
  bes ees g bes bes, bes' bes, bes |
  ees8 r r4 |
  g2(\sfp | aes) | bes\sf |
  \crescTextCresc
  c16\< c c c d d d d |
  \crescHairpin
  ees ees ees ees fis, fis fis fis |
  g\f g g g fis fis fis fis |
  g g g g fis fis fis fis |
  g4-.\ff g,-. |
  g-. r |
  r8 c'\p c c |
  c4( b8) r |
  R2*18 |
  g2\p |
  c |
  c, |
  f4. aes8-. |
  g-. f-. e-. g-. |
  f4. c'8-. |
  \crescTextCresc
  bes-.\< aes-. g-. bes-. |
  \crescHairpin
  aes-. g-. f-. aes-. |
  g-. f-. ees-. g-. |
  f-.\f ees-. d-. f~ |
  f e16 d e f g aes |
  bes8 bes bes bes |
  \repeat unfold 2
  {
    aes( c) f,-. r  |
    r g-. c,-. bes'-. |
  }
  a8 f16 e f g a bes |
  c8 bes a c |
  bes r r4 |
  R2*2 |
  ees,2\sf |
  aes |
  ees'4-. ees,-. |
  bes'2 |
  f'4 f,~ |
  f8 ees d f |
  ees c'16 b c bes aes g |
  fis8 d16 cis d c bes a |
  g8 g'16 fis g a bes g |
  \once \override Staff.DynamicText.self-alignment-X = #LEFT
  ees8\piuF ees16 d ees f ees d |
  cis8 cis16 b cis d e cis |
  d8 e16 f g a b cis |
  d cis d cis d a f d |
  aes'8\ff aes aes aes |
  aes aes aes aes |
  g g g g |
  g g g g |

  %B
  fis4\p r |
  fis^\pizz r |
  fis r |
  b r |
  \crescTextCresc
  cis\< a |
  \crescHairpin
  d r8\> d, |
  cis\p a d fis |
  a, a' a, r |
  R2*8 |
  a4^\pizz\p r |
  a r |
  a r |
  g' r |
  fis r |
  g r |
  a8 r a, r |
  \tuplet 3/2 {d8^\arco a' g} \tuplet 3/2 {fis e d} |
  \tuplet 3/2 {bes8(\sf a) a-.} r4 |
  \tuplet 3/2 {b8( a) a-.} r4 |
  \tuplet 3/2 {bes8( a) a-.} r4 |
  \tuplet 3/2 {b8( a) a-.} \tuplet 3/2 {a8( g) g-.} |
  \tuplet 3/2 {g8( fis) fis-.} \tuplet 3/2 {fis'8 fis fis} |
  \tuplet 3/2 {a,8( g) g-.} \tuplet 3/2 {g'8 g g} |
  \tuplet 3/2 {a,8 a' a} \tuplet 3/2 {a,8 a' a} |
  d,4 r |
  \tuplet 6/4 {\repeat tremolo 6 c'8\ff} |
  \tuplet 3/2 {b8 b b} \tuplet 3/2 {bes bes bes} |
  \tuplet 3/2 {a a a} \tuplet 3/2 {a, a a} |
  d8 r r4 |
  <<
    {
      \once \override Staff.DynamicText.self-alignment-X = #LEFT
      s2*4_\mSempreF
      s2*4_\moltoMarcato
    }
    \repeat unfold 2
    {
      g,2\sf |
      d'\sf |
      d,\sf |
      g\sf |
      g4-. g-. |
      d'-. d-. |
      d,-. d-. |
      g8 r r4 |
    }
  >>
  \repeat unfold 2
  {
    \tuplet 3/2 {g8 g' g} \tuplet 3/2 {g ees c} |
    \tuplet 3/2 {g g' g} \tuplet 3/2 {g d b} |
    \tuplet 3/2 {g g' fis} \tuplet 3/2 {g a b} |
    \tuplet 3/2 {c g ees} \tuplet 3/2 {g ees c} |
    aes2\sf |
    fis\sf |
    d4-. d-. |
  }
  \alternative
  {
    {g4 r |}
    {g4 aes\sf |}
  }
  aes aes |
  fis fis |
  d d' |
  g g |
  d d |
  g g |
  d d |
  \repeat unfold 4
  {
    g8 g d d' |
  }

  %D
  g,4 r |
  g r |
  g,8\p r r4 |
  R2 |
  c8\p^\pizz r r4 |
  g'8 r r4 |
  g,8 r r4 |
  c8 r r4 |
  \crescTextCresc
  c'4\< g |
  \crescHairpin
  e4\sf\> r8 c |
  b\p g c e |
  g, g' g, r |
  R2*7 |
  r4 r8 f'8(\pp\<^\arco |
  aes4. f8) |
  d4.( f8) |
  d4.(\> aes8) |
  g8\! r r4 |
  R2*14 |
  ees'2\p |
  bes |
  bes' |
  ees,4. c8-. |
  d-. ees-. f-. d-. |
  \crescTextCresc
  ees4. aes8-.\< |
  \crescHairpin
  f-. g-. aes-. f-. |
  g4-.\! r |
  r g-. |
  c,-. c'-. |
  d4 r16 bes, c d |
  ees ees[\f f ees] d ees f g |
  aes bes c bes aes g f ees |
  d ees f ees d c bes aes |
  g bes ees d c bes aes g |
  f aes aes aes aes aes bes aes |
  g bes ees d c d ees c |
  d ees f ees d bes c d |
  ees d ees f g aes g f |
  e f g f e c d e |
  f e f g aes g aes f |
  g8 ees ees'4~\sf |
  ees aes,~\ff |

  %E
  aes8 g16 f ees4~\sf |
  ees d~ |
  d aes~ |
  aes g~ |
  g aes~ |
  aes g~ |
  g b~ |
  b c |
  f g |
  aes aes, |
  ees' e |
  f8 f ges d |
  ees des c ces |
  bes16( a bes a bes a bes a) |
  \repeat unfold 5 { \repeat tremolo 4 {bes16( a)} | }
  bes8 bes'( a aes |
  g ges) f4( |
  ees8) ees( d des |
  c ces) bes16( a bes a) |
  \repeat unfold 4 { \repeat tremolo 4 {bes16( a)} | }
  bes8( ces bes ces) |
  bes8( ces bes ces) |
  bes4-. bes'-. |
  bes-. bes-. |
  bes8 aes16 g f ees d c |
  bes8 c16 d ees f g aes |
  bes4.\sf\fermata

  %poco andante
  r8 |
  R2*8 |
  ees,,4(\p a8.. bes32) |
  bes4.( aes16 g) |
  f4( b8..\sf c32) |
  c4.( bes16 aes) |
  \crescTextCresc
  g4(\< d'8.. ees32) |
  \crescHairpin
  ees4.\sf\> des8 |
  c(\p d ees c) |
  bes-. bes'-. bes,-. r |
  bes^\pizz r d r |
  f r bes r |
  bes, r d r |
  f r aes, r |
  \crescTextCresc
  g\< r g' r |
  \crescHairpin
  aes, r aes' r |
  bes\p\< r bes,\> r |
  ees\! r r4 |
  s1*0\p \repeat unfold 7 { \tuplet 3/2 {bes16 d f} \tuplet 3/2 {aes f d} }
  \tuplet 3/2 {bes d f} \tuplet 3/2 {aes, d f} |
  \crescTextCresc
  s1*0\< \repeat unfold 2 { \tuplet 3/2 {g,16 bes ees} \tuplet 3/2 {g ees bes} } |
  \crescHairpin
  \repeat unfold 2 { \tuplet 3/2 {aes c f} \tuplet 3/2 {aes f c} } |
  \tuplet 3/2 {bes\p ees g} \tuplet 3/2 {bes g ees} \tuplet 3/2 {bes bes' bes,} \tuplet 3/2 {bes bes bes} |
  ees8 r r ees\ff |

  %F
  g4.\sf ees8 |
  d4.\sf f8 |
  aes4.\sf f8 |
  ees4.\sf g8 |
  bes4-. bes-. |
  bes4.\sf g8 |
  bes16( aes) f8-. aes16( g) ees8-. |
  g4( f8) \tuplet 3/2 {bes,16-. bes-. a-.} |
  \tuplet 3/2 {bes16-. bes-. a-.} \tuplet 3/2 {bes-. bes-. c}
  \tuplet 3/2 {d-. d-. ees-.} \tuplet 3/2 {f-. f-. g-.} |
  aes8-. aes-. aes-. \tuplet 3/2 {bes,16-. bes-. a-.} |
  \tuplet 3/2 {bes-. bes-. c} \tuplet 3/2 {d-. d-. ees-.}
  \tuplet 3/2 {f-. f-. g-.} \tuplet 3/2 {aes-. aes-. g-.} |
  aes4.( a8) |
  bes4.\sf g8 |
  f4.\sf c'8 |
  ees,4(\sf g8. f16) |

  %G
  ees8 r r4 |
  ees8\p r r4 |
  \crescTextCresc
  bes8 r \tuplet 6/4 {f'16-.\< g-. aes-. g-. f-. ees-.} |
  \crescHairpin
  \tuplet 6/4 {d-. ees-. f-. ees-. d-. c-.} \tuplet 6/4 {bes-. c-. bes-. aes-. g-. f-.} |
  ees4\p r |
  ees'8 r ees r |
  \crescTextCresc
  bes\< r r4 |
  \crescHairpin
  \tuplet 3/2 {ees,16-. ees-. f-.} \tuplet 3/2 {g-. g-. aes-.}
  \tuplet 3/2 {bes-. c-. des-.} \tuplet 3/2 {ees-. f-. g-.} |
  aes8[-.\p r16 ees,]-. aes8[-. r16 ees]-. |
  bes'8[-. r16 ees,]-.  bes'8[-. r16 ees,]-. |
  g8[-. r16 ees]-.  g8[-. r16 ees]-. |
  aes8[-. r16 ees]-. aes-. aes'-. ees-. c-. |
  \crescTextCresc
  aes8-.\< c-. des-. g,-. |
  \crescHairpin
  aes-. c-. ees-. aes,-. |
  a-. c-. ees-. bes-. |
  a-. c-. ees-. a,-. |
  \crescTextCresc
  bes-.\< ees-. ges-. ces,-. |
  \crescHairpin
  bes-. ees-. ges-. bes,-. |
  ces-. ees-. ges-. ces,-. |
  c-. fis-. a-. c,-. |
  cis-.\semprePiuF fis-. a-. cis-. |
  d,-. fis-. a-. d-. |
  d,-.\ff g-. bes-. d-. |
  d, d' d, d' |
  \tuplet 3/2 {g,,16\fp g g} \tuplet 3/2 {g g g} \tuplet 6/4 {\repeat tremolo 6 g16} |
  <<
    {
      s2 | s |
      \crescTextCresc
      \dimTextDecresc
      s\< | s\> |
      \crescHairpin
      \dimHairpin
      s\p | s |
      s\< | s\> |
      \dimTextDecresc
      s\> | s\pp |
      \dimHairpin
    }
    { \repeat unfold 20 {\tuplet 6/4 {\repeat tremolo 6 g16}} | }
  >>

  %presto
  g16\ff g' g g \repeat tremolo 4 g |
  g-. f-. ees-. d-. ees-. d-. c-. bes-. |
  c bes' a g aes g f ees |
  d ees f ees d bes c d |
  ees8 r r4 |
  bes8 r r4 |
  ees8 r r4 |
  bes8 r r4 |
  ees8 r r16 ees ees ees |
  bes8 r r16 bes bes bes |
  ees8[ r16 ees] g8.(\sf ees16) |
  d8[ r16 f] aes8.(\sf f16) |
  \repeat tremolo 4 ees16 g(\sf ees) ees-. ees-. |
  d-. f-. f-. f-. aes(\sf f) f-. f-. |
  \repeat unfold 2
  {
    ees-.\sf ees-. g-. ees-. d-.\sf f-. aes-. f-. |
  }
  ees ees f g aes\sf g aes a |
  bes\sf a bes b c\sf b c d |
  ees c b c g aes c aes |
  e f aes f a bes d bes |
  b\sf c ees c g aes c aes |
  e f aes f a, bes d bes |
  ees-. bes-. ees-. bes-. ees-. bes-. g'-.\sf ees-. |
  g-. ees-. g-. ees-. g-. ees-. bes-.\sf g-. |
  bes g ees'\sf bes ees bes g'\sf ees |
  g ees bes'\sf g bes g ees'\sf bes |
  ees-.\semprePiuF ees-. d-. c-. bes-. aes-. g-. f-. |
  ees-. ees-. d-. c-. bes-. aes-. g-. f-. |
  ees-. ees-. f-. g-. aes-. bes-. c-. d-. |
  ees-. ees-. f-. g-. aes-. bes-. c-. d-. |
  ees4\ff r |
  ees, r |
  ees-. g-. |
  bes-. g-. |
  ees r |
  ees r |
  ees ees' |
  bes g |
  ees8 r r4 |
  r16 ees f g aes bes c d |
  ees8 r r4 |
  ees,8 r r4 |
  ees4 r\fermata |
}
