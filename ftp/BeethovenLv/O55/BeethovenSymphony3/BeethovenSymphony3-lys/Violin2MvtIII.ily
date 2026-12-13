\version "2.12.2"

\include "defs.ily"

violinTwoMvtIII = \relative c'
{
  \override DynamicTextSpanner #'dash-period = #-1.0
  \key ees \major
  g4-._\mSemprePianissimoStaccato
  \repeat unfold 6 {g-. aes-.} |
  bes-. bes-. bes-. |
  bes-. f'-. ees-. |
  d-. f-. ees-. |
  d-. f-. ees-. |
  d-. d-. ees-. |
  f-. c-. d-. |
  ees-. bes'-. c-. |
  d-. a-. bes-. |
  g-. g-. ees-. |
  d r g,-._\mSempreStaccato |
  \repeat unfold 5 {g-. aes-.} g bes |
  bes bes bes |
  bes f' ees |
  d f' ees |
  d f ees |
  d d ees |
  f c d |
  ees bes c |
  d a bes |
  g g ees |
  d r r |
  r aes'-. ees-. |
  aes-. ees-. aes-. |
  
  \repeat volta 2
  {
    \once \override Staff.DynamicText #'self-alignment-X = #LEFT
    ees-.\semprePP aes-. ees-. |
    aes-. aes-. aes-. |
    aes-. f-. aes-. |
    f-. aes-. f-. |
    aes f aes |
    f aes aes |
    aes aes bes |
    bes bes bes |
    bes bes c |
    c c c |
    c c bes |
    a c bes |
    a a bes |
    c g a |
    bes f g |
    a4( c,) f-. |
    e( c) e-. |
    a, r r |
    R2. |
    c'2.-> |
    bes4( c) bes-. |
    a( c) a-. |
    R2. |
    d2.-> |
    c4( d) c-. |
    bes( d) bes-. |
    \once \override Staff.DynamicText #'self-alignment-X = #LEFT
    a4-.\semprePP a-. fis-. |
    g-. bes-. cis,-. |
    d-. fis-. a-. |
    bes-. g-. cis-. |
    d-. cis-. d-. |
    a-. bes-. fis-. |
    g-. d-. ees-. |
    d-. ees-. cis-. |
    \repeat unfold 6 {d-. cis-.} |
    d-. r r |
    R2.*6 |
    r4 r g,-.\pp |
    \repeat unfold 9 {g-. aes-.} |
    bes bes bes |
    bes <bes f'> <bes ees> |
    <bes d> f' ees |
    d f ees |
    d d' ees |
    f c d |
    ees bes c |
    f, a bes |
    g g a |
    \crescTextCresc
    bes-.\< c-. d-. |
    \crescHairpin
    ees\ff <ees g,> <ees g,> |
    <ees g,> <ees g,> <ees g,> |
    <ees g,>( f8( ees d c) |
    bes2. |
    \repeat unfold 2
    {
      aes\sf |
      g4( bes) g-. |
      f( bes) f-. |
      ees-. g-. bes-. |
    }
    des2.\sf |
    c4( ees) c-. |
    bes( ees) bes-. |
    aes-. c-. ees-. |
    des2.\sf |
    c4( ees) c-. |
    ees-. bes-. ees-. |
    aes,-. ees'-. aes,-. |
    ees'-. g,-. ees'-. |
    f,-. d'-. f,-. |
    <g ees'>-. g'2-.\sf |
    ees4-. bes2-.\sf |
    g4-. ees2-.\sf |
    bes4 r aes(\trill |
    g) r r |
    R2. |
    r4 ees'\p ees |
    f f f |
    bes,-.\f g''2\sf |
    ees4 bes2\sf |
    g4 ees2\sf |
    bes4 r aes(\trill |

    %B
    g) r r |
    R2. |
    r4 des''-.\p c |
    des-. c-. des-. |
    c-. r r |
    R2. |
    \repeat unfold 2
    {
      r4 ces-.\p bes-. |
      ces-. bes-. ces-. |
      bes-. r r |
      R2. |
    }
    r4 c,-.\p bes-. |
    c-. bes-. c-. |
    \tremolos #8 {bes2} b8 b |
    c c d d ees ees |
    f f c c cis cis |
    d d e e f f |
    g g cis, cis d d |
    ees ees f f g g |
    aes aes e e f f |
    d d aes''aes d, d |
    ees4-.\p bes-. f-. |
    g-. g-. g-. |
    c,-. c'-. g-. |
    aes-. aes,-. aes'-. |
    \crescTextCresc
    d,-.\< g-. bes,-. |
    \crescHairpin
    bes'-. bes,-. bes'-. |
    ees,-. c'-. c-. |
    d-. f,-. f-. |
    d8\ff d aes' aes f f |
    d d f' f d d |
    f, f aes' aes f f |
    d d ees ees f f |
  }
  \alternative
  {
    {
      g,4\f r r |
      <bes, f' d'>\f r r |
      <d bes' f'>\f r r |
      R2. |
    }
    {
      g4\f r r |
      <bes, f' d'>\f r r |
      <g ees' ees'>\f r r |
      r r
    }
  }

  %Trio
  r4 |
  R2.*6 |
  r4 ees'\p ees |
  d r r |
  R2.*6 |
  r4 aes'\p f |
  g r r |
  R2.*6 |
  r4 ees\p ees |
  d r r |
  R2.*5 |
  r4 f\p f |
  ees r ees-.\f |
  aes( ees) c'-. |

  \repeat volta 2
  {
    bes( ees,) des'-. |
    g,( ees) bes'-. |
    aes r c,-. |
    f( c) aes'-. |
    g( c,) bes'-. |
    e,( c) g'-. |
    f r r |
    R2.*12 |
    r4 g(\p f |
    aes f ees |
    d) r r |
    \crescTextCresc
    r aes'(\< f |
    d)\! r r |
    \crescHairpin
    r aes'( f |
    d) bes'(\f g |
    ees) r r |
    R2.*5 |
    r4 ees\p ees |
    d r r |
    R2.*6 |
    r4 r c(\p |
    c2.~)\sf\> |
    c( |
    bes2\! d4 |
    ees) r r |
    R2.*3 |
    r4 r c(\pp |
    c2.~) |
    c2 c4( |
    des2.~) |
    des4 r r |
    R2.*2 | %double bar
    R2. |
  }
  \alternative
  {
    {
      R2.*3 |
      r4 d\pp d |
      ees r ees-.\f |
      aes( ees) c'-. |
    }
    {R2. |}
  }
  R2.*2 |
  r4 r bes,-.\pp |
  bes-. c-. bes-. |
  c-. bes-. c-. |
  bes-. c-. bes-. |
  c bes aes |
  bes bes bes |
  bes f' ees |
  d\pp_\mSempreStaccato f ees |
  d f ees |
  d d ees |
  f c d |
  ees bes' c |
  d a bes |
  g g ees |
  d r g,-. |
  g-. aes-. g-. |
  aes-. g-. aes-. |
  g-. aes-. g-. |
  aes-. g-. bes-. |
  bes-. bes-. bes-. |
  bes-. f'-. ees-. |
  d-. f'-. ees-. |
  d-. f-. ees-. |
  d d ees |
  f c d |
  ees bes c |
  d a bes-. |
  g g ees-. |
  d-. r r |
  r aes'-. ees-. |
  aes-. ees-. aes-. |
  ees-. aes-. ees-. |
  aes-. aes-. aes-. |
  aes-. f-. aes-. |
  f aes f |
  aes f aes |
  f aes aes |
  aes aes bes |
  bes bes bes |
  bes bes c |
  c c c |
  c c bes |
  a c bes |
  a a bes |
  c g a |
  bes f g |
  a( c,) f-. |
  e( c) e-. |
  a, r r |
  R2. |
  c'2.-> |
  bes4( c) bes-. |
  a( c) a-. |
  R2. |
  d2.-> |
  c4( d) c-. |
  bes( d) bes-. |
  \once \override Staff.DynamicText #'self-alignment-X = #LEFT
  a-.\semprePP a-. fis-. |
  g-. bes-. cis,-. |
  d-. fis-. a-. |
  bes -. g-. cis-. |
  d-. cis-. d-. |
  a-. bes-. fis-. |
  g-. d-. ees-. |
  d-. ees-. cis-. |
  \repeat unfold 2
  {
    d-. cis-. d-. |
    cis-. d-. cis-. |
  }
  d-. r r |
  R2.*6 |
  r4 r g,-.\pp |
  g-. aes-. g-. |
  aes-. g-. aes-. |
  g-. aes-. g-. |
  aes g aes |
  g aes g |
  aes g aes |
  bes bes bes |
  bes <bes f'> <bes ees> |
  <bes d> f' ees |
  d f ees |
  d d' ees |
  f c d |
  ees bes c |
  f, a bes |
  g-. g-. a-. |
  \crescTextCresc
  bes\< c d |
  \crescHairpin
  ees\ff <ees g,> <ees g,>
  <ees g,> <ees g,> <ees g,> |
  <ees g,>( f8 ees d c) |
  bes2. |
  aes\sf |
  g4( bes) g-. |
  f( bes) f-. |
  ees-. g-. bes-. |
  aes2.\sf |
  g4( bes) g-. |
  f( bes) f-. |
  ees-. g-. bes-. |
  des2.\sf |
  c4( ees) c-. |
  bes( ees) bes-. |
  aes-. c-. ees-. |
  des2.\sf |
  c4( ees) c-. |
  ees-. bes-. ees-. |
  aes,-. ees'-. aes,-. |
  ees'-. g,-. ees'-. |
  f,-. d'-. f,-. |
  <g ees'>-. g'2\sf |
  ees4-. bes2\sf |
  g4-. ees2\sf |
  bes4 r aes(\trill |
  g) r r |
  R2. |
  r4 ees'\p ees |
  f f f |

  %alla breve
  bes,4\f r g''2-.\ff |
  ees-. bes-. |
  g-. ees-. |
  bes-. aes-. |

  %3/4
  g4-. r r |
  R2. |
  r4 des''-.\p c-. |
  des-. c-. des-. |
  c-. r r |
  \repeat unfold 2
  {
    R2. |
    r4 ces-.\p bes-. |
    ces-. bes-. ces-. |
    bes-. r r |
  }
  R2. |
  r4 c,-.\p bes-. |
  c-. bes-. c-. |
  \tremolos #8 {bes2} b8 b |
  c c d d ees ees |
  f f c c cis cis |
  d d e e f f |
  g g cis, cis d d |
  ees ees f f g g |
  aes aes e e f f |
  d d aes''aes d, d |
  ees4-.\p bes-. f-. |
  g-. g-. g-. |
  c,-. c'-. g-. |
  aes-. aes,-. aes'-. |
  \crescTextCresc
  d,-.\< g-. bes,-. |
  \crescHairpin
  bes'-. bes,-. bes'-. |
  ees,-. c'-. c-. |
  d-. f,-. f-. |
  d8\ff d aes' aes f f |
  d d f' f d d |
  f, f aes' aes f f |
  d d ees ees f f |
  g,4\f r r |
  <bes, f' d'>\f r r |
  R2. |
  r4 aes\pp\< aes |
  aes aes aes |
  aes\> aes aes |
  g r\! r |
  r4 aes'\< aes |
  aes aes aes |
  aes\> aes aes |
  g r\! r |
  R2.*3 |
  \crescTextCresc
  r4 f'8\< f g g |
  f f g g f f |
  g\f g f f g g |
  f f g g f f |
  g4\ff r r |
  <f bes, d,>\ff r r |
  <ees ees, g,>\ff r r |
  R2.^\fermataMarkup
}

