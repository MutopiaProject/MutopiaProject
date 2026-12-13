\version "2.12.2"

\include "defs.ily"

bassoonOneMvtIV = \relative c'
{
  \clef bass
  \key c \minor
  \grace {s16 s}
  \tag #'score \voiceOne
  R2*6 |
  d4\ff r |
  d-. d-. |
  d-. d-.\sf |
  r f\sf |
  f2\sf\fermata |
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
  bes8-.\ff bes-. bes-. r |
  R2 |
  bes4.\fermata\p r8 |
  R2*5 |
  bes8-.\ff bes-. bes-. r |
  R2 |
  bes4.\fermata\p r8 |
  r4 g'8 r |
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

  bes'8(_\mDolce |
  bes4. ees8) |
  f4.( bes,8) |
  bes4.( f'8) |
  g4.( ees8) |
  \override DynamicTextSpanner #'dash-period = #-1.0
  \crescTextCresc
  ees4-.(\< d-.) |
  ees4.\sf e8-. |
  \dimTextDecresc
  f-.\> d-. ees-. a,-. |
  bes4\p r |
  r8 bes-.\f bes-. bes-. |
  r bes-. bes-. bes-. |
  r bes-. bes-. bes-. |
  r bes-. bes-. bes-. |
  bes bes bes bes |
  bes\sf bes bes c |
  c bes bes c |
  bes ees d r |
  R2 |
  bes8-.\f bes-. bes-. r |
  R2 |
  bes4.\fermata\p r8 |
  g2 |
  aes |
  bes4 bes |
  ees,8 r r4 |
  bes16\f a bes c d ees f e |
  f g aes g f ees d c |
  bes8 c'16( bes aes g f g) |
  f4.\fermata\f r8 |
  r8 g-. g-. g-. |
  r aes aes aes |
  bes ees bes bes |
  bes r r4 |
  R2*4 |
  r4 r8 ees |
  d\f d ees ees |
  d d ees ees |
  d4-.\ff g,-. |
  g-. r |
  R2*4 |
  r8 f'\p f f |
  f4( ees8) r |
  R2*15 |
  g,2\p |
  c |
  <<
    {s2 s s\< s}
    \repeat unfold 2
    {
      c,4. c8 |
      \repeat tremolo 4 c8 |
    }
  >>
  c8 r r4 |
  R2*2 |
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
  r4 ees' |
  ees2 |
  des4( f~) |
  f4.( d16 ees) |
  f8 r r4 |
  R2*2 |
  d2\f |
  g8-. g,-. r4 |
  R2*2 |
  d'2\f |
  aes8\ff aes, b' b, |
  d' d, f' f, |
  g g, b' b, |
  d' d, f' f, |
  fis'4\p r |
  R2*23 |
  \repeat unfold 3 {r4 \times 2/3 {a,8\sf a a} |}
  r4 \times 2/3 {g8 g g} |
  r4 \times 2/3 {fis8 fis fis} |
  r4 \times 2/3 {g8 g g} |
  a8 r a r |
  d r r4 |
  d2\ff |
  d4 f( |
  fis) e |
  d16 d,( e fis g a bes c) | %Made slur start on second note like other parts
  \repeat unfold 2
  {
    \once \override Staff.DynamicText #'self-alignment-X = #LEFT
    d4-.\sempreF d8.-. d16-. |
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
  g8 r r4 |
  c2\sf |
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
  g8 d'-. d-. d-. |
  \repeat unfold 3 {d8 d d d |}
  g,4 r |
  g r |
  R2*3 |
  r8
    \once \override Staff.DynamicText #'self-alignment-X = #LEFT
    g(\pDolce b d) |
  f r r4 |
  r8 g,( c e) |
  g r r4 |
  R2*51 |
  r4 ees,~\ff |
  ees2 |
  bes' |
  bes, |
  ees4. c'8-. |
  d-. ees-. f-. d-. |
  ees4. ees8-. |
  b-. c-. d-. b-. |
  ees-. f-. g-. ees,-. |
  aes aes bes bes |
  c des ees c |
  g g g g |
  aes aes bes d |
  ees des c ces |
  bes4 r |
  R2 |
  c2\sf |
  f4-. f,-. |
  r8 bes-. ees-. ees,-. |
  r8 aes-. d-. d,-. |
  R2 |
  r8 c'4 bes8~ |
  bes aes4 g8~ |
  g( f) f-. bes-. |
  \repeat unfold 8 {bes8 bes,} |
  \repeat unfold 4 {d'8 ees} |
  d4 r |
  R2 |
  r4 d~\sf |
  d f~\sf |
  f4.\fermata
  
  %poco andante
  r8 |
  bes,4\p bes |
  bes4.( c8) |
  c4( d8..\sf ees32) |
  ees4. ees8 |
  ees4(\< f8.. g32) |
  \dimHairpin
  g4.\sf\> ees8 |
  ees8(\p f g ees) |
  ees4( d8) r |
  R2*12 |
  r8. d16\< d8( ees16) r |
  r8. d16 d8( ees16) r |
  \crescHairpin
  <<
    {s4\p\< s\>}
    \repeat unfold 2 {r16. a,32 a16( bes)}
  >> |
  r8\! bes r4 |
  r16 f-.\p \repeat unfold 3 {aes-. f-.} |
  aes8 r r4 |
  r16 f-. \repeat unfold 3 {aes-. f-.} |
  R2 |
  \crescTextCresc
  r16 g\< bes g r4 |
  r16 f aes f r4 |
  \crescHairpin
  g4(\p\< bes8.\> aes16) |
  g8\! r r ees\ff |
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
  ees8 r bes'4(\p |
  ees g) |
  \crescTextCresc
  f2~\< |
  f8 bes, bes bes |
  ees16\p g, g g g( bes) bes-. bes-. |
  bes( ees) ees-. ees-. ees( g) g-. g-. |
  f2\< |
  ees8\~ r r4 |
  R2 |
  r16 ees\p ees ees f8->( ees16) r |
  R2 |
  \crescHairpin
  \repeat unfold 2 {r16 ees(\< f\> ees)\!} |
  R2*6 |
  ces4-.\f ces-. |
  c2 |
  \once \override Staff.DynamicText #'self-alignment-X = #LEFT
  cis4-.\semprePiuF cis-. |
  d2 |
  d4.\ff bes16 g |
  d'4 d |
  g,8 r d'16\p d r8 |
  \repeat unfold 2 {ees16 ees r8 fis,16 fis r8 |}
  \crescTextCresc
  f'16\< f r8 b,16 b r8 |
  \dimTextDecresc
  f'16\> f r8 b,16 b r8 |
  d16\p d r8 c16 c r8 |
  ees16 ees r8 fis,16 fis r8 |
  \crescHairpin
  g16\< g r8 d'16 d r8 |
  \dimHairpin
  ees16\> ees r8 fis,16 fis r8\! |
  \dimTextDecresc
  g16\> g r8 g'16 g r8 |
  g16\pp g r8 fis16 fis r8 |

  %presto
  g,2~\ff |
  g16 f-. ees-. d-. ees-. d-. c-. bes-. |
  c bes' a g aes g f ees |
  d ees f ees d bes c d |
  ees8 r16 ees g8.(\sf ees16) |
  f8[ r16 f16] aes8.(\sf f16) |
  \repeat tremolo 4 ees16 g8.(\sf ees16) |
  \repeat tremolo 4 f16 aes8.(\sf f16) |
  g16( ees) ees-. ees-. g16(\sf ees) ees-. ees-. |
  \repeat tremolo 4 f16 g16(\sf f) f-. f-. |
  g( bes) bes-. bes-. ees8.(\sf bes16) |
  \repeat tremolo 4 bes16 f'8.(\sf bes,16) |
  \repeat tremolo 4 bes16 ees(\sf bes) bes-. bes-. |
  \repeat tremolo 4 bes16 f'(\sf bes,) bes-. bes-. |
  <<
    \repeat unfold 4 {s4\sf}
    \repeat unfold 2
    {
      \repeat tremolo 4 bes16 \repeat tremolo 4 bes16 |
    }
  >>
  bes16 ees, f g aes\sf g aes a |
  bes\sf a bes b c\sf bes c d |
  ees8 c r aes |
  r f r bes |
  r c\sf r aes |
  r f r bes |
  ees,16-. bes-. ees-. bes-. ees-. bes-. g'-.\sf ees-. |
  g-. ees-. g-. ees-. g ees bes'\sf g |
  bes g ees\sf bes ees bes g'\sf ees |
  g ees bes'\sf g bes g ees'\sf bes |
  \once \override Staff.DynamicText #'self-alignment-X = #LEFT
  ees-.\semprePiuF ees-. d-. c-. bes-. aes-. g-. f-. |
  ees-. ees-. d-. c-. bes-. aes-. g-. f-. |
  ees-. ees-. f-. g-. aes-. bes-. c-. d-. |
  ees-. ees-. f-. g-. aes-. bes-. c-. d-. |
  ees4\ff r |
  bes r |
  \repeat unfold 5 {bes8 r} r4 |
  ees8 r r4 |
  \repeat unfold 4 {ees8 r} |
  ees16 ees, f g aes bes c d |
  ees16 ees, f g aes bes c d |
  ees8 r r4 |
  ees8 r r4 |
  ees4 r\fermata |
}

