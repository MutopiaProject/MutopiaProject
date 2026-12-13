\version "2.12.2"

\include "defs.ily"

bassoonTwoMvtIII = \relative c
{
  \key ees \major
  \clef bass
  \partial 4 r4 |
  R2.*30 | 
  \repeat volta 2
  {
    R2.*28 |
    \once \override Staff.DynamicText #'self-alignment-X = #LEFT
    d4-.\semprePP a'-. fis-. |
    bes-. g-. ees-. |
    d-. r r |
    R2.*18
    r4 r aes'-.\p |
    g-. aes-. g-. |
    aes-. g-. bes-. |
    bes r r |
    R2.*8 |
    \override DynamicTextSpanner #'dash-period = #-1.0
    \crescTextCresc
    bes,4-.\< c-. d-. |
    ees\ff g bes |
    ees, g bes |
    ees, ees ees |
    ees ees ees |
    ees( f8 ees d c) |
    bes2. |
    aes'2.\sf |
    g4( bes) g-. |
    f( bes) f-. |
    ees-. g-. bes-. |
    aes2.\sf |
    g4( bes) g-. |
    f4( aes) f-. |
    ees-. aes-. ees-. |
    des2.\sf |
    c4-.( ees-.) c-. |
    ees-. bes-. ees-. |
    aes,-. aes'-. aes,-. |
    g'-. g,-. g'-. |
    aes,-. f'-. aes,-. |
    bes-. g'-. bes,-. | 
    bes'-. bes,-. bes'-. |
    ees, r r |
    R2.*3 |
    r4 g\p g |
    aes aes a |
    bes bes bes |
    bes bes bes |
    ees-.\f g2\sf |
    ees4 bes2\sf |
    g4 ees2\sf |
    bes4 r aes\trill( |
    g) b'-.\p c-. |
    b-. c-. b-. |
    c r r |
    R2. |
    r4 a-.\p bes-. |
    a-. bes-. a-. |
    bes r r |
    R2.*7
    r4 aes-.\p ees-. |
    aes-. g-. aes-. |
    g-. r r |
    aes4 r r |
    f r r |
    bes r r | 
    g r r |
    c r r |
    aes r r |
    bes r r |
    ees,4\p r r |
    ees r r |
    aes, r r |
    f' r r |
    bes,\< r r |
    g' r r |
    c, g aes |
    f4 cis' d |
    bes\ff f' d |
    bes d' bes |
    bes, f'' d |
    bes c d |  
  }
  \alternative
  { 
    {
      ees\f r r |
      bes,\f r r |
      bes\f r r |
      R2.*1 |
    }
    {
      ees'4\f r r |
      bes,\f r r |
      ees\f bes' g |
      ees r
    }
  }

  %trio
  r4 |
  R2.*14 |
  r4 c'\p bes |
  ees, r r |
  R2.*16 | 
  \repeat volta 2
  {
    R2. |
    r4 r g\f |
    ees'( c bes |
    aes-.) r r |
    R2. |
    r4 r e |
    c'( aes g |
    f-.) r r |
    R2.*48 |
  }
  \alternative
  {
    { R2.*6 |}
    { R2.*1 |}  
  }
  R2.*61
  \once \override Staff.DynamicText #'self-alignment-X = #LEFT
  d4-.\semprePP a'-. fis-. |
  bes-. g-. ees-. |
  d-. r r |
  R2.*18
  r4 r aes'-.\p |
  g-. aes-. g-. |
  aes-. g-. bes-. |
  bes-. r r |
  R2.*8
  bes,4-.\< c-. d-. |
  ees\ff g bes |
  ees, g bes |
  ees, ees ees |
  ees ees ees |
  ees( f8 ees d c) |
  bes2. |
  aes'2.\sf |
  g4( bes) g-. |
  f( bes) f-. |
  ees-. g-. bes-. |
  aes2.\sf |
  g4( bes) g-. |
  f( aes) f-. |
  ees-. aes-. ees-. |
  des2.\sf |
  c4( ees) c-. |
  ees-. bes-. ees-. |
  aes,-. aes'-. aes,-. |
  g' g, g' |
  aes, f' aes, |
  bes g' bes, |
  bes' bes, bes' |
  ees, r r |
  R2.*3
  r4 g-.\p g-. |
  aes-. aes-. a-. |
  bes-. bes-. bes-. |
  bes-. bes-. bes-. |

  %alla breve
  ees4-.\f r g2-.\ff |
  ees-. bes-. |
  g-. ees-. |
  bes-. aes-. |

  %3/4
  g4 b'-.\p c-. |
  b-. c-. b-. |
  c-. r r |
  R2.*1
  r4 a-.\p bes-. |
  a-. bes-. a-. |
  bes-. r r |
  R2.*7
  r4 aes-. ees-. |
  aes-. g-. aes-. |
  g-. r r |
  aes r r |
  f r r |
  bes r r |
  g r r |
  c r r |
  aes r r |
  bes r r |
  ees,\p r r |
  ees r r |
  aes, r r |
  f' r r |
  bes,\< r r |
  g' r r |
  c,-. g-. aes-. |
  f-. cis'-. d-. |
  bes\ff f' d |
  bes d' bes
  bes,4 f'' d |
  bes c d |
  ees\f r r |
  bes,\f r r |

  %coda
  R2.*5
  r4 f'\pp f |
  \crescHairpin
  f2.~\< |
  f\> |
  ees4\! r r |
  R2.*3
  \crescTextCresc
  r4 bes\< ees |
  bes ees bes |
  ees\f bes ees |
  bes ees bes |
  ees\ff r r |
  bes\ff r r |
  ees\ff r r |
  R2. |
}

