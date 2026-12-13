\version "2.12.2"

\include "defs.ily"

bassoonOneMvtIII = \relative c'
{
  \key ees \major
  \clef bass
  r4
  R2.*24 |
  ees2.\p |
  d4( f) d-. |
  c( ees) c-. |
  bes r r |
  R2.*2 |

  \repeat volta 2
  {
    R2.*21 |
    c2.-> |
    d4 r r |
    R2.*2 |
    d2.-> |
    \once \override Staff.DynamicText #'self-alignment-X = #LEFT
    d4-.\semprePP d,-. c'-. |
    bes-. g-. ees-. |
    d-. c'-. a-. |
    d-. bes-. ees-. |
    d-. r r |
    R2.*18 |
    r4 r c-.\p |
    bes-. c-. bes-. |
    c-. bes-. d-. |
    ees r r |
    R2.*8 |
    \override DynamicTextSpanner #'dash-period = #-1.0
    \crescTextCresc
    bes4-.\< c-. d-. |
    ees\ff ees ees |
    ees ees ees |
    ees( f8 ees d c) |
    bes2. |
    R2. |
    bes2. |
    aes |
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
    bes-. g'-. bes,-. |
    bes'-. bes,-. bes'-. |
    ees, r r |
    R2.*3 |
    r4 bes'\p bes |
    c c c |
    bes bes bes |
    bes bes bes |
    ees4-.\f g2\sf |
    ees4 bes2\sf |
    g4 ees2\sf |
    bes4 r aes(\trill |
    g) d''-.\p ees-. |
    d-. ees-. d-. |
    ees r r |
    R2. |
    r4 c-.\p d-. |
    c-. d-. c-. |
    d r r |
    R2. |
    r4 aes-.\p ees'-. |
    aes,-. ees'-. aes,-. |
    ees'-. r r |
    R2. |
    r4 aes,-.\p ees'-. |
    aes,-. ees'-. aes,-. |
    ees'-. aes,-.\p ees-. |
    aes-. bes-. c-. |
    bes-. r r |
    aes r r |
    f r r |
    bes r r |
    g r r |
    c r r |
    aes r r |
    bes r r |
    r bes-. b-. |
    c-. d-. ees-. |
    f-. c-. cis-. |
    d-. e-. f-. |
    g\< r r |
    g, r r |
    c, g aes |
    f cis' d |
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
      R2. |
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
  r4 c'\p d |
  ees r r |
  R2.*16 |

  \repeat volta 2
  {
    R2. |
    r4 r ees\f |
    ees( c bes |
    aes-.) r c |
    c2 c4 |
    c2 c4 |
    c( aes g |
    f-.) r
      \once \override Staff.DynamicText #'self-alignment-X = #LEFT
      d'\pDolce |
    f(^\mSempreLegato d c |
    bes d c |
    ees a, c |
    f, ees' d |
    f d c |
    bes d c |
    ees a, c |
    f, ees' d |
    f d c |
    bes) r r |
    R2.*38 |
  }
  \alternative
  {
    {
      R2.*6 |
    }
    {
      R2. |
    }
  }
  R2.*27 |
  ees2.\p |
  d4( f) d-. |
  c( ees) c-. |
  bes r r |
  R2.*23 |
  c2.-> |
  d4 r r |
  R2.*2 |
  d2.-> |
  \once \override Staff.DynamicText #'self-alignment-X = #LEFT
  d4-.\semprePP d,-. c'-. |
  bes-. g-. ees-. |
  d-. c'-. a-. |
  d-. bes-. ees-. |
  d-. r r |
  R2.*18 |
  r4 r c-.\p |
  bes-. c-. bes-. |
  c-. bes-. d-. |
  ees-. r r |
  R2.*8 |
  bes4-.\< c-. d-. |
  ees\ff ees ees |
  ees ees ees |
  ees( f8 ees d c) |
  bes2. |
  R2. |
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
  g' g, g' |
  aes, f' aes, |
  bes g' bes, |
  bes' bes, bes' |
  ees, r r |
  R2.*3 |
  r4 bes'-.\p bes-. |
  c-. c-. c-. |
  bes-. bes-. bes-. |
  bes-. bes-. bes-. |

  %alla breve
  ees4-.\f r g2-.\ff |
  ees-. bes-. |
  g-. ees-. |
  bes-. aes-. |

  %3/4
  g4 d''-.\p ees-. |
  d-. ees-. d-. |
  ees-. r r |
  R2. |
  r4 c-.\p d-. |
  c-. d-. c-. |
  d-. r r |
  R2. |
  r4 aes-.\p ees'-. |
  aes,-. ees'-. aes,-. |
  ees'-. r r |
  R2. |
  r4 aes,-.\p ees'-. |
  aes,-. ees'-. aes,-. |
  ees'-. aes,-.\p ees-. |
  aes-. bes-. c-. |
  bes-. r r |
  aes r r |
  f r r |
  bes r r |
  g r r |
  c r r |
  aes r r |
  bes r r |
  r4 bes-. b-. |
  c-. d-. ees-. |
  f-. c-. cis-. |
  d-. e-. f-. |
  g-.\< r r |
  g, r r |
  c,-. g-. aes-. |
  f-. cis'-. d-. |
  bes\ff f' d |
  bes d' bes |
  bes, f'' d |
  bes c d |
  ees\f r r |
  bes,\f r r |

  %coda |
  R2.*2 |
  \crescHairpin
  des'2.(\pp\< |
  d\> |
  ees4)\! r r |
  r4 aes,\pp aes |
  aes2.~\< |
  aes(\> |
  g4)\! r r |
  R2.*3 |
  \crescTextCresc
  r4 bes\< ees |
  bes ees bes |
  ees\f bes ees |
  bes ees bes |
  ees\ff r r |
  bes\ff r r |
  ees,\ff r r |
  R2.^\fermataMarkup |
}

