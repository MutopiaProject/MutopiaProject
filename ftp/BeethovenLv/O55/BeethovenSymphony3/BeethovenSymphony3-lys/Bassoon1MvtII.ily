\version "2.12.2"

\include "defs.ily"

bassoonOneMvtII = \relative c'
{
  \key c \minor
  \clef bass
  \partial 8 r8 |
  R2*8 |
  c2\p | c |
  c4 ees8 ees |
  ees8\<( fis\> g)\! r |
  b,4 r |
  b r |
  \override DynamicTextSpanner #'dash-period = #-1.0
  \dimTextDecresc
  bes8( f\> g aes) |
  g8\p c16. c32 bes8 r | 
  R2*8 |
  g2~\p\< |
  \dimHairpin
  g4.(\> fis8 |
  g8)\! r r4 |
  R2*9 |
  ees2\p |
  bes' |
  \crescTextCresc
  ees4(\< d8 c) |
  des8 r16. c32-.\f c4 |
  r4 c8-.\p( c-.) |
  c8-. c( ees-> c |
  g'4)( d8 f |
  ees4 d8 c) |
  \crescHairpin
  b4\< b8( d |
  \dimHairpin
  c4\> bes8 aes) | 
  \crescTextCresc
  g8\! r r ees'(\< |
  d g f ees) |
  \dimTextDecresc
  d4(\> c |
  b4)\< bes\sf | 
  aes\p r |
  des r |
  b4.\< f'8 |
  ees-.\f f r ees~\p |
  \crescHairpin
  \dimHairpin
  ees8 ees8(\< d) d16.(\> b32) |
  c8\p ees,( g b) |
  c( g ees c) |
  b( g c\sf ees) |
  g4( g,8-.) r | 
  d''4\f d8.. d32 |
  ees4.\sf\>( d16 c) |
  c4\p( b) |
  c8 r r4 |
  ees4( d8.. c32) |
  c8 r r ees\sf( |
  c8) aes16.\f f32 d8-. g-. |
  c,-.\p r c-. r |
  c-. r r4 |

  % Maggiore.
  \key c \major
  R2*4 |
  b'4\p( d) |
  \crescTextCresc
  f4.(\< e16 d) |
  d16( c b a) g g( a c) |
  b4.\ff d8-.\sf |
  b4. d8-.\sf |
  b8-. d-.\sf b-. d-.\sf |
  b8-. r r4 |
  bes4\p( g8 e) |
  c8( e g bes) | 
  \crescTextCresc
  a8(\< f e bes') |
  a( f e bes') |
  a8\p r r4 |
  r8 g'8( f d) |
  d4\p( e) |
  d4( e) |
  d8 r r4 |
  g,4.( a16 b) |
  c8 r r4 |
  R2 |
  f,4(\< a) |
  c4~ c16( a f' d) |
  d8( c4 b16 g') | 
  g16( fis g gis a f e d) |
  c8\f
    \once \override Staff.DynamicText #'self-alignment-X = #LEFT
    e4\semprePiuF( g8) |
  g4. f16.( d32) |
  c4.\ff g8-.\sf |
  c4. g8-.\sf |
  c8-. g-.\sf c-. g-.\sf |
  c-. r r4 |
  R2*3 |

  %Minore
  \key c \minor
  \grace {s32*3}
  R2*8 |
  \crescHairpin
  r8 f4\< c8\> |
  f2\f |
  des\sf |
  e4. \afterGrace e8^\trill_( { d32[ e32]) } |
  f8 r r4 | 
  R2*2 |
  c4\f( d8 e) |
  f8 r r4 |
  R2*8 |
  f,4\ff( g8 aes) |
  bes4.\sf aes8 |
  g8( des' c bes) |
  aes8 r r4 |
  r8 bes4\sf( c16 d) |
  ees8 r ees4~\sf |
  ees4 d~ |
  d8 ees-. f4~\sf |
  f( ees8) r | 
  R2 |
  r8 g16-. f-. ees-. d-. c-. bes-. |
  aes8 r r4 | 
  r16 f'-. f-. g-. f-. ees-. d-. c-. |
  b8 r r16 d-. c-. b-. |
  c8 cis~ cis g-. |
  d'8 r d4~\sf |
  ees2 |
  d |
  c~ |
  c8 bes bes cis16( d) |
  e8 r r4 |
  R2*2 |
  r4 d4~\p |
  d8 r r4 | 
  R2*11 |
  f2~\ff | 
  f8 f f f |
  f8 r r4 |
  R2*2 |
  r8 aes,\p( g b->) |
  g8( d'-> g, g'->) |
  g,8( aes-> g c->) |
  g8( ees'-> g, g'->) | 
  g,8( aes-> g c->) |
  g8( ees'-> g, g'->) |
  r8 d16. d32 d8 d |
  \crescTextCresc
  r8 d16.\< d32 d8 d |
  d8 f,( g aes) |
  g8\p c16. c32 bes8 r | 
  R2*4 |
  c4\p( c8 c) |
  c4\< aes\sf\> |
  g8\p r r4 |
  c4( b8 c) |
  \crescHairpin
  b4.(\< f'8 |
  ees4\> d8 c) |
  b8\! r r4 |
  R2*1 |
  \crescTextCresc
  r16 d-.(\< ees-. d-. ees-. e-. f-. fis-.) |
  g4. bes,8 |
  aes8\p c16. c32 c8 c |
  r8 des16. des32 des8 des |
  r8 f16.\< f32 f8 f |
  ees8-.\f c-. r c~\p |
  c8[ ees(\> d]) d16.\![ b32] |
  c8 ees,( g b) |
  c( g ees c) |
  b( g c ees) |
  g4( g,8) r |
  d''4\f d8.. d32 |
  ees4.\sf(\> d16 c) |
  c4\p( b) |
  c8 g'( ees c) |
  ees4(\< d8.. c32) |
  c8\f r r4 | 
  R2*10 |
  r4 c\pp( |
  f,4) r8. f16 |
  g4 r8. g16 |
  c,8 r r4 |
  R2*2 | 
  c'4(\p\< bes8 aes) |
  bes( aes g f) |
  c'4(\p\< ees) |
  r4 des8\p r |
  r4 c8 r | 
  R2*15 |
  r8 ees4\sf(\> c8) |
  c4.\p\fermata
}

