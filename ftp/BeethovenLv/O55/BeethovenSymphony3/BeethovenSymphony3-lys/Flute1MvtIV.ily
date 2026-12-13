\version "2.12.2"

\include "defs.ily"

fluteOneMvtIV = \relative c'''
{
  \key c \minor
  \grace {s16 s}
  \tag #'score \voiceOne
  R2*6 |
  d4\ff r |
  f-. f-. |
  f-. f-.\sf |
  r f\sf |
  d2\sf\fermata | %Changed ff to sf for consistency. (Why was ff marked here?)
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
  bes'8-.\ff bes-. bes-. r |
  R2 |
  bes4.\p\fermata r8 |
  R2*5 |
  bes8-.\ff bes-. bes-. r |
  R2 |
  bes4.\p\fermata r8 |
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
  bes'2~\p | bes~ | bes~ | bes |
  \override DynamicTextSpanner #'dash-period = #-1.0
  \crescTextCresc
  bes8(\< ees) bes( f') |
  bes,(\sf ees) r4 |
  R2 |
  r8 c(\p f,) r |
  r8 ees'-.\f ees-. ees-. |
  r d-. d-. d-. |
  r f-. f-. f-. |
  r ees-. ees-. ees-. |
  ees ees f f |
  ees\sf ees e c |
  c f bes, ees |
  ees ees d r |
  R2*3 |
  r4.\fermata r8 |
  R2*4 |
  r8 bes-.\f bes-. bes-. |
  bes bes bes r |
  r bes bes bes |
  d4.\f\fermata r8 |
  r8 ees-. ees-. ees-. |
  r f f f |
  g g f f |
  ees r r4 |
  R2*2 |
  des4.(\sf bes8) |
  a-.\< ees'-. f-. b,-. |
  c c\< c c |
  b\f b c c |
  b b c c |
  b4-.\ff g'-. |
  g-. r |
  R2*28 |
  c,2\< |
  g'2~\f |
  g4 c, |
  c c |
  \repeat unfold 2
  {
    c4. c8 |
    \repeat tremolo 4 c8 |
  }
  c8 r r4 |
  R2*5 |
  c2( |
  bes4. c8) |
  des2 |
  c4. d16 c |
  b8 r r4 |
  R2*3 |
  bes2\f |
  e8-. e,-. r4 |
  R2 |
  d'2\f |
  r4 f8-.\ff f,-. |
  f' f, f' f, |
  f' f, r4 |
  f'8 f, f' f, |
  fis'4.(\p d8) |
  cis4.( e8) |
  g4.( e8) |
  d4.( fis8) |
  a4\< a |
  a4.\sf\> fis8 |
  a16(\p g) e8-. g16( fis) d8-. |
  fis4( e8) d-. |
  fis-. fis-. fis-. d |
  cis-. cis-. cis-. e |
  g g g e |
  d d d fis |
  a\< a a a |
  a a a fis |
  g\p e fis d |
  fis fis e a,,16[ cis] |
  e g cis e g e cis g |
  e fis g e cis e a, cis |
  e g cis e g e cis g |
  e fis g a bes b c cis |
  d cis d cis d cis d cis |
  b a g fis e d cis b |
  a8 r
    \once \override Script #'script-priority = #-100
    e'4^\trill^\markup{\teeny\sharp} |
  d8 r8 r4 |
  r4 \times 2/3 {e'8\sf e e} |
  r4 \times 2/3 {g8\sf g g} |
  r4 \times 2/3 {e8\sf e e} |
  r4 \times 2/3 {e8 e e} |
  r4 \times 2/3 {fis8 fis fis} |
  r4 \times 2/3 {d8 d d} |
  d8 r cis r |
  d r r4 |
  fis2\ff |
  g4 gis( |
  a) cis, |
  d8 r r4 |
  R2*2 |
  fis,16( g a bes c d e fis) |
  g4 r |
  R2*6 |
  fis,16( g a bes c d e fis) |
  g4 r |
  R2*4 |
  c,2\sf |
  g'\sf |
  g,\sf |
  c\sf |
  ees\sf 
  d\sf |
  d4-. d-. |
  d8 r r4 |
  c2\sf |
  g'\sf |
  g,\sf |
  c\sf |
  ees\sf |
  d\sf |
  fis,16( g a bes c d e fis) |
  g4 r |
  ees2\sf |
  d\sf  |
  fis,16( g a bes c d e fis) |
  g8. d16 d8. d16 |
  \repeat unfold 3 {d8. d16 d8. d16} |
  d8-. d-. fis-. d-. |
  \repeat unfold 3 {g8 d fis d} |
  g4 r |
  g, r |
  g8\p r r4 |
  r4 r8 c8(_\mDolce |
  e4. c8) |
  b4.( d8) |
  f4.( d8) |
  c4.( e8) |
  g4-.\< g-. |
  g4.\sf\> e8 |
  g16(\p f) d8-. f16( e) c8-. |
  e4( d8) r |
  R2*8 |
  \crescHairpin
  f,2\p\< |
  bes |
  bes,\> |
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
  ees4. g8-. |
  f-. ees-. d-. f-. |
  ees4. g8-. |
  f-. ees-. d-. aes'-. |
  g-. f-. ees-. g-. |
  f ees des f |
  ees des c ees |
  des c bes des |
  c d ees f |
  ges g aes ees |
  d4 r |
  R2*3 |
  r4 bes8 ees16 ees, |
  r4 aes8 d16 d, |
  R2 |
  r4 r8 d'8 |
  g4 f |
  ees d8-. d-. |
  d f aes aes |
  \repeat unfold 3
  {
    \repeat tremolo 4 aes8 |
  }
  aes2~ |
  aes~ |
  aes4 r |
  R2 |
  r4 f~\sf |
  f aes~\sf |
  aes4.\fermata r8 |

  %poco andante
  R2*20 |
  \crescTextCresc
  r8. d,16\< d8( ees16) r |
  r8. d16 d8( ees16) r |
  \crescHairpin
  r16.\p\< a,32 a16( bes) r16.\> a32 a16( bes)\! |
  r8 bes r4 |
  R2*4 |
  \crescTextCresc
  r4 d16-.\< ees8 ees16-. |
  r4 d16-. ees8 ees16-. |
  \crescHairpin
  ees4(\p\< d8.\> f16)\! |
  ees8 r r4 |
  r8 bes8-.\ff bes4~\sf |
  \repeat unfold 3 {bes8 bes-. bes4~\sf |}
  bes16 ees ees ees r d d d |
  r ees\sf ees ees ees ees e e |
  f f d d ees ees a, a |
  bes ees ees ees d8 r |
  r8 bes-. bes4~\sf |
  bes8 f'-. f4~\sf |
  f8 f f f |
  f4.( fis8) |
  g ees ees4~\sf |
  ees8 ees ees4~\sf |
  \repeat tremolo 4 ees16 r d d d |
  ees8 r r4 |
  R2 |
  \crescTextCresc
  r4 d~\< |
  \times 4/6 {d16-. ees-. f-. ees-. d-. c-. }
    \times 4/6 {bes-. c-. bes-. aes-. g-. f-. } |
  ees8 r r4 |
  R2 |
  r4 d'(\< |
  \times 4/6 {des16( ees) f-. ees-. des-. c-. }
    \times 4/6 {bes-. aes-. g-. f-. ees-. des-. } |
  c8\p r r4 |
  R2*11 |
  \once \override Staff.DynamicText #'self-alignment-X = #LEFT
  fis'4-.\semprePiuF fis-. |
  fis2 |
  g2\ff |
  g4 fis |
  g8 r d16\p d r8 |
  \repeat unfold 2 {ees16 ees r8 fis,16 fis r8 |}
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
  g2~\ff |
  g16 f ees d ees d c bes |
  c bes a g aes g f ees |
  d8 f'16 ees d bes c d |
  ees8 r r4 |
  R2*3 |
  r8. ees16 g8.(\sf ees16) |
  d8 r16 f aes8.(\sf f16) |
  \repeat tremolo 4 ees16 ees8.(\sf g16) |
  aes f f f d8.(\sf f16) |
  \repeat tremolo 4 g16^\staccatoFour ees( g) g-. g-. |
  aes-. f-. f-. f-. d( f) f-. f-. |
  \repeat unfold 2 {g\sf g ees g aes\sf f d f |}
  g ees, f g aes\sf g aes a |
  bes\sf a bes b c\sf b c d |
  ees8 c r aes |
  r f r bes |
  r c\sf r aes |
  r f r bes |
  ees16-. bes,-. ees-. bes-. ees-. bes-. g'-.\sf ees-. |
  g-. ees-. g-. ees-. g ees bes'\sf g |
  bes g ees'\sf bes ees bes g'\sf ees |
  \repeat unfold 2 {g ees g\sf ees} |
  \once \override Staff.DynamicText #'self-alignment-X = #LEFT
  g2\semprePiuF |
  g |
  g |
  g16 ees, f g aes bes c d |
  ees4\ff r |
  ees r |
  \repeat unfold 5 {ees8 r} r4 |
  g8 r r4 |
  \repeat unfold 5 {g8 r} r4 |
  r16 ees, f g aes bes c d |
  ees8 r r4 |
  g8 r r4 |
  ees4 r\fermata |
}

