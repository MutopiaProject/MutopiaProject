\version "2.12.2"

\include "defs.ily"

oboeTwoMvtIV = \relative c''
{
  \key c \minor
  \grace {s16 s}
  \tag #'score \voiceTwo
  R2*6 |
  f4\ff r |
  f-. f-. |
  f-. f-.\sf |
  r f\sf |
  d2\sf\fermata |
  R2*17 |
  bes8-.\ff bes-. bes-. r |
  R2 |
  bes4.\p\fermata r8 |
  R2*5 |
  bes8-.\ff bes-. bes-. r |
  R2 |
  bes4.\p\fermata r8 |
  R2*5 |
  \repeat volta 2
  {
    R2*6
  }
  \alternative
  {
    {R2*2 |}
    {r4 r8}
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
  R2*4 |
  \override DynamicTextSpanner #'dash-period = #-1.0
  \crescTextCresc
  g'4-.(\< aes-.) |
  g4.\sf c,8~ |
  \dimTextDecresc
  c8\> f-. bes, ees-. |
  ees4( d8) r |
  r8 ees-.\f ees-. ees-. |
  r d-. d-. d-. |
  r f-. f-. f-. |
  r ees-. ees-. ees-. |
  ees ees f f |
  ees\sf ees e c |
  c f ees ees |
  ees ees d r |
  R2*3 |
  r4.\fermata r8 |
  R2*2 |
  r8 bes4( d8 |
  ees8) r r4 |
  r8 bes-.\f bes-. bes-. |
  bes bes bes r |
  r bes bes bes |
  d4.\f\fermata r8 |
  r8 ees-. ees-. ees-. |
  r ees ees ees |
  ees ees d d |
  ees r r4 |
  R2*4 |
  r8 c\< c a |
  g\f b c c |
  b b c c |
  b4-.\ff g'-. |
  b,-. r |
  R2*26 |
  c2\< |
  f2 |
  R2*2 |
  g,2\f |
  c4 c |
  \repeat unfold 2
  {
    c4. c8 |
    \repeat tremolo 4 c8 |
  }
  c8 r r4 |
  r4 f~\sf |
  f bes, |
  R2*6 |
  f'2\sf |
  bes4 b,-. |
  R2*4 |
  a2\f |
  d8-. d,-. r4 |
  d'2\f |
  d8-.\ff d,-. r4 |
  d'8 d, d' d, |
  d' d, r4 |
  d'8 d, d' d, |
  d'4\p r |
  R2*7 |
  fis8-.\p fis-. fis-. fis-. |
  g8-. g-. g-. g-. |
  g8-. g-. g-. g-. |
  fis fis fis fis |
  d\< d e e |
  d fis fis fis |
  g e d d |
  d d cis r |
  R2*8 |
  r4 \times 2/3 {cis8\sf cis cis} |
  r4 \times 2/3 {e8\sf e e} |
  r4 \times 2/3 {cis8\sf cis cis} |
  r4 \times 2/3 {cis8 cis cis} |
  r4 \times 2/3 {d8 d d} |
  r4 \times 2/3 {d8 d d} |
  d8 r cis r |
  d r r4 |
  d2\ff |
  d4 f( |
  fis) g |
  fis16 r r8 r4 |
  R2*28 |
  c4-. c8.-. c16-. |
  a4-. a8.-. a16-. |
  fis8.-. g16-. a8.-. fis16-. |
  g8. g16 c8.\sf c16 |
  c8. c16 c8. c16 |
  a8. a16 a8. a16 |
  \repeat unfold 2
  {
    fis8. g16 a8. fis16 |
    g8. a16 bes8. g16 |
  }
  fis8. g16 a8. fis16 |
  g8-. d'-. d-. d-. |
  \repeat unfold 12 d |
  d4 r |
  g r |
  g,8\p r r4 |
  R2*57 |
  r4 ees'4~\ff |
  ees2 |
  bes' |
  bes, |
  ees4. g8 |
  f-. ees-. d-. f-. |
  ees4. g8-. |
  f-. ees-. d-. f-. |
  ees-. d-. c-. ees-. |
  des c bes d |
  c bes aes c |
  bes aes g bes |
  aes bes bes bes |
  bes ees ees ees |
  d4 r |
  R2*2 |
  d2\sf |
  g8-. g,-. r c-. |
  f-. f,-. r d'-. |
  g-. g,-. r f'~ |
  f8( ees4 d8~) |
  d8( c4 bes8~) |
  bes( aes) aes-. aes-. |
  aes d d f |
  f aes aes aes |
  \repeat unfold 2 {\repeat tremolo 4 aes8 |}
  d,8 ees d ees |
  d ees d ees |
  d4 r |
  R2 |
  r4 d~\sf |
  d f~\sf |
  f4.\fermata

  %poco andante
  r8 |
  R2*22 |
  \crescHairpin
  \dimHairpin
  ees4(\< d8.\> f16) |
  ees8\! r r4 |
  R2*4 |
  \crescTextCresc
  r4 d16-.\< ees8 ees16-. |
  r4 d16-. ees8 ees16-. |
  \crescHairpin
  ees4\p(\< d8.\> f16) |
  \crescTextCresc
  \dimTextDecresc
  ees8\! r r4 |
  r8 bes-.\ff bes4~\sf |
  bes8 bes-. bes4~\sf |
  bes8 bes-. bes4~\sf |
  bes8 bes-. bes4~\sf |
  bes16 ees ees ees r d d d |
  r ees\sf ees ees ees ees e e |
  f f d d ees ees a, a |
  bes ees ees ees d8 r |
  r8 bes-. bes4~\sf |
  bes8 bes-. bes4~\sf |
  bes8 bes bes bes |
  bes bes bes4~ |
  bes8 ees ees4(\sf |
  ees8) ees ees4~\sf |
  \repeat tremolo 4 ees16 r d d d |
  ees8 r r4 |
  R2*15 |
  ees,4-.\< ees-. |
  ees2 |
  ees'4-.\f ees-. |
  ees2 |
  \once \override Staff.DynamicText #'self-alignment-X = #LEFT
  fis4-.\semprePiuF fis-. |
  fis2 |
  d\ff |
  d4 d |
  d8 r r4 |
  R2*10 |

  %Presto
  g2~\ff |
  g16 f ees d ees d c bes |
  c bes' a g aes g f ees |
  d ees f ees d bes c d |
  ees8 r r4 |
  R2*3 |
  r8. g16 g8.\sf g16 |
  aes8 r16 aes aes8.\sf aes16 |
  g g g g ees8.(\sf g16) |
  aes16 f f f d8.(\sf f16) |
  \repeat tremolo 4 g16^\staccatoFour ees(\sf g) g-. g-. |
  aes-. f-. f-. f-. d(\sf f) f-. f-. |
  \repeat unfold 2 {g\sf g ees g aes\sf f d f |}
  g16 ees f g aes\sf g aes a |
  bes\sf a, bes b c\sf bes c d |
  ees8 c r aes |
  r f r bes |
  r c\sf r aes |
  r f r bes |
  ees16-. bes-. ees-. bes-. ees-. bes-. g'-.\sf ees-. |
  g-. ees-. g-. ees-. g ees bes'\sf g |
  bes g ees\sf bes ees bes g'\sf ees |
  g ees g\sf ees g ees g\sf ees |
  \once \override Staff.DynamicText #'self-alignment-X = #LEFT
  ees2\semprePiuF |
  ees |
  ees |
  ees16 ees f g aes bes c d |
  ees,4\ff r |
  ees r |
  \repeat unfold 5 {ees8 r} r4 |
  g8 r r4 |
  \repeat unfold 5 {g8 r} r4 |
  r16 ees f g aes bes c d |
  ees,8 r r4 |
  g8 r r4 |
  ees4 r\fermata |
}

