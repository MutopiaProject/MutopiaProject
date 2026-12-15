\version "2.26.0"

\include "defs.ily"

fluteOneMvtII = \relative c''''
{
  \key c \minor
  \clef "treble"
  \partial 8 r8 |
  R2*44 |

  g4(\p\< d8 f\! |
  ees4\> d8 c) |
  b\! r r4 |
  R2*2 |
  r8 g g(\sf c) |
  c\p r r4 |
  R2 |
  \override DynamicTextSpanner.style = #'none
  \crescTextCresc
  f4\< ees32[( d16.) c32( b16.]) |
  c8-.\f c-. r4 |
  \crescHairpin
  r8 g'4(\< f16.\> d32) |
  c8\p r r4 |
  R2*3 |
  d4\f d8.. d32 |
  ees4.(\sf\> d16 c) |
  c4(\p b) |
  c8 r r4 |
  ees4( d8.. c32) |
  c8 r r ees(\sf |
  c) aes16.\f f32 d8-. g-. |
  c,-.\p r ees-. r |
  c-. r r4 |

  %Maggiore
  \key c \major
  R2*2 |
  a'4(\p d) |
  f~ \tuplet 3/2 {f16( e) d-.} \tuplet 3/2 {c-. b-. a-.} |
  a16( g8.) r4 |
  R2 |
  \crescTextCresc
  r4 r16 b(\< c fis,) |
  g4.\ff d'8-.\sf |
  g4. d8-.\sf |
  g8-. d-.\sf g-. d-.\sf |
  g-. r r4 |
  R2 |
  c,2~\p |
  \tuplet 3/2 {c16 c c} \tuplet 3/2 {c c c} \tuplet 3/2 {r c c} \tuplet 3/2 {c c c} |
  \tuplet 3/2 {r c c} \tuplet 3/2 {c c c} \tuplet 3/2 {r c c} \tuplet 3/2 {c c c} |
  \tuplet 3/2 {c-.\p gis'( a)} \tuplet 3/2 {r a( g)} \tuplet 3/2 {r g( f)} \tuplet 3/2 {r f( e)} |
  \tuplet 3/2 {r e( d)} \tuplet 3/2 {r d( cis)} \tuplet 3/2 {r cis( d)} \tuplet 3/2 {r d( c)} |
  b8 r \tuplet 3/2 {c,16-. e-. g-.} \tuplet 3/2 {c-. e-. c-.} |
  g'8 r \tuplet 3/2 {c,,16-. e-. g-.} \tuplet 3/2 {c-. e-. c-.} |
  \tuplet 3/2 {g'16-. fis-. g-.} \tuplet 3/2 {d-. cis-. d-.} \tuplet 3/2 {b16-. ais-. b-.} \tuplet 3/2 {g-. fis-. g-.} |
  f8 r r4 |
  R2 |
  \tuplet 3/2 {r16-. c-. e-.} \tuplet 3/2 {g-. c-. e-.} \tuplet 3/2 {g16-. e-. c-.} \tuplet 3/2 {g-. e-. c-.} |
  f8 r r4 |
  \tuplet 3/2 {a,16-. c-. f-.} \tuplet 3/2 {a-. c-. f-.} a8-. r |
  \tuplet 3/2 {r16 e,-. g-.} \tuplet 3/2 {c-. e-. g-.} \tuplet 3/2 {r d,-. g-.} \tuplet 3/2 {b-. d-. g-.} |
  \tuplet 3/2 {r16 g,-. c-.} \tuplet 3/2 {e-. g-. gis-.} a16( f e d) |
  c8\f
  \once \override Staff.DynamicText.self-alignment-X = #LEFT
  e4(\semprePiuF g8) |
  g4. f16.( d32) |
  c4.\ff e8-.\sf |
  c4. e8-.\sf |
  c-. e-.\sf c-. e-.\sf |
  c-. r r4 |
  R2*3 |

  %Minore
  \key c \minor
  \grace {s32*3}
  R2*12 |
  c2\f |
  aes\sf |
  b4.\sf \afterGrace b8(\trill {a16[ b])} |
  c4. c8 |
  c r r4 |
  R2 |
  r8 g( aes c~) |
  c r r4 |
  R2*5 |
  f,4(\ff g8 aes) |
  bes4.\sf aes8 |
  g( des' c bes) |
  aes2~ |
  aes8 d( ees f) |
  g r r4 |
  R2*5 |
  r16 aes,-. bes-. c-. d-. ees-. f-. g-. |
  aes8 r r4 |
  r16 b,-. a-. b-. c-. d-. ees-. f-. |
  g8 g4 g16( cis,) |
  d8 r d4 |
  ees2 |
  d |
  c~ |
  c8 bes bes( g') |
  g8-. r r4 |
  R2*2 |
  r4 fis,(\p |
  g8) r r4 |
  R2*11 |
  d'2~\ff |
  d4 \tuplet 3/2 {d,16-. f-. aes-.} \tuplet 3/2 {b-. d-. f-.} |
  \dimTextDecresc
  << {s8 s\>} {\tuplet 3/2 {\repeat tremolo 6 aes16}} >> \tuplet 3/2 {aes16 aes aes} \tuplet 3/2 {g g g} |
  \tuplet 3/2 {r fis\p fis} \tuplet 3/2 {r g g} \tuplet 3/2 {r aes aes} \tuplet 3/2 {r g g} |
  \tuplet 3/2 {r f f} \tuplet 3/2 {r ees ees} \tuplet 3/2 {r d d} \tuplet 3/2 {r c c} |
  \tuplet 3/2 {r b b} \tuplet 3/2 {r aes aes} \tuplet 3/2 {r g g} \tuplet 3/2 {r b-> b} |
  \tuplet 3/2 {r g g} \tuplet 3/2 {r d'-> d} \tuplet 3/2 {r g, g} \tuplet 3/2 {r g'-> g} |
  \tuplet 3/2 {r g, g} \tuplet 3/2 {r aes-> aes} \tuplet 3/2 {r g g} \tuplet 3/2 {r c-> c} |
  \tuplet 3/2 {r g g} \tuplet 3/2 {r ees'-> ees} \tuplet 3/2 {r g, g} \tuplet 3/2 {r g'-> g} |
  \tuplet 3/2 {r g, g} \tuplet 3/2 {r aes-> aes} \tuplet 3/2 {r g g} \tuplet 3/2 {r c-> c} |
  \tuplet 3/2 {r g g} \tuplet 3/2 {r ees'-> ees} \tuplet 3/2 {r g, g} \tuplet 3/2 {r g'-> g} |
  \tuplet 3/2 {r f, f} \tuplet 3/2 {r d'-> d} \tuplet 3/2 {r b b} \tuplet 3/2 {r f'-> f} |
  \tuplet 3/2 {r d\< d} \tuplet 3/2 {r aes' aes} \tuplet 3/2 {r aes aes} \tuplet 3/2 {r aes aes} |
  \tuplet 3/2 {r aes\> aes} \tuplet 3/2 {r f f} \tuplet 3/2 {r ees ees} \tuplet 3/2 {r d d} |
  ees8\p r r4 |
  R2*4 |
  r4 c~\p |
  \dimHairpin
  c8\< c( ees\sf\> c |
  b)\p r r4 |
  R2 |
  \crescHairpin
  g'4(\< d8 f |
  ees4\> d8 c) |
  b8\! r r4 |
  R2*2 |
  \crescTextCresc
  r16 a-.(\< bes-. b-. c-. cis-. d-. e-.) |
  f8\p r r4 |
  R2 |
  f4\< ees32( d16.) c32( b16.) |
  c8-.\f aes-. r4 |
  r8 g'4\p\> f16.(\! d32) |
  c8 r r4 |
  R2*3 |
  d4\f d8.. d32 |
  ees4.(\sf\> d16 c) |
  c4(\p b) |
  c8 fis4(\> g8)\! |
  ees4(\< d8.. c32) |
  c8\f r r4 |
  R2*16 |
  c4.\p\< c8 |
  c-. c-. c-. c-. |
  c-.\p r r4 |
  R2*7 |
  r8 \tuplet 3/2 {r16 aes(\p\< g)} \tuplet 3/2 {f-. d'( c)} \tuplet 3/2 {b-. f'( ees)} |
  \dimTextDecresc
  d16-. c-. b-.\> aes-. g-. f-. ees-. d-. |
  R2*9 |
  r4.\fermata
}
