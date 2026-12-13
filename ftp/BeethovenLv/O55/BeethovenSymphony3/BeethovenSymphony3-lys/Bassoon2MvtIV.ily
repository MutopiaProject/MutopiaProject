\version "2.12.2"

\include "defs.ily"

bassoonTwoMvtIV = \relative c
{
  \clef bass
  \key c \minor
  \grace {s16 s}
  \tag #'score \voiceTwo
  R2*6 |
  bes4\ff r |
  bes-. bes-. |
  bes-. bes-.\sf |
  r d'\sf |
  d2\sf\fermata |
  R2*8 |
  r4 ees,8\p r |
  r4 bes'8 r |
  r4 bes,8 r |
  r4 ees8 r |
  r8 ees r d |
  r ees r e |
  f-. d-. ees-. a,-. |
  bes4-. r |
  R2 |
  bes,8-.\ff bes-. bes-. r |
  R2 |
  bes4.\fermata\p r8 |
  R2*5 |
  bes8-.\ff bes-. bes-. r |
  R2 |
  bes4.\fermata\p r8 |
  r4 g''8 r |
  r4 aes8 r |
  r8 bes r bes |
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

  r8_\mDolce |
  ees2 |
  bes' |
  bes, |
  ees |
  \override DynamicTextSpanner #'dash-period = #-1.0
  \crescTextCresc
  ees4-.(\< d-.) |
  ees4.\sf e8-. |
  \dimTextDecresc
  f-.\> d-. ees-. a,-. |
  bes4\p r |
  r8 g'-.\f g-. g-. |
  r aes-. aes-. aes-. |
  r aes-. aes-. aes-. |
  r g-. g-. g-. |
  g g aes aes |
  g\sf g g bes |
  aes aes g ges |
  g bes bes r |
  R2 |
  bes,8-.\f bes-. bes-. r |
  R2 |
  bes4.\fermata\p r8 |
  g2 |
  aes |
  bes4 bes |
  ees,8 r r4 |
  bes'16\f a bes c d ees f e |
  f g aes g f ees d c |
  bes8 aes'16( g f ees d ees) |
  bes4.\fermata\f r8 |
  r8 g-. g-. g-. |
  r aes aes aes |
  bes bes' aes aes |
  g r r4 |
  R2*4 |
  r4 r8 fis |
  g\f g fis fis |
  g g fis fis |
  g4-.\ff g,-. |
  g-. r |
  R2*30 |
  g'2\f |
  c4 c, |
  \repeat unfold 2
  {
    c4. c8 |
    \repeat tremolo 4 c8 |
  }
  c8 r c'4~\sf |
  c f, |
  R2*4 |
  r4 aes |
  ees2 |
  bes' |
  f4. f8 |
  f8 r r4 |
  R2*2 |
  d2\f |
  g8-. g,-. r4 |
  R2*2 |
  d'2\f |
  aes~\ff
  aes |
  g~ |
  g |
  fis4\p r |
  R2*23 |
  \repeat unfold 3 {r4 \times 2/3 {a8\sf a a} |}
  r4 \times 2/3 {g8 g g} |
  r4 \times 2/3 {fis8 fis fis} |
  r4 \times 2/3 {g8 g g} |
  a8 r a r |
  d r r4 |
  c'2\ff |
  b4 d( |
  d) a |
  d,8 r r4 |
  \repeat unfold 2
  {
    \once \override Staff.DynamicText #'self-alignment-X = #LEFT
    d'4-.\sempreF d8.-. d16-. |
    d4-. d8.-. d16-. |
    d8.-. c16-. bes8.-. a16-. |
    bes8.-. c16-. bes8.-. a16-. |
    \acciaccatura a8 g8.-. fis16-. g8.-. bes16-. |
    a8.-. bes16-. c8.-. a16-. |
    fis8.-. g16-. a8.-. fis16-. |
  }
  \alternative
  {
    {
      g16( d e fis g a bes c) |
    }
    {
      g8 r r4 |
    }
  }
  c2\sf |
  g'\sf |
  g,\sf |
  c\sf |
  c4-. c8.-. c16-. |
  a4-. a8.-. a16-. |
  fis8.-. g16-. a8.-. fis16-. |
  g,8 r r4 |
  c'2\sf |
  g'\sf |
  g,\sf |
  c\sf |
  c4-. c8.-. c16-. |
  a4-. a8.-. a16-. |
  fis8.-. g16-. a8.-. fis16-. |
  g8. g16 c8.\sf c16 |
  c4 c8. c16 |
  a4 a8. a16 |
  \repeat unfold 2
  {
    fis8. g16 a8. fis16 |
    g8. a16 bes8. g16 |
  }
  fis8. g16 a8. fis16 |
  g8 d-. d-. d-. |
  \repeat unfold 3 {d8 d d d |}
  g4 r |
  g, r |
  R2*58 |
  r4 ees~\ff |
  ees2 |
  bes' |
  bes, |
  ees4. c'8-. |
  d-. ees-. f-. d-. |
  ees4. g8-. |
  g-. a-. b-. g-. |
  c-. d-. ees-. c,-. |
  f f g g |
  aes bes c aes |
  ees ees e e |
  f g ges d |
  ees des c ces |
  bes4 r |
  R2 |
  aes'2\sf |
  d4-. d,-. |
  r8 g-. c-. c,-. |
  r8 f-. bes-. bes,-. |
  r8 bes'( a aes |
  g ges) f4( |
  ees8) ees( d des |
  c ces) bes-. bes-. |
  \repeat unfold 8 {bes'8 bes,} |
  \repeat unfold 4 {bes'8 ces} |
  bes4 r |
  R2 |
  r4 bes~\sf |
  bes d~\sf |
  d4.\fermata
  
  %poco andante
  r8 |
  ees,4(\p g8.. bes32) |
  bes4.( aes16 g) |
  f4( b8..\sf c32) |
  c4.( bes16 aes) |
  g4(\< d'8.. ees32) |
  \dimHairpin
  ees4.\sf\> des8 |
  c8(\p d ees c) |
  bes( bes, bes') r |
  R2*16 |
  r16 bes,-.\p \repeat unfold 3 {f'-. bes,-.} |
  f'8 r r4 |
  r16 bes,-. \repeat unfold 3 {f'-. bes,-.} |
  R2 |
  \crescTextCresc
  r16 ees\< g ees r4 |
  r16 c f c r4 |
  \crescHairpin
  ees4(\p\< d8.\> f16) |
  ees8\! r r ees\ff |
  g4.\sf ees8 |
  d4.\sf f8 |
  aes4.\sf f8 |
  ees4.\sf g8 |
  bes4-. bes-. |
  bes4.\sf g8 |
  bes16( aes) f8-. aes16( g) ees8-. |
  g4( f8) \times 2/3 {bes,16-. bes-. a-.} |
  \times 2/3 {bes-. bes-. a-.} \times 2/3 {bes-. bes-. c-.}
    \times 2/3 {d-. d-. ees-.} \times 2/3 {f-. f-. g-.} |
  aes8-. aes-. aes-. \times 2/3 {bes,16-. bes-. a-.} |
  \times 2/3 {bes-. bes-. c-.} \times 2/3 {d-. d-. ees-.}
    \times 2/3 {f-. f-. g-.} \times 2/3 {aes-. aes-. g-.} |
  aes4.( a8) |
  bes4.\sf g8 |
  f4.\sf c'8 |
  ees,4(\sf g8. f16) |
  ees8 r g4(\p |
  bes ees) |
  \crescTextCresc
  bes2~\< |
  bes8 bes, bes bes |
  ees16\p ees ees ees ees( g) g-. g-. |
  g( bes) bes-. bes-. bes( ees) ees-. ees-. |
  bes2\< |
  ees,8\~ r r4 |
  R2*10 |
  ces4-.\f ces-. |
  c2 |
  \once \override Staff.DynamicText #'self-alignment-X = #LEFT
  cis4-.\semprePiuF cis-. |
  d2 |
  d4.\ff bes16 g |
  d'4 d |
  g,8 r r4 |
  R2*10 |

  %presto
  g'2~\ff |
  g16 f-. ees-. d-. ees-. d-. c-. bes-. |
  c bes' a g aes g f ees |
  d ees f ees d bes c d |
  ees8 r16 g, ees'8.(\sf g,16) |
  bes8[ r16 bes16] f'8.(\sf bes,16) |
  \repeat tremolo 4 g16 ees'8.(\sf g,16) |
  \repeat tremolo 4 bes16 f'8.(\sf bes,16) |
  ees16( g,) g-. g-. ees'16(\sf g,) g-. g-. |
  \repeat tremolo 4 bes16 f'16(\sf bes,) bes-. bes-. |
  ees( g) g-. g-. bes8.(\sf g16) |
  \repeat tremolo 4 aes16 bes8.(\sf aes16) |
  \repeat tremolo 4 g16 bes(\sf g) g-. g-. |
  \repeat tremolo 4 aes16 bes(\sf aes) aes-. aes-. |
  <<
    \repeat unfold 4 {s4\sf}
    \repeat unfold 2
    {
      \repeat tremolo 4 g16 \repeat tremolo 4 aes16 |
    }
  >>
  g16 ees f g aes\sf g aes a |
  bes\sf a bes b c\sf bes c d |
  ees8 c, r aes |
  r f r bes |
  r c\sf r aes |
  r f r bes |
  ees16-. bes-. ees-. bes-. ees-. bes-. g'-.\sf ees-. |
  g-. ees-. g-. ees-. g ees bes\sf g |
  bes g ees'\sf bes ees bes g'\sf ees |
  g ees bes'\sf g bes g ees'\sf bes |
  \once \override Staff.DynamicText #'self-alignment-X = #LEFT
  ees-.\semprePiuF ees-. d-. c-. bes-. aes-. g-. f-. |
  ees-. ees-. d-. c-. bes-. aes-. g-. f-. |
  ees-. ees-. f-. g-. aes-. bes-. c-. d-. |
  ees-. ees-. f-. g-. aes-. bes-. c-. d-. |
  ees4\ff r |
  g, r |
  \repeat unfold 5 {g8 r} r4 |
  ees8 r r4 |
  \repeat unfold 4 {ees8 r} |
  ees16 ees f g aes bes c d |
  ees16 ees, f g aes bes c d |
  ees,8 r r4 |
  ees8 r r4 |
  ees4 r\fermata |
}

