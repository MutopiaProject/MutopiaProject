\version "2.26.0"

\include "defs.ily"

violinTwoMvtIV = \relative c''
{
  \key c \minor
  \grace {s16 s}
  <d d,>4~\ff <d d,>16 c bes a |
  bes a g fis g f ees d |
  ees d' c bes c bes a g |
  aes bes c bes aes bes aes g |
  f g aes bes aes g f ees |
  d8[ r16 aes'] aes8[ r16 d] |
  d4-.\ff r |
  <f bes, d,>-. <f bes, d,>-. |
  <f bes, d,>-.\sf r |
  <d f, bes,>\sf r |
  aes,2\sf\fermata |
  ees'8\p^\pizz r r4 |
  bes'8 r r4 |
  bes,8 r r4 |
  ees8 r r4 |
  ees8 r d r |
  ees4 r8 e |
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
  r4.\fermata aes'8^\pizz\p |
  g r r4 |
  aes8 r r4 |
  bes8 r bes r |
  ees, r r4 |
  <bes' bes'>8^\arco\fff <bes bes'> <bes bes'> r |
  R2 |
  <bes bes'>4.\p r8 |
  r4.\fermata aes8^\pizz |
  g8 r r4 |
  aes8 r r4 |
  bes8 r bes r |
  ees, r r4 |
  \once \override Staff.DynamicText.self-alignment-X = #LEFT
  ees2\pDolce^\arco |
  \repeat volta 2
  {
    bes'2 |
    bes, |
    ees |
    ees4-. d-. |
    ees4. e8 |
    f-. d-. ees-. a,-. |
  }
  \alternative
  {
    {bes4 r | ees2 |}
    {bes4 r8}
  }
  \repeat volta 2
  {
    r8 |
    R2 |
    bes'8-.\f bes-. bes-. r |
    R2 |
    bes4.\p\fermata aes8( |
    g2)( |
    aes) |
    bes4-. bes-. |
    ees, r8
  }
  \repeat volta 2
  {
    r8 |
    R2*2 |
    \tuplet 3/2 {r8 bes-.\p c-.} \tuplet 3/2 {d-. ees-. f-.} |
    \tuplet 3/2 {g8-. bes-. c-.} \tuplet 3/2 {d-. ees-. f-.} |
    \override DynamicTextSpanner.style = #'none
    \crescTextCresc
    \tuplet 3/2 {g\< bes, bes} \tuplet 3/2 {bes bes bes} |
    \tuplet 3/2 {bes bes bes} \tuplet 3/2 {bes bes bes} |
    \tuplet 3/2 {aes\p aes aes} \tuplet 3/2 {g g ges} |
    f4 r8
  }
  \repeat volta 2
  {
    r8 |
    \tuplet 3/2 {r8 c'( bes)} \tuplet 3/2 {aes-. aes( g)} |
    \tuplet 3/2 {f-. f( ees)} d8 r |
    \tuplet 3/2 {r8 aes''(\< g)} \tuplet 3/2 {f-. f( ees)} |
    d4.\p\fermata d8 |
    \tuplet 3/2 {ees8\< des des} \tuplet 3/2 {des des des} |
    \tuplet 3/2 {c ees ees} \tuplet 3/2 {f f f} |
    \tuplet 3/2 {d aes' g} \tuplet 3/2 {f ees d} |
    \tuplet 3/2 {ees bes bes} g8
  }
  r8 |
  r <g bes,>\p <g bes,> <g bes,> |
  r <aes bes,> <aes bes,> <aes bes,> |
  r <f bes,> <f bes,> <f bes,> |
  r <g bes,> <g bes,> <g bes,> |
  g16(\< fis g ees) aes( g aes f) |
  g(\sf f ees des) c( des bes c) |
  \dimTextDecresc
  aes(\> c bes aes g bes c d) |
  ees(\p g f ees d bes c d) |
  ees\f \repeat unfold 3 <g bes,> \repeat tremolo 4 <g bes,> |
  \repeat tremolo 8 <aes bes,> |
  \repeat tremolo 8 <d, bes> |
  \repeat tremolo 8 <ees bes> |
  \repeat tremolo 4 <g bes,> \repeat tremolo 4 <aes bes,> |
  g\sf fis g f e f g c, |
  aes' c, f bes g bes ges c |
  ees bes g ees d8 r |
  R2 |
  <aes' bes,>8-.\f <aes bes,>-. <aes bes,>-. r |
  R2 |
  <aes bes,>4.\fermata\p r8 |
  r8 <ees bes> <ees bes> <ees bes> |
  r8 <f aes,> <f aes,> <f aes,> |
  r8 <g bes,> r <aes bes,> |
  <g bes,>4 r8 bes,16(\f a |
  bes c d ees f g aes g) |
  aes-. bes-. c-. bes-. aes-. g-. f-. ees-. |
  bes( c d ees f g aes g) |
  <aes bes,>4.(\f\fermata a8 |
  bes4. g8) |
  f4.( c'8) |
  ees,4( g8. f16) |
  ees8 r r4 |
  e2\sfp |
  f |
  ees4.(\sf g8) |
  << {s1*0\<} {\repeat tremolo 4 ges16 \repeat tremolo 4 f} >> |
  g g c c c c a a |
  g8-.\f b-. c-. a-. g-. b-. c-. a-. |
  g4-.\ff <b d, g,>-. |
  <b d, g,>-. r |
  R2*6 |
  g2\f |
  c |
  c, |
  f4. aes8-. |
  g-. f-. e-. g-. |
  f4. c'8-. |
  bes-. aes-. g-. bes-. |
  aes-. g-. f-. aes-. |
  g-. f-. ees-. c'~\sf |
  c b16 a b c d ees |
  f8-. f-. f-. f-. |
  ees( g) c,-. r |
  r d-. g,-. f'-. |
  ees( g) c,-. ees-. |
  d-. c-. b-. d-. g,-. bes~ bes16 aes g f |
  e8 c'16 b c d ees e |
  f8 c( des4~)\sf |
  des8( b c) c-. |
  c8-. c( des4~)\sf |
  des8(\< b c) c-. |
  c2~ |
  c8 b-. c-. a-. |
  b-.\f c-. d-. b-. |
  g4 r |
  R2*2 |
  r4 r16 c, d e |
  f8 r r4 |
  c'2\sf |
  f4.\f f8-. |
  ees-. des-. c-. ees-. |
  des bes16 a bes c d ees |
  f8-. ees-. d-. f-. |
  ees g,16 f g aes bes c |
  des8 d ees bes~ |
  bes aes16 g aes c bes aes |
  g4( ges |
  f8) bes16 a bes des c bes |
  a4( aes) |
  g2\sf |
  c4 c, |
  r4 bes''~\sf |
  bes bes,-. |
  \once \override Staff.DynamicText.self-alignment-X = #LEFT
  bes'-.\piuF bes,-. |
  a'-. a,-. |
  a'-. a,-. |
  a'8 a, a' a, |
  b'16\ff b, b b \repeat tremolo 4 b |
  \repeat unfold 3 {\repeat tremolo 8 b |}
  b8\p d, d d |
  \repeat unfold 2 {r <e cis> <e cis> <e cis> |}
  r d d d |
  r <e a,>\< r <g a,> |
  \dimHairpin
  r <fis a,>\sf\> <fis a,> <fis a,> |
  r\! <g a,>\p r <fis a,> |
  r gis( a) r |
  R2*8 |
  r4 bes8(\p a) |
  r4 b8( a) |
  r4 bes8( a) |
  r4 a8( g) |
  r4 g8( fis) |
  r4 a8( g) |
  r4 gis8( a) |
  \tuplet 3/2 {d,8 a' g} \tuplet 3/2 {fis e d} |
  \tuplet 3/2 {bes(\sf a) a-.} \tuplet 3/2 {cis'\sf cis cis} |
  \tuplet 3/2 {b,( a) a-.} \tuplet 3/2 {e''\sf e e} |
  \tuplet 3/2 {bes,( a) a-.} \tuplet 3/2 {g''\sf g g} |
  \tuplet 3/2 {b,,( a) a-.} \tuplet 3/2 {a( g) g-.} |
  \tuplet 3/2 {g'( fis) fis-.} \tuplet 3/2 {<a a'> <a a'> <a a'>} |
  \tuplet 3/2 {a(\sf g) g-.} \tuplet 3/2 {<b b'> <b b'> <b b'>} |
  \tuplet 3/2 {<a a'> <a a'> <a a'>} \tuplet 3/2 {<a g'> <a g'> <a g'>} |
  <a fis'>4 r |
  << {s1*0\ff} {\tuplet 6/4 {\repeat tremolo 6 <a fis'>8}} >> |
  \tuplet 3/2 {g'8 g g} \tuplet 3/2 {gis gis gis} |
  \tuplet 3/2 {<a, a'> <a a'> <a a'>} \tuplet 3/2 {<a g'> <a g'> <a g'>} |
  <a fis'>8 r r4 |
  \once \override Staff.DynamicText.self-alignment-X = #LEFT
  bes,16\sempreF bes d d bes bes d d |
  c c d d c c d d |
  a a d d a a d d |
  \repeat unfold 4 {bes bes d d} |
  \repeat unfold 4 {c c d d} |
  bes8 r r4 |
  bes16 bes d d bes bes d d |
  c c d d c c d d |
  a a d d fis fis d d |
  d d d d g g d d |
  d d d d bes bes d d |
  c c d d c c d d |
  c c d d d d d d |
  d8 r r4 |
  r <g, ees' c'> |
  r <g d' b'> |
  r <g f' d'> |
  r <g ees' c'> |
  c16 c ees ees c c ees ees |
  \repeat unfold 4 {c c d d} |
  bes8 r r4 |
  c4 <g ees' c'> |
  r <g d' b'> |
  r <g f' d'> |
  r <g ees' c'> |
  c16 c ees ees c c ees ees |
  \repeat unfold 4 {c c d d} |
  b8 f''16 f ees ees d d |
  c c ees ees c c ees ees |
  \repeat unfold 4 {c c d d} |
  \repeat unfold 2
  {
    bes d bes g bes d bes g |
    c d c a c d c a |
  }
  \repeat unfold 4 {bes d bes g c d c a} |
  <d, bes'>4 r |
  <g, d' bes' g'> r |
  <g g'>8\p r r4 |
  R2 |
  r8 <g e'>-.\p <g e'>-. <g e'>-. |
  \repeat unfold 2 {r <g f'>-. <g f'>-. <g f'>-. |}
  r8 <g e'>-. <g e'>-. <g e'>-. |
  r <g e'>\< r <g d'> |
  r <g g'>\sf\> <g g'> <g g'> |
  r\! <g g'>\p <g g'> <g g'> |
  r8 fis'( g) c,(\pp |
  ees4. c8) |
  b4.( d8) |
  f4.( d8) |
  c4 r8 aes'( |
  f4. aes8) |
  bes4.( g8) |
  e4.( g8) |
  aes8 r r4 |
  R2*3 |
  ees2\pp |
  bes |
  bes' |
  ees,4. c8-. |
  d-. ees-. f-. d-. |
  ees4. aes8-. |
  f-. g-. aes-. aes~ |
  aes bes16 aes g aes bes c |
  des ees f ees des c bes aes |
  g aes bes aes g f ees des |
  c ees aes g f ees des c |
  bes des des des des des ees des |
  c ees aes g f f g aes |
  bes8 r r des~ |
  des16 g, c bes aes g aes bes |
  g4. f16 ees |
  c'8 bes,16 c d ees f g |
  aes8 f16 g aes bes c d |
  ees8 g,( aes4~) |
  aes8 f( bes4~) |
  bes8 g aes c,~\< |
  c16 bes' aes g f ees d c |
  b8 r d'4-. |
  g,-. g'~ |
  g8 g( aes4~) |
  aes8 f( bes4~)\f |
  bes r |
  R2*5 |
  r4 bes,~\sf |
  bes ees,-. |
  r c'~\sf |
  c f,-. |
  r8 g16 aes bes aes bes g |
  aes g aes bes c f, g aes |
  bes8\ff bes16 c d ees f g |
  aes bes c bes aes g f ees |
  f ees d c bes aes g f |
  g8 r r4 |
  r8 bes16 bes f f f' f |
  g2~ |
  g8 f16 f f, f f' f |
  ees8 r r4 |
  r8 aes,16 aes bes, bes bes' bes |
  c8 r r4 |
  r8 bes16 bes bes, bes bes' bes |
  aes aes bes bes \repeat tremolo 4 bes |
  bes ees ees ees \repeat tremolo 4 ees |
  d4-. d-. |
  g,-. g'-. |
  r c,-. |
  f,-. f'-. |
  r8 bes,-. ees,-. ees'-. |
  r8 aes,-. d,-. d'-. |
  g,-. g,-. c-. f-. |
  bes,-. ees-. aes-. aes,-. |
  g'-. c,-. f-. bes-. |
  ees, aes d aes, |
  d aes d aes |
  f' d aes' d, |
  aes' f d' aes |
  f' d aes' aes |
  \repeat unfold 2 {\repeat tremolo 8 aes16} |
  aes8 aes,4 aes8~ |
  aes8 aes4 aes8~\sf |
  aes2~ |
  aes2 |
  aes4.\sf\fermata

  %poco andante
  r8 |
  R2*7 |
  r4 r8 bes,8\p |
  bes4( c8.. bes32) |
  bes4.( c16 bes) |
  aes4( d8..\sf c32) |
  c4.( ees8) |
  ees4(\< aes8.. g32) |
  g4.\sf\> g8~ |
  g8\p f~ f ees~ |
  << {s8\< s\> s\!} {ees4( d8)} >> r8 |
  \repeat unfold 6 {r8 <d aes>} |
  r <d aes> r <f bes,> |
  r <g bes,>\< r <g bes,> |
  r <f c> r <f c> |
  \crescHairpin
  r\p\< <g bes,> r\> <f bes,> |
  \crescTextCresc
  ees16\< bes'( a bes aes g f ees) |
  d8\p r r4 |
  r16. bes32-. bes16. d32-. d16.-. f32-. f16. aes32-. |
  aes8 r r4 |
  r16. d,32-. d16. f32-. f16.-. bes32-. bes16. d32-. |
  r16. ees32-. ees16. bes32-. bes16.-.\< g32-. g16. ees32-. |
  r16. ees'32-. ees16. c32-. c16.-. aes32-. aes16. f32-. |
  \crescHairpin
  r16. ees'32-.\p\< ees16. bes32-. r16.\> d32-. d16. bes32-. |
  \crescTextCresc
  ees8\p \tuplet 3/2 {ees16-. g-. bes,-.} \tuplet 3/2 {ees-. g,-. bes-.} \tuplet 3/2 {bes,\ff bes bes} |
  \repeat unfold 3 {\tuplet 3/2 {ees16 ees ees}} \tuplet 3/2 {bes bes bes} |
  \repeat unfold 3 {\tuplet 3/2 {bes bes bes}} \tuplet 3/2 {d d d} |
  \repeat unfold 3 {\tuplet 3/2 {f f f}} \tuplet 3/2 {d d d} |
  \tuplet 3/2 {ees bes bes} \tuplet 3/2 {bes bes bes} \tuplet 3/2 {bes bes bes} \tuplet 3/2 {ees ees ees} |
  \tuplet 6/4 {\repeat tremolo 6 g16} \tuplet 6/4 {\repeat tremolo 6 aes16} |
  \tuplet 6/4 {\repeat tremolo 6 g16} \tuplet 3/2 {g16 g g} \tuplet 3/2 {e e e} |
  \tuplet 3/2 {f16 <bes f> <bes f>} \tuplet 3/2 {<bes d,> <bes d,> <bes d,>} \tuplet 3/2 {<bes ees,> <bes ees,> <bes ees,>} \tuplet 3/2 {ges ges ges} |
  \tuplet 6/4 {\repeat tremolo 6 <bes ees,>} \tuplet 6/4 {\repeat tremolo 6 <bes d,>} |
  \tuplet 6/4 {\repeat tremolo 6 bes} \tuplet 6/4 {\repeat tremolo 6 bes} |
  \tuplet 3/2 {f'16 f g} \tuplet 3/2 {aes aes g} \tuplet 3/2 {f f ees} \tuplet 3/2 {d d c} |
  \tuplet 6/4 {\repeat tremolo 6 bes} \tuplet 6/4 {\repeat tremolo 6 bes} |
  \repeat unfold 3 {\tuplet 3/2 {bes f' f}} \tuplet 3/2 {fis fis fis} |
  \tuplet 6/4 {\repeat tremolo 6 g16} \tuplet 3/2 {g g g} \tuplet 3/2 {ees ees ees}|
  \tuplet 6/4 {\repeat tremolo 6 ees} \tuplet 3/2 {ees aes aes} \tuplet 3/2 {f f f}|
  \tuplet 3/2 {g <g, bes'> <g bes>} \tuplet 3/2 {<g bes> <g bes> <g bes>} \tuplet 6/4 {\repeat tremolo 6 <aes bes>} |
  <g bes>8 g\p r bes |
  r ees r g |
  \tuplet 3/2 {aes16(\< bes) c-.} \tuplet 3/2 {bes-. aes-. g-.}
  \tuplet 3/2 {f-. g-. aes-.} \tuplet 3/2 {g-. f-. ees-.} |
  \tuplet 3/2 {d-. ees f-.} \tuplet 3/2 {ees-. d-. c-.}
  \tuplet 3/2 {bes-. c-. bes-.} \tuplet 3/2 {aes-. g-. f-.} |
  ees8\p g r bes |
  r ees r g |
  \tuplet 3/2 {aes16(\< bes) c-.} \tuplet 3/2 {bes-. aes-. g-.}
  \tuplet 3/2 {f-. ees-. d-.} \tuplet 3/2 {c-. bes-. aes-.} |
  g8~ \tuplet 3/2 {g16 des'-. c-.} \tuplet 3/2 {bes-. aes-. g-.} \tuplet 3/2 {f-. ees-. des-.} |
  c16-.\p <c ees>-. <c ees>8~ <c ees>16 <c ees>-. <c ees>8~ | %The way this rhythm was notated in the source was confusing.
  <c ees>16 <des ees>-. <des ees>8~ <des ees>16 <des ees>-. <des ees>8~ |
  <des ees>16 <des ees>-. <des ees>8~ <des ees>16 <des ees>-. <des ees~>8_( |
  <c ees>16) <c ees>-. <c ees>8~ \repeat unfold 4 <c ees>16 |
  \tuplet 3/2 {<c ees>16 c( ees) } \tuplet 3/2 {r c(\< ees) }
  \tuplet 3/2 {r bes( ees) } \tuplet 3/2 {r des( ees) } |
  \repeat unfold 5 {\tuplet 3/2 {r16 c( ees)}}
  \repeat unfold 7 {\tuplet 3/2 {r16 ees( ges)}} |
  << {s1*0\<} {\repeat unfold 5 {\tuplet 3/2 {r16 ees( ges)}}} >>
  \repeat unfold 3 {\tuplet 3/2 {r16 ges( bes)}} |
  << {s1*0\ff} {\repeat unfold 4 {\tuplet 3/2 {r16 ges( ees')}}} >> |
  \repeat unfold 4 {\tuplet 3/2 {r16 a,( fis')}} |
  \once \override Staff.DynamicText.self-alignment-X = #LEFT
  << {s1*0\semprePiuF} {\repeat unfold 4 {\tuplet 3/2 {r16 fis( a)}}} >> |
  \tuplet 3/2 {a16 c c} \tuplet 3/2 {c c c} \tuplet 6/4 {\repeat tremolo 6 c16} |
  << {s1*0\ff} {\repeat unfold 2 {\tuplet 6/4 {\repeat tremolo 6 bes16}}} >> |
  \repeat unfold 2 {\tuplet 6/4 {\repeat tremolo 6 a16}} |
  g8 bes,16-.\p bes-. r8 g16-. g-. |
  r8 fis16-. fis-. r8 a16-. a-. |
  r8 c16 c r8 fis,16 fis |
  r8\< d16 d r8 d'16 d |
  \dimTextDecresc
  r8\> f16 f r8 d,16 d |
  r8\! f16\p f r8 ees16 ees |
  r8 fis16 fis r8 ees16 ees |
  \crescHairpin
  r8\< d16 d r8 aes'16 aes |
  \dimHairpin
  r8\> g16 g r8 ees16 ees |
  \dimTextDecresc
  r8\> d16 d r8 d16 d |
  r8 c'16\pp c r8 c,16 c |

  %presto
  <bes g'>32\ff g'' g g g g g g \tremolos #32 {
    g4 |
    g16 f ees d ees d c bes |
    c bes a g aes g f ees |
    d ees f ees d bes c d |
  }
  ees8 r r4 |
  R2 |
  \tremolos #32 {
    ees16 bes ees g bes g ees bes |
    d8 f16 aes d aes f d |
    ees8 g16 bes ees bes g ees |
    f8 aes16 d f d aes f |
  }
  ees32 bes' bes bes \tremolos #32 {
    bes8 bes4 |
    \repeat unfold 3 {bes bes |}
    bes bes\sf |
    bes\sf bes\sf |
  }
  bes16 ees,32 ees \tremolos #32 {
    f16 g aes\sf g aes a |
    bes\sf a bes b c\sf b c d |
    ees c b c g aes c aes |
    e f aes f a bes d bes |
    b\sf c ees c g aes c aes |
    e f aes f a bes d bes |
  }
  ees16 bes,32 bes \tremolos #32 {
    ees16 bes ees bes g'\sf ees |
    g ees g ees g ees bes\sf g |
    bes g ees'\sf bes ees bes g'\sf ees |
    g ees bes'\sf g bes g ees'\sf bes |
  }
  \once \override Staff.DynamicText.self-alignment-X = #LEFT
  ees32\semprePiuF g g g g g g g \repeat tremolo 8 g32 |
  g32 \repeat unfold 7 <ees ees'> \repeat tremolo 8 <ees ees'> |
  \repeat unfold 2 {\repeat tremolo 16 <ees ees'> |}
  <ees ees'>4\ff <g bes, ees, g,> |
  r <g bes, ees, g,> |
  \repeat unfold 4 {r8 <g bes, ees, g,>} |
  r4 <g bes, ees, g,>8 r |
  r4 <g bes, ees,>8 r |
  \repeat unfold 4 {r8 <g bes, ees,>} |
  <g bes, ees,>8 r r4 |
  r16 ees,32 ees \tremolos #32 {f16 g aes bes c d} |
  <ees ees, g,>8 r r4 |
  <g bes, ees, g,>8 r r4 |
  <ees ees, g,>4 r\fermata
}
