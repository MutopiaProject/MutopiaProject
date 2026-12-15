\version "2.26.0"

\include "defs.ily"

violinTwoMvtII = \relative c'
{
  \key c \minor
  \partial 8 r8
  g4\pp r |
  g r |
  g g |
  g8( fis' g) r |
  b,4 r |
  aes4.(\sf\> g8)\! |
  g( aes) g g |
  g8 aes16. aes32 g8 r16 \tuplet 3/2 {c32 c c} |
  \repeat unfold 2 {c8 r r8. \tuplet 3/2 {c32 c c}} |
  c8 r16 \tuplet 3/2 {c32 c c} c8 r16 \tuplet 3/2 {c32 c c} |
  ees8\< r16 \tuplet 3/2 {fis32 fis fis} g8\> r16 \tuplet 3/2 {b,32\! b b} |
  b8 r r8. \tuplet 3/2 {d32 d d} |
  \override DynamicTextSpanner.style = #'none
  \crescTextCresc
  d8 r r8. \tuplet 3/2 {f32\< f f} |
  \dimTextDecresc
  f8 r16 \tuplet 3/2 {f32\> f f} ees8 r16 \tuplet 3/2 {f32 f f} |
  ees8\p r r4 |
  bes4(\p aes8 g) |
  aes8 r r4 |
  \crescTextCresc
  ees'4(\< d8 c) |
  bes8 r16. g'32\f g4 |
  r4 f8(\p ees) |
  \dimHairpin
  ees8 ees( c\sf\> ees) |
  b8~\p r r4 |
  \crescHairpin
  g'4(\p f8 ees) |
  d4.(\< f8 |
  ees4\> d8 c) |
  b8\! r r4 |
  R2*2 |
  r4 bes(\sf |
  aes4)\p r |
  <f' aes,>4. r8 |
  \crescTextCresc
  <f aes,>4\< ees32( d16.) c32( b16.) |
  c8-.\f <c aes'>-. r c~\p\< |
  c g4\sf\> g8 |
  g8\p r r8. \tuplet 3/2 {f'32 f f} |
  ees8 r r8. \tuplet 3/2 {bes32 bes bes} |
  d8 r r8. \tuplet 3/2 {d32 d d} |
  ees8\< r16 \tuplet 3/2 {ees32 ees ees} d8 r16 \tuplet 3/2 {c32 c c} |
  des8 r16 \tuplet 3/2 {c32 c c} c8\f r16 \tuplet 3/2 {c32 c c} |
  c8\p r16 \tuplet 3/2 {g'32 g g} f8 r16 \tuplet 3/2 {ees32 ees ees} |
  ees8 r16 \tuplet 3/2 {c32 c c} c8-> r16 \tuplet 3/2 {c32 c c} |
  b8 r r8. \tuplet 3/2 {g'32 g g} |
  g8 r r8. \tuplet 3/2 {g32 g g} |
  \crescHairpin
  g8\< r r8. \tuplet 3/2 {g32 g g} |
  g8\> r16 \tuplet 3/2 {g32 g g} g8 r16 \tuplet 3/2 {g32 g g} |
  g8\! r r4 |
  R2*2 |
  r4 r8. \tuplet 3/2 {g32\sf g g} |
  c,8\p r r8. \tuplet 3/2 {f32 f f} |
  f8 r r8. \tuplet 3/2 {f32 f f} |
  \crescTextCresc
  f8\< r16 \tuplet 3/2 {f32 f f} d8 r16 \tuplet 3/2 {d32 d d} |
  c8-.\f c-. r8. \tuplet 3/2 {c32\p c c} |
  \crescHairpin
  c8\< r16 \tuplet 3/2 {c32 c c} b8\> r16 \tuplet 3/2 {f'32 f f} |
  ees8\p ees( d f) |
  ees( d c d) |
  f8( g) g8.(\sf f32 ees) |
  ees8( d16) r d8-. r |
  R2 |
  r4 r8. \tuplet 3/2 {ees32\p ees ees} |
  ees8 r16 \tuplet 3/2 {ees32 ees ees} f8 r16 \tuplet 3/2 {f32 f f} |
  ees8 fis4(\sf g8) |
  ees8 r16 \tuplet 3/2 {ees32 ees ees} f8 r16 \tuplet 3/2 {f32 f f} |
  ees8 aes(\sf g ees\sf |
  c8) aes'16.\f f32 d8-. g-. |
  c,-.\p r c-. r |
  g-. r r4 |

  %maggiore
  \key c \major
  << {s2\p} {\repeat unfold 8 {\tuplet 3/2 {g16( c) e-.}} |} >>
  \repeat unfold 8 {\tuplet 3/2 {a,16( c) d-.}} |
  \crescTextCresc
  << {s2 | s8 s4.\<} {\repeat unfold 8 {\tuplet 3/2 {b16( d) f-.}} |} >>
  \tuplet 3/2 {a,16( c) e-.} \tuplet 3/2 {a,( c) e-.}
  \tuplet 3/2 {b( d) d-.} \tuplet 3/2 {c( d) d-.} |
  <<
    {s2\ff}
    \repeat unfold 2
    {\tuplet 6/4 {b32 b' b b b b} \tuplet 6/4 {\repeat tremolo 6 b32} b8-. r |}
  >>
  <b d, g,>8-. d-.\sf <b d, g,>-. d-.\sf |
  \dimHairpin
  <g, g,>4(\sf\> f16 e f d) |
  c4(\p e8 g) |
  bes4.( e,8) |
  \crescTextCresc
  f8(\< a bes e,) |
  f( a bes e,) |
  \tuplet 3/2 {f16\p a a} \tuplet 3/2 {r16 e e}
  \tuplet 3/2 {r16 f f} \tuplet 3/2 {r16 g g} |
  \tuplet 3/2 {r16 a a} \tuplet 3/2 {r16 g g}
  \tuplet 3/2 {r16 a a} \tuplet 3/2 {r16 a d,} |
  \tuplet 3/2 {d16-. b-. d-.} \tuplet 3/2 {g-. a-. b-.}
  c8-. \tuplet 3/2 {
    r16 r
    \once \override Staff.DynamicText.self-alignment-X = #LEFT
    c,\sempreP
  } |
  \tuplet 3/2 {g16 b d} \tuplet 3/2 {g16 a b}
  \tuplet 3/2 {c16 g e} \tuplet 3/2 {g16 e c} |
  \tuplet 3/2 {b16 \repeat unfold 5 <g' g,>} \repeat unfold 3 {\tuplet 6/4 {\repeat tremolo 6 <g g,>16}} |
  \tuplet 3/2 {<g g,>(\p g) c-.} \repeat unfold 7 {\tuplet 3/2 {e,16( g) c-.}} |
  << {s1*0\<} \repeat unfold 4 {\tuplet 3/2 {c16( a) f-.}} >> |
  \repeat unfold 4 {\tuplet 3/2 {f'16( c) a-.}} |
  \repeat unfold 2 {\tuplet 3/2 {e'16( c) g-.}}
  \repeat unfold 2 {\tuplet 3/2 {d'16( b) g-.}} |
  \repeat unfold 2 {\tuplet 3/2 {c16( g) e-.}}
  \repeat unfold 2 {\tuplet 3/2 {c'16( a) f-.}} |
  <<
    {
      s8\f
      \once \override Staff.DynamicText.self-alignment-X = #LEFT
      s\semprePiuF
    }
    {\tuplet 6/4 {e16 \repeat unfold 5 <c' g'>} \tuplet 6/4 {\repeat tremolo 6 <c g'>} |}
  >> |
  \repeat unfold 2 {\tuplet 6/4 {\repeat tremolo 6 <b g'>16}} |
  s1*0\ff
  \repeat unfold 2
  {
    \repeat unfold 2 {\tuplet 6/4 {\repeat tremolo 6 <c g'>32}} <c g'>8-. g-.\sf |
  }
  \repeat unfold 2 {<e c' g'>8-. g-.\sf} |
  c2\fp( |
  aes4. f8) |
  des8(\< aes16. f'32) des8-. c-. |
  b8\p r r4 |

  %minore
  \key c \minor
  \grace {s32*3}
  g4\p^\sottoVoce r |
  g4. r8 |
  g4 g |
  g8( fis' g8) r |
  b,4 r |
  f'8 r r4 |
  e4 r |
  \dimHairpin
  g4.(\sf\> c,8) |
  c\p des16-.( bes-.) aes8( bes16. g32) |
  << {f'4( g8 aes)} \\ {aes,8\f} >> |
  bes'4.\sf \afterGrace aes8(\trill {g32[ aes])} |
  g8( des' c\sf bes)
  aes16( bes) aes-. g-. f-. ees-. d-. c-. |
  b-. c-. d-. c-. b-. g-. c-. g-. |
  f'-. g,-. f'-. g,-. ees'-. g,-. d'-. g,-. |
  c-. c'-. bes-. c-. aes-. c-. g-. c-. |
  f,8 r r4 |
  R2*2 |
  r8 c~\sf c( d16 ees) |
  f8 d'-. g,-. g'-. |
  c,2\sf |
  aes\sf |
  b4.\sf \afterGrace b8(\trill {a32[ b])} |
  c16-. g-. e-. f-. g-. e'-. f-. g-. |
  c,8\ff r f4\sf |
  des2\sf |
  e4. \afterGrace e8(\trill {d32[ e])} |
  f4. ees8 |
  d8-. d( ees f |
  g16) aes,-. g-. f-. ees-. d-. c-. bes-. |
  aes8 r r4 |
  r16 bes'-. aes-. g-. f-. ees-. d-. c-. |
  bes8 r r4 |
  r8 g''4 f8-. |
  ees8-. r ees4~\sf |
  ees8( c16 bes) aes8 r |
  r4 f'~\sf |
  f8 d16( c) b8 b( |
  c16) fis,-. g-. a-. bes-. b-. c-. cis-. |
  d4~ d8 e16( fis) |
  g8( a16 bes c8\sf aes16 g) |
  fis8( g16 a bes8\sf g16 f) |
  e8( fis16 g a8\sf fis16 ees) |
  \tuplet 3/2 {d16 a' a} \tuplet 3/2 {a g g} \tuplet 6/4 {\repeat tremolo 6 g16} |
  <bes, g'>8-. r e,4~\sf |
  e8 e-. e-. e-. |
  \dimTextDecresc
  a,2\> |
  d4.(\p c8 |
  bes4) r |
  <bes d>4 r |
  <b d> r |
  R2*2 |
  <ees c>2\ff |
  \repeat unfold 8 {\tuplet 6/4 {\repeat tremolo 6 <ees c>16}} |
  <ees c>8 r \tuplet 3/2 {a,16-. c-. ees-.} \tuplet 3/2 {fis-. a-. c-.} |
  \tuplet 3/2 {ees16 <c ees,> <c ees,>} \tuplet 3/2 {<c ees,> <c ees,> <c ees,>} \tuplet 6/4 {\repeat tremolo 6 <c ees,>} |
  <d, b'>8 r \tuplet 3/2 {aes16-. b-. d-.} \tuplet 3/2 {f-. aes-. b-.} |
  \tuplet 3/2 {d16 <d, b> <d b>} \tuplet 3/2 {<d b> <d b> <d b>} \tuplet 6/4 {\repeat tremolo 6 <d b>} |
  \dimTextDecresc
  \tuplet 3/2 {<d b>16 <f g,> <f g,>} \tuplet 3/2 {<f g,>\> <f g,> <f g,>}
  << {s4 | s\p} {\repeat unfold 9 {\tuplet 6/4 {\repeat tremolo 6 <f g,>16}}} >> |
  \repeat unfold 6 {\tuplet 6/4 {\repeat tremolo 6 <ees g,>}} |
  \tuplet 6/4 {\repeat tremolo 6 <ees g,>} \tuplet 6/4 {\repeat tremolo 6 <d g,>} |
  \tuplet 6/4 {\repeat tremolo 6 <d b>} \tuplet 6/4 {\repeat tremolo 6 <d b>} |
  \tuplet 3/2 {<d b>16 <b aes'> <b aes'>} \tuplet 3/2 {<b aes'>\< <b aes'> <b aes'>} \tuplet 6/4 {\repeat tremolo 6 <b aes'>} |
  \tuplet 3/2 {<bes aes'>\> <bes aes'> <bes aes'>} \tuplet 3/2 {r d d} \tuplet 3/2 {r ees ees} \tuplet 3/2 {r f f} |
  \tuplet 3/2 {r ees\p ees} \tuplet 3/2 {r ees ees} ees8 r |
  bes4( aes8 g) |
  \crescTextCresc
  aes2\< |
  \dimHairpin
  ees'4(\> d8 c) |
  bes8\! r16. g'32-.\f g4 |
  r4 f8(\p ees~) |
  ees\< c~ c\sf(\> ees) |
  b8\p r r4 |
  R2 |
  \crescHairpin
  << {s1*0\<} {\tuplet 6/4 {\repeat tremolo 6 g'16}} >> \tuplet 3/2 {r g g} \tuplet 3/2 {r g g} |
  << {s1*0\>} {\tuplet 6/4 {\repeat tremolo 6 g16}} >> \tuplet 3/2 {r g g} \tuplet 3/2 {r fis fis} |
  g32\! g, g g r aes aes aes r g g g r c c c |
  r b b b r ees ees ees r d d d r c c c |
  \crescTextCresc
  r b\< b b b b b b r aes aes aes aes aes aes aes |
  r g g g g g g g \repeat tremolo 8 bes32\sf |
  aes\p f' f f \repeat unfold 7 {r f f f} |
  r d\< d d \repeat unfold 3 {r d d d} |
  r c\f c c c c c c c c c c c\p c c c |
  c\< c c c c\> c c c r b\p b b r d d d |
  ees( ees g ees g ees g ees) r f( g f g f g f) |
  \repeat unfold 4 {r ees( g ees)} |
  \repeat unfold 2 {r f( g f)} \repeat unfold 2 {r ees( g ees)} |
  \repeat unfold 2 {r d( g d)} r d( g d g d g d) |
  << {s32 s\f s4.. | s32 s\sf\> } {\repeat unfold 8 {r32 c'( d, c')}} >> |
  r\p ees,( c ees) r ees( c ees) r f( b, f') r f( b, f') |
  r ees( c ees c ees c ees) c( ees c ees c ees c ees) |
  r ees(\< c ees) r ees( c ees) r f( b, f') r f( b, f') |
  \dimTextDecresc
  ees8\f c-.\> aes-. c-. |
  aes-. c-. aes-. c-. |
  aes-. ees'-. c-. ees-. |
  c-. ees-. c-. ees-. |
  c16\pp \repeat unfold 3 <aes ges'>8 <aes ges'>16~ |
  <aes ges'> \repeat unfold 3 <aes ees'>8 <aes ees'>16( |
  des16) \repeat unfold 3 <aes f'>8 <aes~ f'>16^( |
  <aes ges'>) \repeat unfold 3 <aes ges'>8 ees'16~ |
  ees( des) r des( c) des r des~ |
  des( d) r d'~\sf d( d,) r d~ |
  d( c) r c~ b( c) r c~ |
  c( c') r c~\sf\< c( c,) r c~ |
  c( c) r c~\> c( c) r c~ |
  c(\pp b) r b~ c( b) r b |
  c4\pp r |
  c4( bes8 aes8) |
  g8(\< c4 e8) |
  f4( e8 c) |
  c c c c |
  e4(\p\< ees |
  des8)\p r r4 |
  c8 r r4 |
  \crescHairpin
  \dimHairpin
  \repeat unfold 2
  {
    << {s4\< s\>} {aes2(} >> |
    g8)\! r r4 |
  }
  aes2~ |
  \crescTextCresc
  aes2~\<
  \dimTextDecresc
  aes8(\> g4) g8\! |
  R2*7 |
  r4 r8 aes16\pp aes |
  g8 r <g ees' c'>\f r |
  c4.\fermata
}
