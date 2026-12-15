\version "2.26.0"

\include "defs.ily"

violaMvtIV = \relative c'
{
  \clef alto
  \key c \minor
  \grace {s16 s}
  <d d,>4~\ff <d d,>16 c bes a |
  bes a g fis g f' ees d |
  ees d c bes c bes a g |
  aes8 aes'16 g f g f ees |
  d ees f g f ees d c |
  bes8[ r16 d] d8[ r16 f] |
  f4-.\ff r |
  d-. f-. |
  bes-.\sf r |
  <bes f bes,>\sf r |
  bes,2\sf\fermata |
  ees8\p^\pizz r r4 |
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
  r4.\fermata aes8^\pizz\p |
  g r r4 |
  aes8 r r4 |
  bes8 r bes r |
  ees, r r4 |
  bes'8^\arco\fff bes bes r |
  R2 |
  <bes bes'>4.\p r8 |
  r4.\fermata aes8^\pizz |
  g8 r r4 |
  aes8 r r4 |
  bes8 r bes r |
  ees, r r4 |
  R2 |
  \repeat volta 2
  {
    R2*6 |
  }
  \alternative
  {
    {
      R2*2 |
    }
    {
      r4 r8
    }
  }
  \repeat volta 2
  {
    r8 |
    R2*3 |
    r4.\fermata r8 |
    R2*3 |
    r4 r8
  }
  \repeat volta 2
  {
    bes''16(\p aes) |
    \tuplet 3/2 {g8-. bes-. aes-.} \tuplet 3/2 {g-. f-. ees-.} |
    \tuplet 3/2 {d-. f-. aes-.} \tuplet 3/2 {g-. f-. ees-.} |
    \tuplet 3/2 {d-. c-. bes-.} \tuplet 3/2 {aes-. g-. f-.} |
    \tuplet 3/2 {ees-. g-. aes-.} \tuplet 3/2 {bes-. c-. d-.} |
    \override DynamicTextSpanner.style = #'none
    \crescTextCresc
    \tuplet 3/2 {ees\< g g} \tuplet 3/2 {aes aes aes} |
    \tuplet 3/2 {g g g} \tuplet 3/2 {g g g} |
    \tuplet 3/2 {f\p f f} \tuplet 3/2 {f ees ees} |
    d4 r8
  }
  \repeat volta 2
  {
    r8 |
    \tuplet 3/2 {r8 aes'( g)} \tuplet 3/2 {f-. f( ees)} |
    \tuplet 3/2 {d-. d( c)} bes8 r |
    \tuplet 3/2 {r8 c'(\< bes)} \tuplet 3/2 {aes-. aes( g)} |
    f4.\fermata\p f8 |
    \tuplet 3/2 {g8\< bes bes} \tuplet 3/2 {bes bes bes} |
    \tuplet 3/2 {aes c c} \tuplet 3/2 {ces ces ces} |
    \tuplet 3/2 {aes\p f g} \tuplet 3/2 {aes g aes} |
    \tuplet 3/2 {g g g} ees8
  }
  r8 |
  r ees\p ees ees |
  r f f f |
  r aes, d d |
  r ees ees ees |
  r bes\< r bes |
  r g\sf g' c, |
  \dimTextDecresc
  c\> f bes, ees |
  g,(\p a bes) bes |
  g'4.(\f ees8) |
  d4.( f8) |
  aes4.( g8) |
  ees4.( g8) |
  bes4-. bes-. |
  bes4.\sf g8 |
  bes16( aes) g8-. aes16( g) ees8-. |
  g4( f8) r |
  R2 |
  <f d>8-.\f <f d>-. <f d>-. r |
  R2 |
  d4.\p\fermata r8 |
  r8 g, g g |
  r8 <c ees> <c ees> <c ees> |
  r8 ees r f16( d) |
  ees16-.\f bes'-. aes-. g-. f-. ees-. d-. c-. |
  bes a bes c d ees f e |
  f g aes g f ees d c |
  bes a bes c d ees g ees |
  <d f>4.\f\fermata r8 |
  \repeat tremolo 8 <ees bes>16 |
  <c ees>16 <aes c> <aes c> <aes c> \repeat tremolo 4 <aes c> |
  \repeat tremolo 4 <g bes> \repeat tremolo 4 <aes bes> |
  <g bes>8 r r4 |
  des'4.(\sfp bes8) |
  c2 |
  g'4.(\sf des8) |
  << {s1*0\<} {\repeat tremolo 4 ees16 \repeat tremolo 4 aes} >> |
  g16 g ees ees \repeat tremolo 4 ees |
  << {s1*0\f} {\repeat tremolo 4 d16 \repeat tremolo 4 ees} >> |
  \repeat tremolo 4 d16 \repeat tremolo 4 ees |
  d4-.\ff <g g,>-. |
  <g g,>-. r |
  R2*14 |
  c,2\p |
  g' |
  g, |
  c4. ees8-. |
  d-. c-. b-. d-. |
  c4. g'8-. |
  f-. ees-. d-. f~ |
  f8 e16 d e f g aes |
  \repeat tremolo 4 bes8^\staccatoFour |
  aes( c) f,-. r |
  r g-. c,-. bes'-. |
  aes( c) f,-. aes-. |
  g-.\< f-. e-. g-. |
  f-. ees-. d-. f-. |
  ees-. d-. c-. ees-. |
  d-.\f c-. b-. d~ |
  d c16 b c d e f |
  g aes g f e f g e |
  \repeat unfold 2
  {
    c8-. c( des4~)\sf |
    des8( b c) c-. |
  }
  c8 r r4 |
  f2\sf |
  bes8-. aes-. g-. bes-. |
  aes-. g-. f-. aes-. |
  g8 ees16 d ees f g aes |
  bes8 aes g g |
  ees4 ees~ |
  ees8 ees16 d ees ges f ees |
  des4( f~) |
  f16 c d e f g f ees |
  d8-. c-. b-. d-. |
  c4 r |
  d2\f |
  g4-. g,-. |
  \once \override Staff.DynamicText.self-alignment-X = #LEFT
  ees-.\piuF ees'-. |
  e-. e,-. |
  d-. d'~ |
  d8 d d' d, |
  d'16\ff d, d d \repeat tremolo 4 d16 |
  \repeat unfold 3 {\repeat tremolo 8 d |}
  d8\p b b b |
  r ais ais ais |
  r ais ais ais |
  r b b b |
  r cis\< r cis |
  \dimHairpin
  r d\sf\> d d |
  r\! e\p a, d |
  r d( cis) r |
  R2*8 |
  bes8(\p a) r4 |
  b8( a) r4 |
  bes8( a) r4 |
  a8( g) r4 |
  g8( fis) r4 |
  a8( g) r4 |
  gis8( a) gis( a) |
  \tuplet 3/2 {d,8 a'' g} \tuplet 3/2 {fis e d} |
  \tuplet 3/2 {bes8(\sf a) a-.} \tuplet 3/2 {g'\sf g g} |
  \tuplet 3/2 {b,8( a) a-.} \tuplet 3/2 {cis'\sf cis cis} |
  \tuplet 3/2 {bes,8( a) a-.} \tuplet 3/2 {e''\sf e e} |
  \tuplet 3/2 {b,8( a) a-.} \tuplet 3/2 {a8( g) g-.} |
  \tuplet 3/2 {g( fis) fis-.} \tuplet 3/2 {fis' fis fis} |
  \tuplet 3/2 {a,(\sf g) g-.} \tuplet 3/2 {g' g g} |
  \tuplet 3/2 {a, a' a} \tuplet 3/2 {a a a} |
  d,4 r |
  \tuplet 3/2 {c8\ff c' c} \tuplet 3/2 {c c c} |
  \tuplet 3/2 {b d, d} \tuplet 3/2 {f f f} |
  \tuplet 3/2 {fis fis fis} \tuplet 3/2 {<d a,> <d a,> <d a,>} |
  d8 r r4 |
  \once \override Staff.DynamicText.self-alignment-X = #LEFT
  g,16\sempreF g d d g g d d |
  a' a d, d a' a d, d |
  fis fis d d fis fis d d |
  g g d d g g d d |
  g g d d g g d d |
  fis fis d d fis fis d d |
  a' a d, d fis fis d d |
  g8 r r4 |
  g16 g bes bes g g bes bes |
  a a c c a a c c |
  fis, fis a a \repeat tremolo 4 c |
  \repeat tremolo 4 bes d16 d bes bes |
  \repeat tremolo 4 bes g g d d |
  fis fis d d fis fis d d |
  a' a c c \repeat tremolo 4 c |
  bes16 <ees, c>( <f d> <g ees> <a f> <b g> <c a> <d b>) |
  <c ees>4-. <c ees>8.-. <c ees>16-. |
  <c ees>8( <b d>) <b d>8.-. <c ees>16-. |
  \repeat unfold 2 {<d f>8.-. <d f>16-.} |
  <d f>4( <c ees>8) r |
  aes2\sf |
  fis2\sf |
  d4-. d-. |
  g16 <ees c>( <f d> <g ees> <a f> <b g> <c a> <d b>) |
  <c ees>4-. <c ees>8.-. <c ees>16-. |
  <c ees>8( <b d>) <b d>8.-. <c ees>16-. |
  \repeat unfold 2 {<d f>8.-. <d f>16-.} |
  <d f>4( <c ees>8) r |
  aes2\sf |
  fis2\sf |
  d4 d |
  g8 f'16 f ees ees d d |
  \repeat unfold 2 {c c ees ees} |
  \repeat unfold 4 {c c d d} |
  \repeat unfold 2
  {
    \repeat unfold 2 {bes d bes g} |
    \repeat unfold 2 {c d c a} |
  }
  \repeat unfold 4 {bes d bes g c d c a} |
  bes4 r |
  <g g'> r |
  g8\p r r4 |
  R2 |
  r8 c-.\p c-. c-. |
  r d-. d-. d-. |
  r <d b> <d b> <d b> |
  r <c e> c c |
  r c\< r b |
  r c\sf\> d e |
  r\! <d f>\p r <c e> |
  r c( b) r |
  R2*3 |
  r4 r8 f(\pp |
  aes4. g8) |
  e4.( g8) |
  bes4.( g8) |
  f8 r r4 |
  \crescHairpin
  \dimHairpin
  d4.(\< f8) |
  aes4.( f8) |
  d4.(\> f8) |
  g8\! r r4 |
  R2*6 |
  bes2\pp |
  ees, |
  ees' |
  aes,4. f8-. |
  g-. aes-. bes-. g-. |
  aes4. des8-. |
  bes-. c-. des-. bes-. |
  c e f4~\sf |
  f8 bes, ees f16 g |
  aes bes c bes aes g f ees |
  d ees f ees d c bes aes |
  g bes ees d c bes aes g |
  f aes aes aes aes aes bes aes |
  \crescTextCresc
  g bes ees d c\< ees f ees |
  d8 r d4-. |
  g,-. g'-. |
  r8 b,16 c e g, a b |
  c4 r8 ees |
  f16 ees d c bes c bes aes |
  g4\f ees'~ |
  ees d16 ees f g |
  aes8 d,,16 ees f8 g16 aes |
  bes8 g( aes4~) |
  aes8 f( bes4~) |
  bes8 g( aes4~) |
  aes8 a( bes4) |
  r4 bes~\sf |
  bes g-. |
  r4 des'~\sf |
  des ees,~ |
  ees8 c'16 bes aes aes g f |
  ees8\ff g16 aes bes c d ees |
  f g aes g f ees d c |
  d c bes aes g f ees d |
  ees8 ees'16 ees bes bes bes' bes |
  bes,8 r r4 |
  r8 ees16 ees \tremolos #16 {bes8 bes'} |
  b8 r r4 |
  r8 g16 g \tremolos #16 {g,8 g'} |
  aes8 r r4 |
  r8 ees16 ees \tremolos #16 {ees,8 ees'} |
  g,8 r r g'16 g |
  \tremolos #16 {c,8 d ees f} |
  ges16 ges, g g aes aes a a |
  bes4-. bes-. |
  ees,-. ees'-. |
  r aes,-. |
  d,-. d'-. |
  r8 g,-. c,-. c'-. |
  r8 f-. bes,-. bes'-. |
  ees,-. ees,-. a-. d-. |
  g,-. c-. f-. f,-. |
  ees'-. aes,-. d-. g-. |
  c, f f f, |
  f d aes' f |
  aes f d' aes |
  f' d aes' f |
  d' aes, f d |
  \repeat unfold 4 {d'16 d ees ees} |
  d8 d4~ d8~ |
  d8 d4~ d8~\sf |
  d2 |
  <bes f'> |
  <bes f'>4.\fermata

  %poco andante
  r8 |
  R2*7 |
  r4 r8 g\p |
  g4( ges8.. f32) |
  f4.( f8) |
  c'4( aes8..\sf g32) |
  g4.( bes8) |
  bes4(\< g'8.. f32) |
  \dimHairpin
  f4.\sf\> f8~ |
  f\p bes,~ bes a~ |
  \crescHairpin
  << {s8\< s\> s\! s} {a8..( bes32) bes8-. r} >> |
  \repeat unfold 3 {r bes r bes |}
  r bes r <d aes> |
  \crescTextCresc
  r <ees g,>\< r ees |
  r ees r ees |
  \crescHairpin
  r\p\< ees r\> d |
  \crescTextCresc
  ees16\< bes( a bes aes g f ees) |
  bes'8\p r r4 |
  \tuplet 3/2 {r16 bes-. bes-.} \tuplet 3/2 {bes-. bes-. bes-.}
  \tuplet 3/2 {aes-. g-. f-.} \tuplet 3/2 {ees-. d-. c'-.} |
  bes8 r r4 |
  \tuplet 3/2 {r16 aes aes} \tuplet 3/2 {aes aes g}
  \tuplet 3/2 {f ees' d} \tuplet 3/2 {c bes aes} |
  g8 r \tuplet 3/2 {r16 g'-.\< ees-.} \tuplet 3/2 {bes-. ees-. g,-.} |
  aes8 r \tuplet 3/2 {r16 aes'-. f-.} \tuplet 3/2 {c-. f-. aes,-.} |
  bes8\p r \tuplet 3/2 {r16 bes bes} \tuplet 3/2 {bes bes bes} |
  ees8 r r \tuplet 3/2 {g,16\ff g g} |
  \repeat unfold 3 {\tuplet 3/2 {bes bes bes}} \tuplet 3/2 {g g g} |
  \repeat unfold 3 {\tuplet 3/2 {f f f}} \tuplet 3/2 {aes aes aes} |
  \tuplet 6/4 {\repeat tremolo 6 bes16}
  \tuplet 3/2 {\repeat tremolo 3 bes} \tuplet 3/2 {\repeat tremolo 3 aes} |
  \tuplet 6/4 {\repeat tremolo 6 g}
  \tuplet 3/2 {\repeat tremolo 3 g} \tuplet 3/2 {\repeat tremolo 3 bes} |
  \tuplet 6/4 {\repeat tremolo 6 ees} \tuplet 6/4 {\repeat tremolo 6 f}
  \tuplet 6/4 {\repeat tremolo 6 ees}
  \tuplet 3/2 {\repeat tremolo 3 ees} \tuplet 3/2 {\repeat tremolo 3 bes} |
  \repeat unfold 6 {\tuplet 6/4 {\repeat tremolo 6 bes}} |
  \tuplet 3/2 {f'16 f g} \tuplet 3/2 {aes aes g} \tuplet 3/2 {f f ees} \tuplet 3/2 {d d c} |
  \repeat unfold 2 {\tuplet 6/4 {\repeat tremolo 6 bes}} |
  \repeat unfold 3 {\tuplet 3/2 {bes16 f' f}} \tuplet 3/2 {fis fis fis} |
  \tuplet 3/2 {g ees ees} \tuplet 3/2 {ees ees ees} \tuplet 3/2 {ees ees ees} \tuplet 3/2 {bes bes bes} |
  \tuplet 6/4 {\repeat tremolo 6 aes} \tuplet 3/2 {aes c c} \tuplet 3/2 {aes aes aes} |
  \tuplet 3/2 {g <bes ees> <bes ees>} \tuplet 3/2 {<bes ees> <bes ees> <bes ees>} \tuplet 6/4 {\repeat tremolo 6 <bes d>} |
  <bes ees>8 ees,\p r g |
  r bes r ees |
  f r \tuplet 3/2 {f16-.\< g-. aes-.} \tuplet 3/2 {g-. f-. ees-.} |
  \tuplet 3/2 {d16-. ees-. g-.} \tuplet 3/2 {ees-. d-. c-.}
  \tuplet 3/2 {bes-. c-. bes-.} \tuplet 3/2 {aes-. g-. f-.} |
  ees8\p ees r g |
  r bes r ees |
  \tuplet 3/2 {aes16(\< bes) c-.} \tuplet 3/2 {bes-. aes-. g-.}
  \tuplet 3/2 {f-. ees-. d-.} \tuplet 3/2 {c-. bes-. aes-.} |
  \tuplet 3/2 {g-. ees-. f-.} \tuplet 3/2 {g-. g-. aes-.}
  \tuplet 3/2 {bes-. c-. des-.} \tuplet 3/2 {ees-. f-. g-.} |
  aes16\p ees,-. ees8~ ees16 ees-. ees8~ | %Clarified rhythm
  \repeat unfold 2 {ees16 ees-. ees8~ ees16 ees-. ees8~ |}
  ees16 ees-. ees8~ ees16 aes-. c-. ees-. |
  \tuplet 3/2 {aes16 aes,( c)} \tuplet 3/2 {r aes(\< c)}
  \tuplet 3/2 {r g( bes)} \tuplet 3/2 {r bes( des)} |
  \repeat unfold 4 {\tuplet 3/2 {r aes( c)}} |
  \tuplet 3/2 {r a( c)} \repeat unfold 7 {\tuplet 3/2 {r c( ees)}} |
  \tuplet 3/2 {r bes(\< ees)} \tuplet 3/2 {r bes( ees)}
  \tuplet 3/2 {r bes( ees)} \tuplet 3/2 {r ces( ees)} |
  \tuplet 3/2 {r bes( ees)} \repeat unfold 3 {\tuplet 3/2 {r ees( ges)}} |
  \tuplet 3/2 {r ees(\f ges)} \repeat unfold 3 {\tuplet 3/2 {r ees( ges)}} |
  \repeat unfold 4 {\tuplet 3/2 {r fis( a)}} |
  \once \override Staff.DynamicText.self-alignment-X = #LEFT
  << {s1*0\semprePiuF} {\repeat unfold 4 {\tuplet 3/2 {r16 a( fis)}}} >> |
  \tuplet 3/2 {d16 a' a} \tuplet 3/2 {a a a} \tuplet 6/4 {\repeat tremolo 6 a} |
  \tuplet 3/2 {g\ff <d d'> <d d'>} \tuplet 3/2 {<d d'> <d d'> <d d'>} \tuplet 6/4 {\repeat tremolo 6 <d d'>} |
  \repeat unfold 2 {\tuplet 6/4 {\repeat tremolo 6 <d c'>}} |
  <d bes'>8 g16-.\p g-. r8 d16-. d-. |
  r8 <c ees>16-. <c ees>-. r8 <a fis>16-. <a fis>-. |
  r8 <a fis>16 <a fis> r8 <c ees>16 <c ees> |
  r8\< <f aes>16 <f aes> r8 <d b>16 <d b> |
  \dimTextDecresc
  r8\> <d b>16 <d b> r8 <f aes>16 <f aes> |
  r8 <b, aes'>16\p <b aes'> r8 <c g'>16 <c g'> |
  r8 <aes c>16 <aes c> r8 <a c>16 <a c> |
  \crescHairpin
  r8\< bes16 bes r8 <b f'>16 <b f'> |
  \dimHairpin
  r8\> <c ees>16 <c ees> r8 <a c>16 <a c> |
  \dimTextDecresc
  r8\> bes16 bes r8 <b f>16 <b f> |
  r8 <g e>16\pp <g e> r8 <g ees>16 <g ees> |

  %presto
  <g d>32\ff g' g g g g g g \tremolos #32 {
    g4 |
    g16 f ees d ees d c bes |
    c bes a g aes g' f ees |
    d ees f ees d bes c d
  } |
  ees8 r r4 |
  R2*3 |
  \tremolos #32 {
    bes8 ees16 g bes g ees bes |
    d8 f16 a d a f d
  } |
  bes8 r16 ees16 g8.(\sf ees16) |
  d8 r16 f16 aes8.(\sf g16) |
  \repeat tremolo 4 ees16 g(\sf ees) ees-. ees-. |
  d-. f-. f-. f-. aes(\sf f) f-. f-. |
  \repeat unfold 2 {ees-.\sf ees-. g-. ees-. d-.\sf f-. aes-. f-.} |
  g16 ees,32 ees \tremolos #32 {
    f16 g aes\sf g aes a |
    bes\sf a bes b c\sf b c d |
    ees c b c g aes c aes |
    e f aes f a bes d bes |
    b\sf c ees c g aes c aes |
    e f aes f a bes c bes
  } |
  r16 bes-. ees-. bes-. ees-. bes-. g-.\sf ees-. |
  g-. ees-. g-. ees-. g-. ees-. bes'-.\sf g-. |
  bes g ees'\sf bes ees bes g'\sf ees |
  g ees bes'\sf g bes g ees'\sf bes |
  \once \override Staff.DynamicText.self-alignment-X = #LEFT
  ees-.\semprePiuF ees-. d-. c-. bes-. aes-. g-. f-. |
  ees-. ees-. d-. c-. bes-. aes-. g-. f-. |
  ees-. ees-. f-. g-. aes-. bes-. c-. d-. |
  ees-. ees-. f-. g-. aes-. bes-. c-. d-. |
  <ees, ees'>4\ff r |
  ees r |
  ees-. g-. |
  bes-. g-. |
  ees r |
  ees r |
  ees ees' |
  bes g |
  ees8 r r4 |
  r16 ees,32 ees \tremolos #32 {f16 g aes bes c d} |
  ees8 r r4 |
  ees'8 r r4 |
  ees,4 r\fermata |
}
