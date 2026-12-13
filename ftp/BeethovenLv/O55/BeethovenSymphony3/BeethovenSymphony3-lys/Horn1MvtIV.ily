\version "2.12.2"

\include "defs.ily"

hornOneMvtIV = \relative c''
{
  \transposition ees
  \grace {s16 s}
  \tag #'score \voiceOne
  R2*6 |
  d4\ff r |
  d-. d-. |
  d-. d-.\sf |
  r f\sf |
  f2\sf\fermata |

  R2*17 |
  g,8-.\ff g-. g-. r |
  R2 |
  g4.\p\fermata r8 |
  R2*5 |
  g8-.\ff g-. g-. r |
  R2 |
  g4.\p\fermata r8 |
  R2*5 |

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
  r8 |
  c2\p |
  g' |
  g, |
  c |
  \override DynamicTextSpanner #'dash-period = #-1.0
  \crescTextCresc
  c4\< d |
  c4. e8-. |
  \dimTextDecresc
  f-.\> d-. e-. c-. |
  e4( d8) r |
  r8 g,-.\f g-. g-. |
  \repeat unfold 3 { r8 g-. g-. g-. } |
  c c d d |
  c\sf r r e |
  f d e c |
  e4( d8) r |
  R2 |
  d8-.\f d-. d-. r |
  R2 |
  d4.\p\fermata r8 |
  c2 |
  d |
  e8 c d d |
  c r r4 |
  r8 g'-.\f g-. g-. |
  g-. g-. g-. r |
  r g g g |
  g4.\f\fermata r8 |
  r c,-. c-. c-. |
  r d d d |
  e e d d |
  c r r4 |
  R2*7 |
  e4-.\ff e-. |
  e-. r |
  R2*39 |
  r4 g~\sf |
  g c, |
  R2*2 |
  c2 |
  g'4 g, |
  R2*108 |
  \transposition f
  c2\p^\markup{\bold {in F}} |
  g' |
  g, |
  c4 r |
  \transposition ees
  R2*68 |
  d2~^\markup{\bold {in E\flat}} |
  d~ |
  d4 r |
  R2 |
  r4 g,~\sf |
  g d'~\sf |
  d4.\fermata r8 |

  %poco andante
  R2*6 |
  r4 r8 c8(\p |
  e4 d8) r |
  r4 ees8..( d32) |
  d4 r |
  r4 f8..(\sf e32) |
  e4 r |
  \dimHairpin
  r4 g\< |
  g4.\sf\> g8( |
  f)\p f( e) e |
  \crescHairpin
  << {e4( d8)} {s8\< s\> s\!} >> r8 |
  g,2~\p | g4 g8.. g32 |
  g2~ | g4 g8.. g32 |
  \crescTextCresc
  c2\< |
  d2 |
  \crescHairpin
  e4(\p\< d)_\> |
  \crescTextCresc
  e8\! g,[\< g g] |
  g2~\p |
  g16 g'-. g-. g-. g-. g-. g-. g-. |
  g,2~ |
  g16 g'-. g-. g-. g-. g-. g-. g-. |
  g8 r r16 e\< g e |
  r4 r16 e g e |
  \crescHairpin
  e4(\p\< g8. f16) |
  e8\! r r c8\ff |
  e4.\sf c8 |
  b4.\sf d8 |
  f4.\sf d8 |
  c4.\sf e8 |
  g4-. g-. |
  g4.\sf e8 |
  g16( f) d8-. f16( e) c8-. |
  e4( d8) g,16( fis) |
  g16-. a-. b-. c-. d-. e-. f-. e-. |
  f8-. f-. f-. g,16( fis) |
  g16-. a-. b-. c-. d-. e-. f-. e-. |
  f4.( fis8) |
  g4.\sf e8 |
  d4.\sf a'8 |
  c,4(\sf e8. d16) |
  c8 r r4 |
  r8 g'4\p e16 c |
  \crescTextCresc
  g2(\< |
  d') |
  c4\p r |
  \times 2/3 {r16 g' g}
    \times 2/3 {g g g}
    \times 2/3 {g( e) e-.}
    \times 2/3 {e( c) c-.} |
  c2\< |
  c2~ | c~\p | c~ | c~ |
  c8 c-. c-. c-. |
  c r r4 |
  R2 |
  c4-. c-. |
  c2 |
  c4-.\< c-. |
  c2 |
  c4-.\f c-. |
  c2 |
  R2*2 |
  e2\ff |
  R2*12 |

  %presto
  e2~\ff |
  e8 r e r |
  R2*2 |
  r8 r16 c16 e8.(\sf c16) |
  d8 r16 d f8.(\sf d16) |
  \repeat tremolo 4 c16 e8.(\sf c16) |
  \repeat tremolo 4 d16 f8.(\sf d16) |
  \repeat tremolo 4 c16 e16(\sf c) c-. c-. |
  d d d d f(\sf d) d-. d-. |
  g2\sf |
  g2\sf |
  \repeat tremolo 8 g16 |
  \repeat tremolo 8 g16\sf |
  \repeat tremolo 8 g16\sf |
  \repeat tremolo 8 g16\sf |
  g8 r c,\sf r |
  c\sf r c\sf r |
  c r c r |
  r4 g8 g |
  c\sf r c\sf r |
  r4 g8 g |
  c8 r r e16-.\sf c-. |
  e-. c-. r8 r g'16-.\sf e-. |
  g e c\sf g c g e'\sf c |
  e c g'\sf e g e g\sf e |
  \once \override Staff.DynamicText #'self-alignment-X = #LEFT
  e2\semprePiuF |
  e2 |
  \repeat tremolo 4 e8 |
  \repeat tremolo 4 e8 |
  e4\ff r |
  e r |
  e8 r e r |
  e8 r e r |
  e8 r r4 |
  e8 r r4 |
  c8 r c r |
  c8 r c r |
  c2~ |
  c16 c c c \repeat tremolo 4 c16 |
  c8 r r4 |
  c8 r r4 |
  c4 r\fermata |
}

