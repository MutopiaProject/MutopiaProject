\version "2.12.2"

\include "defs.ily"

fluteTwoMvtIV = \relative c'''
{
  \key c \minor
  \grace {s16 s}
  \tag #'score \voiceTwo
  R2*6 |
  bes4\ff r |
  d-. d-. |
  d-. d-.\sf |
  r d\sf |
  aes2\sf\fermata | %Changed ff to sf for consistency. (Why was ff marked here?)
  R2*8 |
  r4 ees8\p r |
  r4 bes'8 r |
  r4 bes,8 r |
  r4 ees8 r |
  r8 ees r d |
  r ees r e |
  f-. d-. ees-. a,-. |
  bes4-. r |
  R2 |
  bes'8-.\ff bes-. bes-. r |
  R2 |
  bes4.\fermata\p r8 |
  R2*5 |
  bes8-.\ff bes-. bes-. r |
  R2 |
  bes4.\fermata\p r8 |
  r4 g8 r |
  r4 aes8 r |
  r bes r bes |
  r4 ees,8 r |
  R2 |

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
  R2*4 |
  \override DynamicTextSpanner #'dash-period = #-1.0
  \crescTextCresc
  ees4(\< f) |
  ees4\sf r |
  R2*2 |
  r8 bes'-.\f bes-. bes-. |
  \repeat unfold 3
  {
    r8 bes-. bes-. bes-. |
  }
  bes bes bes bes |
  bes\sf bes bes bes |
  aes bes g c |
  bes bes bes r |
  R2*3 |
  r4.\fermata r8 |
  R2*4 |
  r8 bes-.\f bes-. bes-. |
  bes bes bes r |
  r8 d,16( ees f g aes g) |
  aes4.\fermata\f r8 |
  r8 bes-. bes-. bes-. |
  r ees ees ees |
  ees ees d d |
  bes r r4 |
  R2*4 |
  r8 g\< a a |
  g\f g a a |
  g g a a |
  g4-.\ff b-. |
  b-. r |
  R2*28 |
  c2\< |
  g'2~\f |
  g4 c, |
  c c |
  \repeat unfold 2
  {
    c4. c8 |
    \repeat tremolo 4 c8 |
  }
  c8 r r4 |
  R2*4 |
  r4 bes~( |
  bes aes |
  g ges8 a) |
  bes2 |
  a4 aes8 aes |
  g r r4 |
  R2*3 |
  bes2\f |
  e8-. e,-. r4 |
  R2 |
  d'2\f |
  r4 d8-.\f d,-. |
  d' d, d' d, |
  d' d, r4 |
  d'8 d, d' d, |
  d'\p r r4 |
  R2*10 |
  r4 r8 a |
  a\< a a a |
  a a a b |
  b\p a a a |
  a a a r |
  R2*8 |
  \repeat unfold 3
  {
    r4 \times 2/3 {cis8\sf cis cis} |
  }
  r4 \times 2/3 {cis8 cis cis} |
  r4 \times 2/3 {d8 d d} |
  r4 \times 2/3 {b8 b b} |
  a8 r a r |
  a r r4 |
  d2\ff |
  d4 d( |
  fis) g, |
  fis16( d e fis g a bes c) |
  \once \override Staff.DynamicText #'self-alignment-X = #LEFT
  d4-.\sempreF d8.-. d16-. |
  d4-. d8.-. d16-. |
  d8.-. c16-. bes8.-. a16-. |
  bes8.-. c16-. bes8.-. a16-. |
  \acciaccatura a8 g8.-. fis16-. g8.-. bes16-. |
  a8.-. bes16-. c8.-. a16-. |
  fis8.-. g16-. a8.-. fis16-. |
  g16( d e fis g a bes c) |
  d4-. d8.-. d16-. |
  d4-. d8.-. d16-. |
  d8.-. c16-. bes8.-. a16-. |
  bes8.-. c16-. bes8.-. a16-. |
  \acciaccatura a8 g8.-. fis16-. g8.-. bes16-. |
  a8.-. bes16-. c8.-. a16-. |
  fis8.-. g16-. a8.-. fis16-. |
  g8 r r4 |
  c2\sf |
  g'\sf |
  g,\sf |
  c\sf |
  c\sf |
  c\sf |
  c4-. c-. |
  bes8 r r4 |
  c2\sf |
  g'\sf |
  g,\sf |
  c\sf |
  c\sf |
  c\sf |
  c,4 c |
  b c'~\sf |
  c2 |
  c\sf |
  c,4 c |
  bes8. d'16 d8. d16 |
  \repeat unfold 6 {d8. d16} |
  d8-. bes-. c-. c-. |
  \repeat unfold 3
  {
    bes bes c c |
  }
  bes4 r |
  g r |
  g8\p r r4 |
  R2*19 |
  bes,2\> |
  ees8\! r r4 |
  R2*14 |
  r8 ees\p g4~\sf |
  g8 ees-. d4~\sf |
  d8-. f-. aes-. f-. |
  ees( g) bes4(-. |
  bes-. bes-.) |
  R2*19 |
  bes2\ff |
  bes |
  ees4. bes8-. |
  aes-. g-. f-. bes-. |
  bes4. bes8-. |
  aes-. g-. f-. f'-. |
  ees-. d-. c-. ees-. |
  des c bes des |
  c bes aes c |
  bes aes g bes |
  aes bes bes bes |
  bes bes ees ees |
  d4 r |
  R2*3 |
  r4 bes8 ees16 ees, |
  r4 aes8 d16 d, |
  R2 |
  r8 a'8 d4~ |
  d8 c4 bes8~ |
  bes( aes) aes aes |
  aes d f f |
  \repeat unfold 3
  {
    \repeat tremolo 4 f8 |
  }
  f8 ees d ees |
  d ees d ees |
  d4 r |
  R2 |
  r4 aes~\sf |
  aes d~\sf |
  d4.\fermata

  %poco andante
  r8 |
  R2*30 |
  \crescHairpin
  g,4(\p\< bes8.\> aes16) |
  g8\! r r4 |
  r8 bes8-.\ff bes4~\sf |
  \repeat unfold 3 {bes8 bes-. bes4~\sf |}
  bes16 bes bes bes r bes bes bes |
  r bes\sf bes bes bes bes bes bes |
  bes bes bes bes bes bes a a |
  bes bes bes bes bes8 r |
  r8 bes-. bes4~\sf |
  bes8 bes-. bes4~\sf |
  bes8 bes bes bes |
  bes bes bes4~ |
  bes8 bes bes4(\sf |
  c8) aes aes4(\sf |
  \repeat tremolo 4 bes16) r16 bes bes bes |
  bes8 r r4 |
  R2*19 |
  \once \override Staff.DynamicText #'self-alignment-X = #LEFT
  cis4-.\semprePiuF cis-. |
  c2 |
  bes\ff |
  a4 a |
  bes8 r r4 |
  R2*10 |

  %presto
  g2~\ff |
  g16 f' ees d ees d c bes |
  c bes a g aes g f ees |
  d8 f16 ees d bes' c d |
  ees8 r r4 |
  R2*3 |
  r8. bes16 bes8.\sf bes16 |
  bes8[ r16 bes] d8.(\sf bes16) |
  \repeat tremolo 4 bes16 bes8.\sf bes16 |
  bes16 bes bes bes bes8.\sf bes16 |
  \repeat unfold 8 { \repeat tremolo 4 bes16 }
  bes16 ees, f g aes\sf g aes c |
  bes\sf a bes b c\sf bes c d |
  ees8 c r aes |
  r f r bes |
  r c\sf r aes |
  r f r bes |
  ees16-. bes,-. ees-. bes-. ees-. bes-. g'-.\sf ees-. |
  g-. ees-. g-. ees-. g ees bes'\sf g |
  bes g ees'\sf bes ees bes g\sf ees |
  \repeat unfold 2 {g ees g\sf ees} |
  \once \override Staff.DynamicText #'self-alignment-X = #LEFT
  ees'2\semprePiuF |
  ees |
  ees |
  ees16 ees, f g aes bes c d |
  ees4\ff r |
  bes r |
  \repeat unfold 5 {bes8 r} r4 |
  ees8 r r4 |
  \repeat unfold 5 {ees8 r} r4 |
  r16 ees, f g aes bes c d |
  bes8 r r4 |
  bes8 r r4 |
  bes4 r\fermata |
}

