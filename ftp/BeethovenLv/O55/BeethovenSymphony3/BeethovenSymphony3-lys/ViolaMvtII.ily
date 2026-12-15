\version "2.26.0"

\include "defs.ily"

violaMvtII = \relative c
{
  \key ees \major
  \clef alto
  \partial 8 r8
  ees4\pp r |
  ees r |
  ees ees |
  ees4( d8) r |
  f4 r |
  f4.(\sf\> f16 g)\! | %Made slur same as first violins.
  g8( d) ees f |
  ees8 f16. f32 ees8 r16 \tuplet 3/2 {g32 g g} |
  \repeat unfold 2 {g8 r r8. \tuplet 3/2 {g32 g g}} |
  g8 r16 \tuplet 3/2 {g32 g g} g8 r16 \tuplet 3/2 {g32 g g} |
  c8\< r16 \tuplet 3/2 {<c ees>32 <c ees> <c ees>} <b d>8\> r16 \tuplet 3/2 {g32\! g g} |
  aes8 r r8. \tuplet 3/2 {aes32 aes aes} |
  \override DynamicTextSpanner.style = #'none
  \crescTextCresc
  aes8 r r8. \tuplet 3/2 {d32\< d d} |
  \dimTextDecresc
  d8 r16 \tuplet 3/2 {bes32\> bes bes} bes8 r16 \tuplet 3/2 {bes32 bes bes} |
  bes8\p r r4 |
  ees,4( f8 g) |
  f8 r r4 |
  ees4(\< g8 c,) |
  des8 r16. <c c'>32-.\f <c c'>4 |
  r4 <c c'>8-.(\p <c c'>-.) |
  \crescHairpin
  \dimHairpin
  <c c'> c( ees\sf\> c) |
  d\p r r4 |
  c'4(\p b8 c) |
  d(\< g, g'4~) |
  g8\> g4( fis8 |
  g)\! r r4 |
  R2*2 |
  r4 e,(\sf |
  f)\p r |
  des'4. r8 |
  \crescTextCresc
  d8\< r16 \tuplet 3/2 {d32 d d} aes'8 r16 \tuplet 3/2 {aes32 aes aes} |
  g8-.\f c,-. r ees,~\p\< |
  ees ees4(\sf\> d16. f32) |
  ees8-.\p aes16.-. aes32 d,8-. bes'16.-. bes32 |
  ees,8 r r8. \tuplet 3/2 {g32 g g} |
  bes8 r r8. \tuplet 3/2 {bes32 bes bes} |
  c8\< r16 \tuplet 3/2 {c32 c c} bes8 r16 \tuplet 3/2 {aes32 aes aes} |
  <bes g>8 r16 \tuplet 3/2 {g'32 g g} g8\f r16 \tuplet 3/2 {g32 g g} |
  g8\p r16 \tuplet 3/2 {c,32 c c} c8 r16 \tuplet 3/2 {c32 c c} |
  c8 r16 \tuplet 3/2 {c,32 c c} ees8-> r16 \tuplet 3/2 {c32 c c} |
  d8 r r8. \tuplet 3/2 {g32 g g} |
  g8 r r8. \tuplet 3/2 {g32 g g} |
  \crescHairpin
  g8\< r r8. \tuplet 3/2 {g32 g g} |
  g8\> r16 \tuplet 3/2 {g32 g g} g8 r16 \tuplet 3/2 {g32 g g} |
  g8\! r r4 |
  R2*2 |
  r4 r8. \tuplet 3/2 {c32\sf c c} |
  f8\p r r8. \tuplet 3/2 {f32 f f} |
  des8 r r8. \tuplet 3/2 {des32 des des} |
  \crescTextCresc
  d8\< r16 \tuplet 3/2 {d32 d d} aes8 r16 \tuplet 3/2 {aes32 aes aes} |
  g8-.\f f-. r8. \tuplet 3/2 {aes32\p aes aes} |
  \crescHairpin
  aes8\< r16 \tuplet 3/2 {g32 g g} g8\> r16 \tuplet 3/2 {g32 g g} |
  g8(\p c b d) |
  c( b g) g |
  g( b c\sf g) |
  g4( g8-.) r |
  R2 |
  r4 r8. \tuplet 3/2 {c32\p c c} |
  c8 r16 \tuplet 3/2 {c32 c c} d8 r16 \tuplet 3/2 {d32 d d} |
  c8 r r4 |
  c8 r16 \tuplet 3/2 {c32 c c} b8 r16 \tuplet 3/2 {g32 g g} |
  c8 aes'\sf g( ees\sf |
  c) aes16.\f f32 d8-. g-. |
  c,-.\p r g'-. r |
  ees-. r r4 |

  %maggiore
  \key c \major
  r8 g-.\p a-. b-. |
  c2~ |
  c8 c-. d-. e-. |
  f2~ |
  f8 f-. d-. b-. |
  \crescTextCresc
  gis-. gis'-.\< b-. e,-. |
  c' \tuplet 3/2 {e,,16( a) c-.} \tuplet 3/2 {d,( g) b-.}
  \tuplet 3/2 {d,( a') c-.} |
  <<
    {s1*0\ff}
    \repeat unfold 2
    {
      \tuplet 6/4 {g32 d' d d d d} \tuplet 6/4 {\repeat tremolo 6 d32} d8-. r |
    }
  >>
  \repeat unfold 2 {<g, g'>8-. b-.\sf} |
  <g g'>-. r r4 |
  << {s1*0\p} \repeat unfold 7 {\tuplet 3/2 {e16( g) c-.}} >>
  \tuplet 3/2 {g( bes) c-.} |
  \tuplet 3/2 {a(\< c) a-.} \tuplet 3/2 {f( a) c-.}
  \tuplet 3/2 {e,( g) c-.} \tuplet 3/2 {g( bes) c-.} |
  \tuplet 3/2 {f,( a) c-.} \tuplet 3/2 {f,( a) c-.}
  \tuplet 3/2 {e,( g) c-.} \tuplet 3/2 {g( bes) c-.} |
  \tuplet 3/2 {a16\p a a} \tuplet 3/2 {r a a}
  \tuplet 3/2 {r a a} \tuplet 3/2 {r g g} |
  \tuplet 3/2 {r a a} \tuplet 3/2 {r g g}
  \tuplet 3/2 {r a a} \tuplet 3/2 {r a a} |
  \repeat unfold 2
  {
    \tuplet 3/2 {d,( g) b-.} \tuplet 3/2 {d,( g) b-.}
    \tuplet 3/2 {e,( g) c-.} \tuplet 3/2 {e,( g) c-.} |
  }
  <b d,>8 r r \tuplet 3/2 {g'16-. fis-. g-.} |
  \tuplet 3/2 {f16-. e-. f-.} \tuplet 3/2 {d16-. cis-. d-.}
  \tuplet 3/2 {b16-. ais-. b-.} \tuplet 3/2 {f16-. e-. f-.} |
  << {s1*0\p} {\repeat unfold 8 {\tuplet 3/2 {e16( g) c-.}}} >> |
  << {s1*0\<} {\repeat unfold 4 {\tuplet 3/2 {c,16( f) a-.}}} >> |
  \repeat unfold 4 {\tuplet 3/2 {f( a) c-.}} |
  \repeat unfold 2 {\tuplet 3/2 {e,( g) c-.}}
  \repeat unfold 2 {\tuplet 3/2 {d,( g) b-.}} |
  \repeat unfold 2 {\tuplet 3/2 {g( c) e-.}}
  \repeat unfold 2 {\tuplet 3/2 {d,( a') c-.}} |
  \tuplet 3/2 {<c e,>16 <e g,> <e g,>}
  \once \override Staff.DynamicText.self-alignment-X = #LEFT
  \tuplet 3/2 {<e g,>\semprePiuF <e g,> <e g,>}
  \tuplet 6/4 {\repeat tremolo 6 <e g,>} |
  \repeat unfold 2 {\tuplet 6/4 {\repeat tremolo 6 <f g,>}} |
  <<
    {s1*0\ff}
    \repeat unfold 2
    {
      \repeat unfold 2 {\tuplet 6/4 {\repeat tremolo 6 <e g,>32}} <e g,>8-. <g, e>-.\sf |
    }
  >>
  \repeat unfold 2 {<g e' c'>8-. <g e>\sf} |
  c2(\fp |
  aes4. f8) |
  des8(\< aes'16. f'32) des8-. c-. |
  b8\p r r4 |

  %minore
  \key c \minor
  \grace {s32*3}
  ees,4\p^\sottoVoce r |
  ees4. r8 |
  ees4 ees |
  ees( d8) r |
  f4 r |
  d'8 r r4 |
  bes4 r |
  \dimHairpin
  bes4.(\sf\> aes16 g) |
  f8\p f'16-.( des-.) c8 c |
  f2\f |
  des\sf |
  e4. \afterGrace e8(\trill {d32[ e])} |
  f8 r r4 |
  R2*3 |
  f,4(\f g8 aes) |
  bes4.\sf \afterGrace aes8(\trill {g32[ aes])} |
  g8( des' c bes) |
  aes r r4 |
  r8 b( c d) |
  ees16-. g-. aes-. g-. f-. ees-. d-. c-. |
  b-. c-. d-. c-. b-. g-. c-. g-. |
  f'-. g,-. f'-. g,-. ees'-. g,-. d'-. g,-. |
  c-. c-. bes-. c-. aes-. c-. g-. c-. |
  f,8-.\ff r r16 c'-. bes-. aes-. |
  des8 r r16 bes'16-. c-. des-. |
  bes,8 r r16 c-. c,-. c'-. |
  f,-. f'-. ees-. f-. d-. f-. c-. f-. |
  bes,8-. bes4(\sf c16 d) |
  ees8 r r4 |
  r16 f,-. g-. aes-. bes-. c-. d-. ees-. |
  f8 r r4 |
  r16 g,-. aes-. bes-. c-. d-. ees-. f-. |
  g4( a8 b) |
  c4 c,~\sf |
  c8( aes16 g) f8 r |
  r4 d'~\sf |
  d8 b16( a) g8-. d'-. |
  c8 cis4 g8 |
  fis4~ fis8 g16( a) |
  bes8( c16 d ees8\sf c16 bes) |
  a8( bes16 c d8\sf bes16 a) |
  g8( a16 bes c8\sf a16 g) |
  fis8( g16 a bes c cis d) |
  e8-. r g,4~\sf |
  g8 g-. g-. g-. |
  \dimTextDecresc
  d'2\> |
  d,\p |
  g4 r |
  g r |
  aes r |
  R2*2 |
  <ees c>2\ff |
  \repeat unfold 8 {\tuplet 6/4 {\repeat tremolo 6 <ees c>16}} |
  \tuplet 3/2 {<ees c> <fis a> <fis a>} \tuplet 3/2 {<fis a> <fis a> <fis a>}
  \repeat unfold 3 {\tuplet 6/4 {\repeat tremolo 6 <fis a>}} |
  \repeat unfold 4 {\tuplet 6/4 {\repeat tremolo 6 <f aes>}} |
  \tuplet 3/2 {f <b d> <b d>} \tuplet 3/2 {<b d>\> <b d> <b d>}
  << {s4 | s\p} {\repeat unfold 9 {\tuplet 6/4 {\repeat tremolo 6 <b d>16}}} >> | %Added 'p' to be consistent with violins.
  \repeat unfold 7 {\tuplet 6/4 {\repeat tremolo 6 c}}
  \tuplet 6/4 {\repeat tremolo 6 b} |
  \repeat unfold 2 {\tuplet 6/4 {\repeat tremolo 6 <aes f>}} |
  \crescTextCresc
  \tuplet 3/2 {<aes f> <b d> <b d>} \tuplet 3/2 {<b d>\< <b d> <b d>}
  \tuplet 6/4 {\repeat tremolo 6 <b d>} |
  \tuplet 3/2 {<bes d>\> <bes d> <bes d>}
  \repeat unfold 3 {\tuplet 3/2 {r bes bes}} |
  \tuplet 3/2 {r bes\p bes} \tuplet 3/2 {r c c}
  \tuplet 3/2 {bes c bes} \tuplet 3/2 {aes g f} |
  bes4( aes8 g) |
  f2\< |
  \dimHairpin
  aes4(\> bes8 f) |
  g8\! r16. c32-.\f c4 |
  r4 <c c,>8\p <c c,> |
  c8\< c,( ees\sf\> c) |
  \tuplet 6/4 {d16\p g g g g g} \tuplet 3/2 {r g g} \tuplet 3/2 {r g g} |
  \tuplet 6/4 {\repeat tremolo 6 g} \tuplet 3/2 {r g g} \tuplet 3/2 {r g g} |
  \crescHairpin
  <<
    {s2\< | s\> |}
    {
      \tuplet 6/4 {\repeat tremolo 6 g16} \tuplet 3/2 {r g g} \tuplet 3/2 {r g g} |
      \tuplet 6/4 {\repeat tremolo 6 g} \tuplet 3/2 {r g g} \tuplet 3/2 {r fis fis} |
    }
  >>
  g8\! r r4 |
  R2*2 |
  r4 << {s1*0\sf} {\repeat tremolo 8 c32} >> |
  c32\p c c c r c c c r c c c r aes aes aes |
  r aes aes aes r aes aes aes r aes aes aes r aes aes aes |
  \crescTextCresc
  r aes\< aes aes r aes aes aes r aes aes aes r aes aes aes |
  r g\f g g f f f f f f f f ees\p ees ees ees |
  ees\< ees ees ees ees\> ees ees ees r d\p d d r g g g |
  c, c'( ees c ees c ees c) r d( f d f d f d) |
  \repeat unfold 4 {r c( ees c)} |
  \repeat unfold 2 {r g( d' g,)} \repeat unfold 2 {r g( c g)} |
  r g( c g) r g( b g) r g( b g b g b g) |
  << {s32 s\f} {\repeat unfold 4 {r32 aes( c aes)}} >> |
  << {s32 s\sf\>} {\repeat unfold 4 {r32 a( c a)}} >> |
  << {s32\p} {\repeat unfold 2 {r32 g( c g)} \repeat unfold 2 {r g( d' g,)}} >> |
  r g( aes g aes g aes g) aes( g aes g aes g aes g) |
  << {s32 s\<} {\repeat unfold 2 {r32 g( c g)} \repeat unfold 2 {r g( d' g,)}} >> |
  aes8\f r r4 |
  R2*3 |
  r8 aes-.\pp c,-. aes'-. |
  \repeat unfold 2
  {
    c,-. aes'-. c,-. aes'-. |
    des,-. aes'-. des,-. aes'-. |
  }
  r8 aes r g |
  g r r4 |
  R2*3 |
  c4(\pp g8 bes) |
  aes4( g8 f) |
  e4(\< g8 c) |
  c4( bes8 aes) |
  bes( aes g f) |
  c'2(\p\< |
  aes8)\p r r4 |
  g8 r r4 |
  \crescHairpin
  \dimHairpin
  \repeat unfold 2
  {
    << {s4\< s\>} {f2(} >> |
    ees8)\! r r4 |
  }
  \crescTextCresc
  f2~ | f~\< |
  \dimTextDecresc
  f4.\> f8 |
  R2*7 |
  r4 r8 f16\pp f |
  ees8 r <c c'>\f r |
  c4.\fermata
}
