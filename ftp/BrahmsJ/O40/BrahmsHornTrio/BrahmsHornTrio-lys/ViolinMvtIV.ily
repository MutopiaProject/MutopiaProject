\include "defs.ily"

violinMvtIV = \relative c'
{
  \key ees \major
  \repeat volta 2
  {
    \partial 8 bes8\p |
    ees ees f g g bes |
    g g f ees ees d |
    c c g'-> c, c d |
    c c g'-> c, c g' |
    f f g aes_\mCresc aes c |
    g g a bes bes d |
    f4.~ f4 bes,8 |
    f'4.~ f4 bes,8\mf |

    %A
    ees ees f g g bes |
    g g f ees ees d |
    c c g'-> c, c d |
    c c g'-> c, c g' |
    f f g aes_\mCresc aes c |
    ees4( c8) ees4 c8 |
    g8 g a bes bes d |
    f4( d8) f4 d8(\f |
    g4.~) g4 d8( |
    g4.~) g4 d8( |
    g) fis g a g fis |
    g ees c f d bes( |
    ees4.~) ees4 bes8( |
    ees4.~) ees4 bes8( |
    ees8) d ees f ees d |
    ees c a d bes g( |
    d'4.~) d4 g,8( |
    d'4.~) d4 g,8( |
    d'4.) r |
    r r4 g,,8( |
    d'4.~) d4 g,8( |
    d'4.~) d4 g,8( |
    d'4.) r |
    r r4 d8(\f |
    g4.~) g4 c,8( |
    f4.~) f4 bes,8( |
    ees4) r8 r4 bes8( |
    ees4) r8 r4 bes8 |

    %B
    ees ees f g\< g bes |
    g g bes ees ees g\! |
    g4(\f ees8) ees4( c8) |
    c4( aes8) aes4( g8) |
    ees' ees c c c aes |
    aes aes g g g f |
    f f bes bes r r |
    r4. r4 bes,,8 |
    bes4.~\fp bes4 r8 |
    r4. r4 bes8 |
    bes des ges bes\< des bes' |
    des4.(\> c4)\! bes8( |
    a4.~) a4 bes8( |
    a4.~) a4 bes8( |
    a2.~)_\espressivo |
    a4 r8 r4 bes,,8\f |
    bes bes bes bes bes bes |
    bes bes bes bes bes a |
    \repeat unfold 5 {a a a a a a |}
    a a a a r r |
    r f'''-^\f ges~ ges f ges~ |
    ges f ges~ ges f ges~ |
    ges f ges~ ges e f~ |
    f d ees~ ees c des~ |
    des c des~ des c des~ |
    des c des~ des c bes |

    %C
    f r gis,( a4 b8) |
    c4.~( c4\< cis8 |
    ees4\> d8 g4)\! r8 |
    R2. |
    r4 fis,8( g4 a8) |
    bes4.~( bes4\< b8 |
    d4\> c8 f4)\! r8 |
    R2. |
    r4 f,8( ges4 a8 |
    bes4. e,) |
    d2.~\> |
    d4.~ d4 r8 |
    r4 f8(^\mDim ges4 a8 |
    bes4.\< e, |
    f2.~)\> |
    f4\! r8 r4. |

    %D
    R2.*2 |
    c''4.(\pp bes4 g8)
    f4.( ees4 c8) |
    d4-.(_\mPDolce f8~ f-. bes,4-. |
    d-. g,8~ g-. bes4-.) |
    c4. g4( c8) |
    f4. c4( f8) |
  }
  \alternative
  {
    {
      bes4 r8 r4. |
      R2.*3 |
      r4. r4 bes,,8-.\mf |
      bes'-._\mCresc bes-. c-. d-. d-. ees-. |
      f8-. f-.( g-.) <aes bes,>4.~\f
      \partial 8*5 <aes bes,>~ <aes bes,>8 r
    }
    {
      bes4 r8
    }
  }
  r4. |
  R2.*2 |
  r4. r4 g,,8\f |

  %E
  d' d e fis fis a |
  g g a bes bes e |
  d d e fis fis a |
  g g a bes bes e |
  d4.~ d4 a8 |
  d4.~ d4 a8 |
  d8 r r r4. |
  R2.*2 |
  r4. a(_\mPEspr |
  g2. |
  e4. g,) |
  b2.( |
  fis4. a) |
  g2.( |
  fis4. e) |
  b'4 r8 r4. |
  R2. |
  cis,8\p cis gis' cis, cis d |
  cis8 cis gis' cis, cis d |
  \repeat unfold 2 {cis8 cis a' cis, cis d |}
  \repeat unfold 2 {cis8 cis b' cis, cis d |}
  \repeat unfold 2 {cis8 cis bis' cis, cis d |}
  cis8 cis cis' cis, cis d |
  d d d' d, d ees |
  ees ees ees' r4. |
  r cis'(_\mPocoAPocoCresc |
  b gis |
  b,4 r8 d'4.( |
  c a |
  c,4) r8 ees'4.( |
  des4) r8 e4.( |
  d4) r8 f4.( |
  ees4) r8 ges4.~ |
  ges4 r8 ges4.~\< |
  ges2.~\f |
  ges4. f |

  %F
  bes4-.\f r8 r4. |
  R2.*9 |
  R2.*8 |
  R2.*7 |
  r4. r4 bes,,,8\p |
  ees ees f g g bes |
  g g f ees ees d |
  c c g'-> c, c d |
  c c g'-> c, c g' |
  f_\mCresc f g aes aes c |
  g g a bes bes d |
  f4.~ f4 bes,8 |
  f'4.~ f4 bes,8\mf |
  ees ees f g g bes |
  g g f ees ees d |
  c c g'-> c, c d |
  c c g'-> c, c g' |
  f f g aes_\mCresc aes c |
  ees4( c8) ees4 c8 |
  g8 g a bes bes d |
  f4( d8) f4 d8(\f |
  g4.~) g4 d8( |
  g4.~) g4 d8( |
  g) fis g a g fis |
  g ees c f d bes( |
  ees4.~) ees4 bes8( |
  ees4.~) ees4 bes8( |
  ees8) d ees f ees d |
  ees c a d bes g( |
  d'4.~) d4 g,8( |
  d'4.~) d4 g,8( |
  d'4.) r |
  r r4 g,,8( |
  d'4.~) d4 g,8( |
  d'4.~) d4 g,8( |
  d'4.) r |
  r r4 d8(\f |

  %G
  g4.~) g4 c,8( |
  f4.~) f4 bes,8( |
  ees4) r8 r4 bes8( |
  ees4) r8 r4 bes8 |
  ees ees f g g bes |
  g g bes ees ees g |
  g4(\f ees8) ees4( c8) |
  c4( aes8) aes4( g8) |
  ees' ees c c c aes |
  aes aes g g g f |
  f f bes bes r r |
  r4. r4 ees,,8 |
  ees4.~\fp ees4 r8 |
  r4. r4 ees8 |
  ees ges ces ees ges ees' |
  ges4. f4--( ees8-.) |
  d4.~ d4 ees8( |
  d4.~) d4 ees8( |
  d2.~) |
  d4 r8 r4 ees,,8\f |
  ees ees ees ees ees ees |
  ees ees ees ees ees d |
  \repeat unfold 6 {d d d d d d |}
  r8 bes''-^\f ces~ ces bes ces~ |
  ces bes ces~ ces bes ces~ |
  ces bes ces~ ces a bes~ |
  bes g aes~ aes f ges~ |
  ges f ges~ ges f ges~ |
  ges f ges~ ges f ees |

  %H
  bes-. r cis(_\mPDolce d4 e8) |
  f4.~( f4 fis8 |
  aes4 g8 c4) r8 |
  R2. |
  r4 b,8( c4 d8) |
  ees4.~( ees4\< e8 |
  g4\> f8 bes4)\! r8 |
  R2. |
  r4 ais,8(_\mPiuP b4 d8 |
  dis4. a |
  g2.~) |
  g4 r8 r4. |
  r4 ais8(_\mDim b4 d8 |
  ees4. a,) |
  bes2.~ |
  bes4 r8 r4. |
  R2.*2 |
  f'4.(_\mPDolce ees4 c8) |
  bes'4.( aes4 f8) |
  g4( bes8~ bes ees,4 |
  g c,8~ c ees4) |
  f4. c4( f8) |
  bes4. f4( bes8) |
  ees,4 r8 r4. |
  R2.*3 |
  r4. r4 ees,8\mf |
  ees'_\mCresc ees f g g bes |
  bes4.~\f bes4 ees,8 |
  g g aes bes bes ees |

  %I
  ees4-.\f r8 r4. |
  r r4 ees,,8\f |
  g bes ees g bes ees |
  g4. f4 bes,8 |
  ees4-. r8 r4. |
  r r4 ees,,8\f |
  g, bes ees g bes ees |
  g4. f4 bes,8 |
  ees'4. d4 bes8 |
  g'4. f4 bes,8 |
  ees4-. r8 r4. |
  R2.*2 |
  r4. r4 bes,8\f |
  ees ees f g g bes |
  g g f ees ees ees' |
  c c bes aes aes aes' |
  f f ees d d bes'\ff |
  \repeat unfold 2
  {
    g g f ees ees bes |
    ees ees f g g bes |
  }
  g g f ees ees bes |
  g g f ees ees bes |
  g g bes g g bes' |
  g g bes g g bes |
  g4 r8 r4. |
  <ees ees'>4 r8 r4. |
  <ees, g,>2.\fermata |
}

