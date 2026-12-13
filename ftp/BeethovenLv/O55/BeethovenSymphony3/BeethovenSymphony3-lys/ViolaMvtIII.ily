\version "2.12.2"

\include "defs.ily"

violaMvtIII = \relative c
{
  \key ees \major
  \clef alto
  ees4-._\mSemprePianissimoStaccato
  \repeat unfold 3 {ees-. ees-. ees-.} |
  ees-. ees-. f-. |
  g-. ees'-. d-. |
  ees-. d-. c-. |
  \repeat unfold 2 {bes-. d-. c-.} |
  bes-. bes-. c-. |
  d-. a-. b-. |
  c-. g-. a-. |
  bes-. f-. g-. |
  ees-. c-. a'-. |
  bes r ees,-._\mSempreStaccato |
  \repeat unfold 3 {ees-. ees-. ees-.} |
  ees ees f |
  g aes d, |
  ees bes' c |
  d f ees |
  d f ees |
  d d ees |
  f c d |
  ees bes c |
  d a bes |
  g g a |
  bes r r |
  R2.*2 |
  \repeat volta 2
  {
    R2. |
    r4 r
      \once \override Staff.DynamicText #'self-alignment-X = #LEFT
      ees-.\semprePP |
    ees-. aes-. ees-. |
    aes-. ees-. aes-. |
    ees aes ees |
    aes f ges |
    ges f aes |
    aes f aes |
    aes g bes |
    bes g bes |
    a a, g |
    f a g |
    f f g |
    a e f |
    g d e |
    f( a) c-. |
    bes( g) bes-. |
    f-. a-. c-. |
    bes2.-> |
    a4( c) a-. |
    g( bes) g-. |
    f( a) f-. |
    c'2.-> |
    bes4( d) bes-. |
    a( c) a-. |
    g( bes) bes-. |
    \once \override Staff.DynamicText #'self-alignment-X = #LEFT
    a-.\semprePP fis-. d'-. |
    d-. bes-. g-. |
    fis-. d'-. d-. |
    d-. d-. g-. |
    fis-. cis'-. d-. |
    a-. bes-. fis-. |
    g-. d-. ees-. |
    d-. ees-. cis-. |
    \repeat unfold 6 {d-. cis-.} |
    d-. d,-.\pp \repeat unfold 10 {d-.} |
    R2.*3 |
    r4 r ees-.\pp |
    \repeat unfold 15 {ees-.} |
    ees-. ees-. f |
    g d d |
    ees d c |
    bes d c |
    bes d c |
    bes d ees |
    f c d |
    ees bes c |
    f a c |
    g g a |
    \override DynamicTextSpanner #'dash-period = #-1.0
    \crescTextCresc
    bes-.\< c-. d-. |
    \crescHairpin
    ees\ff g bes |
    ees, g bes |
    \repeat unfold 6 ees |
    ees4( f8 ees d c) |
    bes2. |
    aes\sf |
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
    g'-. g,-. g'-. |
    aes,-. f'-. aes,-. |
    g'-. bes,-. g'-. |
    bes,-. bes'-. bes,-. |
    ees-. g2-.\sf |
    ees4-. bes2-.\sf |
    g4-. ees2-.\sf |
    bes'4 r aes(\trill |
    g) r r |
    R2. |
    r4 bes\p bes |
    bes bes bes |
    ees4-.\f g2\sf |
    ees4 bes2\sf |
    g4 ees'2\sf |
    bes4 r aes(\trill |
    g) r r |
    R2. |
    r4 g'-.\p aes-. |
    g-. aes-. g-. |
    aes-. r r |
    R2. |
    r4 f-.\p g-. |
    f-. g-. f-. |
    g-. r r |
    R2. |
    r4 f-.\p g-. |
    f-. g-. f-. |
    g-. r r |
    R2. |
    r4 aes,-.\p g-. |
    aes-. g-. aes-. |
    g-. r r |
    aes r r |
    f r r |
    bes r r |
    g r r |
    c r r |
    aes r r |
    bes r r |
    ees-.\p g-. d-. |
    ees-. b-. c-. |
    aes-. aes'-. e-. |
    f-. cis-. d-. |
    \crescTextCresc
    bes-.\< bes'-. fis-. |
    \crescHairpin
    g-. d-. ees-. |
    c-. g-. aes-. |
    f-. cis'-. d-. |
    bes\ff f' d |
    bes d' bes |
    bes, f' d |
    bes c d |
  }
  \alternative
  {
    {
      ees\f r r |
      bes\f r bes |
      bes\f r r |
      R2. |
    }
    {
      ees4\f r r |
      bes\f r r |
      ees\f bes' g |
      ees r
    }
  }

  %trio
  r4 |
  R2.*6 |
  r4 bes\p bes |
  bes r r |
  R2.*6 |
  r4 bes\p bes |
  bes r r |
  R2.*6 |
  r4 bes\p bes |
  bes r r |
  R2.*5 |
  r4 bes\p bes |
  bes r ees,-.\f |
  aes( ees) c'-. |

  \repeat volta 2
  {
    bes( ees,) des' |
    g,( ees) bes'-. |
    aes r c,-. |
    f( c) aes'-. |
    g( c,) bes'-. |
    e,( c) g'-. |
    f r r |
    R2.*10 |
    r4 bes(\p aes |
    c aes g |
    f) r r |
    R2. |
    r4 f'( d |
    bes) r r |
    \crescTextCresc
    r4 f'(\< d |
    \crescHairpin
    bes) r r |
    r bes(\f g |
    ees) r r |
    R2.*5 |
    r4 bes'\p bes |
    bes r r |
    R2.*6 |
    r4 r ees,~\p |
    ees2.~\sf\> |
    ees~( |
    ees2\! f4 |
    ees) r r |
    R2.*3 |
    r4 r ees~\pp |
    ees2.~ |
    ees2 ees4~ |
    ees2.~ |
    ees4 r r |
    R2.*2 |
    R2. |
  }
  \alternative
  {
    {
      R2.*3 |
      r4 bes'\pp bes |
      bes r ees,-.\f |
      aes( ees) c'-. |
    }
    {
      R2. |
    }
  }
  R2.*2 |
  r4 r g-.\pp |
  g-. aes-. g-. |
  aes-. g-. aes-. |
  g-. aes-. g-. |
  aes g f |
  g ees' d |
  ees d c |
  bes\pp_\mSempreStaccato d c |
  bes d c |
  bes bes c |
  d a b |
  c g a |
  bes f g |
  ees c a' |
  bes r ees, |
  ees ees ees |
  ees ees ees |
  ees ees ees |
  ees ees f |
  g aes d, |
  ees bes' c |
  d f ees |
  d f ees |
  d d ees |
  f c d |
  ees bes c |
  d a bes |
  g g a |
  bes r r |
  R2.*3 |
  r4 r ees-. |
  ees-. aes-. ees-. |
  aes ees aes |
  ees aes ees |
  aes f ges |
  ges f aes |
  aes f aes |
  aes g bes |
  bes g bes |
  a a, g |
  f a g |
  f f g |
  a e f |
  g d e |
  f( a) c-. |
  bes( g) bes-. |
  f-. a-. c-. |
  bes2.-> |
  a4( c) a-. |
  g( bes) g-. |
  f( a) f-. |
  c'2.-> |
  bes4( d) bes-. |
  a( c) a-. |
  g( bes) bes-. |
  \once \override Staff.DynamicText #'self-alignment-X = #LEFT
  a-.\semprePP fis-. d'-. |
  d-. bes-. g-. |
  fis-. d'-. d-. |
  d-. d-. g-. |
  fis-. cis'-. d-. |
  a-. bes-. fis-. |
  g-. d-. ees-. |
  d-. ees-. cis-. |
  \repeat unfold 6 {d-. cis-.} |
  d-. d,\pp d |
  \repeat unfold 3 {d d d} |
  R2.*3 |
  r4 r ees-.\pp |
  \repeat unfold 9 ees-. |
  \repeat unfold 6 ees |
  ees ees f |
  g d' d | |
  ees d c |
  bes d c |
  bes d c |
  bes d ees |
  f c d |
  ees bes c |
  f, a bes |
  g g a |
  \crescTextCresc
  bes\< c d |
  \crescHairpin
  ees\ff g bes |
  ees, g bes |
  ees ees ees |
  ees ees ees |
  ees( f8 ees d c) |
  bes2. |
  aes2.\sf |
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
  g' bes, g' |
  bes, bes' bes, |
  ees-. g2\sf |
  ees4-. bes2\sf |
  g4-. ees2\sf |
  bes'4 r aes(\trill |
  g4) r r |
  R2. |
  r4 bes\p bes |
  bes bes bes |

  %alla breve
  ees4\f r g2-.\ff |
  ees-. bes-. |
  g-. ees'-. |
  bes-. aes-. |

  %3/4
  g4-. r r |
  R2. |
  r4 g'-.\p aes-. |
  g-. aes-. g-. |
  aes-. r r |
  \repeat unfold 2
  {
    R2. |
    r4 f-.\p g-. |
    f-. g-. f-. |
    g-. r r |
  }
  R2. |
  r4 aes,-.\p g-. |
  aes-. g-. aes-. |
  g-. r r |
  aes r r |
  f r r |
  bes r r |
  g r r |
  c r r |
  aes r r |
  bes r r |
  ees-.\p g-. d-. |
  ees-. b-. c-. |
  aes-. aes'-. e-. |
  f-. cis-. d-. |
  \crescTextCresc
  bes-. bes'-.\< fis-. |
  \crescHairpin
  g-. d-. ees-. |
  c-. g-. aes-. |
  f-. cis'-. d-. |
  bes\ff f' d |
  bes d' bes |
  bes, f' d |
  bes c d |
  ees\f r r |
  bes\f r r |

  %coda
  R2. |
  r4 f\pp\< f |
  f f f |
  f\> f f |
  ees r\! r |
  r f'\< f |
  f f f |
  f\> f f |
  ees r\! r |
  R2.*3 |
  \crescTextCresc
  r4 bes8\< bes ees ees |
  bes bes ees ees bes bes |
  ees\f ees bes bes ees ees |
  bes bes ees ees bes bes |
  ees4\ff r r |
  bes\ff r r |
  <ees bes ees,>\ff r r |
  R2.^\fermataMarkup |
}

