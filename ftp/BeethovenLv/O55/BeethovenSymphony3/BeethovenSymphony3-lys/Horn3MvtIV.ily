\version "2.12.2"

\include "defs.ily"

hornThreeMvtIV = \relative c''
{
  \transposition ees
  \grace {s16 s}
  R2*6 |
  g4\ff r |
  g-. g-. |
  g-. g-.\sf |
  r d'\sf |
  d2\sf\fermata |
  R2*17 |
  g,8-.\ff g-. g-. r |
  R2 |
  g4.\p\fermata r8 |
  R2*5 |
  g8-.\ff g-. g-. r |
  R2 |
  g4.\p\fermata r8 |
  R2*5

  \repeat volta 2
  {
    R2*6 |
  }
  \alternative
  {
    { R2*2 | }
    { r4 r8 }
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
    r8 |
    R2*7 |
    r4 r8
  }
  \repeat volta 2
  {
    r8 |
    R2*3 |
    r4.\fermata r8 |
    R2*3 |
    r4 r8
  }
  r8
  R2*4 |
  \override DynamicTextSpanner #'dash-period = #-1.0
  \crescTextCresc
  g4\< g |
  g4.\sf g8-. |
  \dimTextDecresc
  g-.\> g-. c-. c-. |
  c4(\p g8) r |
  r e'-.\f e-. e-. |
  r f-. f-. f-. |
  r d-. d-. d-. |
  r c-. c-. c-. |
  e e d d |
  e\sf r r4 |
  r8 g, c c |
  c4( g8) r |
  R2*3 |
  r4.\fermata r8 |
  R2*4 |
  r8 g-.\f g-. g-. |
  g g g r |
  r g g g |
  g4.\f\fermata r8 |
  r g-. g-. g-. |
  r c c c |
  c c g g |
  e r r4 |
  R2*7 |
  e'4-.\ff e-. |
  e-. r |
  R2*110 |
  e2\f |
  e |
  e4 e |
  e4. r8 |
  R2*4 |
  e2 |
  e |
  e8. e16 e8. e16 |
  e4. r8 |
  R2*11 |
  \repeat unfold 6 {e4 r} |
  e2~\p | \repeat unfold 4 {e~} | e |
  e4\< e |
  \dimHairpin
  e2~\sf\> |
  e8\p e4 e8 |
  e4. r8 |
  R2*10 |
  g,2\p |
  c8 r r4 |
  R2*25 |
  r8 c-.\f e4~\sf |
  e8 c-. g4~ |
  g8 d'-. f-. d-. |
  c-. e-. g4-.( |
  g-. g-.) |
  R2*6 |
  r4 c,~\ff |
  c2 |
  g' |
  g, |
  c4. e8 |
  \repeat tremolo 4 d8 |
  c4. e8 |
  \repeat tremolo 4 e8 |
  e8 c c c |
  \repeat tremolo 4 c8 |
  c8 r r4 |
  R2 |
  r8 g4 g8 |
  g c c c |
  g2 |
  c4 c |
  R2*4 |
  \repeat unfold 8 {g4} |
  \repeat unfold 8 {d'8 g,} |
  f'2~ |
  f~ |
  f4 r |
  R2 |
  r4 d4~\sf |
  d f~\sf |
  f4.\fermata r8 |
  g,4\p g |
  g4. r8 |
  R2*3 |
  r4 r8 c\p |
  c( f e c) |
  g4( g8) r |
  r4 c8..( g32) |
  g4 r |
  r d'8..(\sf c32) |
  c4 r |
  r f8..(\< e32) |
  \dimHairpin
  e4.\sf\> e8~ |
  e\p d~ d c |
  \crescHairpin
  << {s8\< s\> s\!} {c4( g8)} >> r |
  R2*5 |
  c2 |
  c4(\p\< g)\> |
  c8\! r r4 |
  R2 |
  r16 d-.\p \repeat unfold 3 {f-. d-.} |
  R2 |
  r16 d-. \repeat unfold 3 {f-. d-.} |
  \crescTextCresc
  e8 r r16 c\< e c |
  r4 r16 c d c |
  \crescHairpin
  c4(\p\< d)\> |
  c8\! r r4 |
  r8 g-.\ff g4~\sf |
  \repeat unfold 3 {g8 g-. g4~\sf |}
  g16 c c c r d d d |
  r c c c c g g g |
  \repeat tremolo 8 g16 |
  g g g g g8 r |
  r8 g-. g4~\sf |
  g8 g-. g4~\sf |
  g8 g g g~ |
  g g g4~ |
  g8 c c4~\sf |
  c8 c c4~\sf |
  c16 g g g r g g g |
  g8 r r4 |
  R2*6 |
  \crescTextCresc
  e'2(\< |
  f8) r r4 |
  R2*9 |
  ees4-.\f ees-. |
  ees2 |
  R2*15 |

  %presto
  e2~\ff |
  e8 r e r |
  R2*4 |
  r8 r16 g, c8.(\sf g16) |
  r8 r16 g g8.\sf g16 |
  r16 g g g c(\sf g) g-. g-. |
  r16 g g g d'(\sf g,) g-. g-. |
  \repeat tremolo 4 c16 g8.\sf( c16) |
  \repeat tremolo 4 d16 g,8.\sf( d'16) |
  \repeat tremolo 4 c16 e(\sf c) c-. c-. |
  g-. d'-. d-. d-. f(\sf d) d-. d-. |
  \repeat unfold 2 {c\sf c e c g\sf d' f d |}
  c8 r c\sf r |
  c\sf r c\sf r |
  c r c r |
  r4 g8 g |
  c\sf r c r |
  r4 g8 g |
  c r r e16-.\sf c-. |
  e-. c-. r8 r g16-.\sf e-. |
  g e c'\sf g c g e'\sf c |
  \repeat unfold 2 {e c e\sf c} |
  \once \override Staff.DynamicText #'self-alignment-X = #LEFT
  c2\semprePiuF |
  c |
  \repeat tremolo 4 c8 |
  \repeat tremolo 4 c8 |
  c4\ff r |
  c r |
  \repeat unfold 4 {c8 r} |
  \repeat unfold 2 {c8 r r4}
  \repeat unfold 4 {g8 r} |
  c2~ |
  c16 e e e \repeat tremolo 4 e16 |
  \repeat unfold 2 {e8 r r4}
  c4 r \fermata
}

