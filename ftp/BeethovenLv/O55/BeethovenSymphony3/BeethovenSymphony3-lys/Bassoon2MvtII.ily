\version "2.12.2"

\include "defs.ily"

bassoonTwoMvtII = \relative c
{
  \key c \minor
  \clef bass
  \partial 8 r8 |
  R2*8 |
  c2\p |
  c |
  c4 ees8 ees |
  << {s8\< s\>} c'4( >> b8)\! r |
  f4 r |
  b, r |
  \override DynamicTextSpanner #'dash-period = #-1.0
  \dimTextDecresc
  bes8( d\> ees f) |
  ees8\p aes16. aes32 ees8 r | 
  R2*20 |
  ees2\p |
  bes' |
  \crescTextCresc
  c4(\< bes8 aes) |
  g8 r16. e32-.\f e4 |
  r4 f8-.\p( g-.) |
  aes2( |
  g8) r r4 |
  R2 |
  \crescHairpin
  g4\< r |
  \dimHairpin
  g2\> | 
  g8\! r r4 |
  R2*2 |
  r4 c,\sf |
  f\p r |
  des r |
  \crescTextCresc
  b4.\< f'8 |
  ees-.\f f r aes~\p |
  \crescHairpin
  aes8 g4\< g,8\> |
  c\p ees( g b) |
  c( g ees c) |
  b( g c\sf ees) |
  g4( g,8-.) r | 
  f'4\f f8.. f32 |
  fis2\sf\> |
  g4\p g |
  c,8 r r4 |
  c'4( b8.. c32) |
  c8 r r ees,\sf( |
  c8) aes'16.\f f32 d8-. g-. |
  c,-.\p r c-. r |
  c-. r r4 |

  % Maggiore.
  \key c \major
  R2*7 |
  g'4.\ff b8-.\sf |
  g4. b8-.\sf |
  g8-. b-.\sf g-. b-.\sf |
  g8-. r r4 |
  c,8\p r r4 |
  r8 g'-. e-. c-. | 
  \crescTextCresc
  f8\< r c r |
  f r c r |
  f8\p r r4 |
  R2 |
  b4\p( c) |
  b4( c) |
  b8 r r4 |
  R2*3 |
  a,2\< |
  f8 f'4 f8 |
  g4 f |
  e( f16 a g f) |
  e8\f
    \once \override Staff.DynamicText #'self-alignment-X = #LEFT
    c'4\semprePiuF( e8) |
  f4. g,16.( f32) |
  e4.\ff e8-.\sf |
  e4. e8-.\sf |
  e8-. e-.\sf e-. e-.\sf |
  e-. r r4 |
  R2*3 |

  % Minore
  \key c \minor
  \grace {s32*3}
  R2*9
  f'2\f |
  des\sf |
  e4. \afterGrace e8^\trill_( { d32[ e32]) } |
  f8 r r4 | 
  R2*2 |
  c4\f( d8 e) |
  f8 r r4 |
  R2*8 |
  f,2\ff |
  bes,\sf |
  c |
  f8 r r4 |
  r8 bes,4\sf( c16 d) |
  ees8 r ees4~\sf |
  ees4 d~ |
  d8 ees-. f4~\sf |
  f( ees8) r | 
  r4 g'~\sf |
  g16 f ees-. d-. c-. bes-. aes-. g-. |
  f8 r r4 | 
  r16 f'-. f-. ees-. d-. c-. b-. a-. |
  g8 r r16 b-. a-. g-. |
  g8 g~ g g-. |
  d8 r d'4~\sf |
  d c~\sf |
  c bes~\sf |
  bes a~\sf |
  a8 g g g |
  g8 r r4 |
  R2*2 |
  r4 d'4\p( |
  g,8) r r4 | 
  R2*11 |
  d'2~\ff |
  d8 d d d |
  d8 r r4 | 
  R2*4 |
  r8 c16.\p c32 c8 c | 
  r8 c16. c32 c8 c |
  r8 c16. c32 c8 c |
  r8 c16. c32 b8 b |
  r8 b16. b32 b8 b |
  \crescTextCresc
  r8 b16.\< b32 b8 b |
  bes8 d,( ees f) |
  ees8\p aes16. aes32 ees8 r | 
  R2*4 |
  e4\p( f8 g) |
  aes4\< aes,\sf\> |
  g8\p r r4 |
  R2*1 |
  \crescHairpin
  g'4.\<( d'8 |
  c4\> bes8 aes) |
  g8\! r r4 |
  R2*2 |
  r4 c,\sf\> |
  f8\p f16. f32 f8 f |
  R2*1 |
  \crescTextCresc
  r8 d'16.\< d32 d8 f, |
  ees8-.\f f-. r aes~\p |
  aes8 g4\> g8\! |
  c,8 ees( g b) |
  c( g ees c) |
  b( g c ees) |
  g4( g,8) r |
  f'4\f f8.. f32 |
  fis2\sf\> |
  g2\p |
  c,8 g'( ees c) |
  g'4\< g |
  aes8\f r r4 | 
  R2*16 |
  r4\p\< r8 f8 |
  g( f e f) |
  c4\p\< c' |
  r4 aes8\p r |
  r4 g8 r | 
  R2*15 |
  r8 c4\sf\>( g8) |
  g4.\p\fermata
}

