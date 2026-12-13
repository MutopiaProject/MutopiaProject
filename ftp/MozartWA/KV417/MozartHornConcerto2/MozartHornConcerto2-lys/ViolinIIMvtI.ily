\include "defs.ily"

violinIIMvtI = \relative c'
{
  \key ees \major
  g16(\p bes) ees bes ees bes ees bes
  \repeat unfold 3 {g16( bes) ees bes ees bes ees bes}
  aes( bes) f' bes, f' bes, f' bes, bes( d) f d f d f d |
  \repeat unfold 2 {bes( ees) g ees g ees g ees} |
  c(\f ees) aes ees aes ees aes ees c'(\p bes aes g f ees d c) |
  bes(\f ees) g ees g ees g ees bes'(\p aes g f ees d c bes) |
  d4:16\f f:16 d:16 f:16 |
  g16 ees f g aes bes c d ees f g aes bes g f ees |
  <bes' bes, d,>4 bes,,8. bes16 bes4 r |

  <<
    {s8 s\p}
    \repeat unfold 2
    {
      r8 g'( bes g bes g bes g) |
      r bes,( ees bes ees bes es bes) |
      bes4 ees2( d4) |
      ees r r2 |
    }
  >>
  ees8 ees ees ees f4.( g16 aes) |
  g4.( aes16 bes) aes4.( bes16 c) |
  aes8\f aes4 aes8 <d f,>8 <d f,>4 <d f,>8 |
  <ees ees,>2:16 <ees ees,>:16 |
  ees:16 d:16 |
  ees4 <g bes,>4. f16 ees \grace ees16 d8 c16 d |
  ees4 <ees, g,>8. <ees g,>16 <ees g,>4 r |

  %solo
  g,16(\p bes ees bes g bes ees bes g bes ees bes g bes ees bes) |
  aes( bes f' bes, aes bes f' bes, aes bes f' bes, g bes ees bes) |
  \repeat unfold 8 f'8 |
  ees4 r8 ees-.\f bes-. ees-. aes,-. ees'-. |
  g,\p bes bes bes r bes bes bes |
  r aes aes aes r aes aes aes |
  bes2~ bes4 r |
  g'8( f) ees2( d4) |
  ees r16 ees'\f d c bes c bes aes g aes g f |
  ees4 r r bes\p |
  f' r r f |
  g1 |
  f4 a( bes c) |
  \repeat unfold 38 bes8 aes aes |
  g r g r g r g r |
  f4 a,8 a a a( bes c) |
  d( bes d bes d bes d bes) |
  r bes( d bes d bes d bes) |
  bes2. a4 |
  bes r r2 |
  r8 d( f d f d f d) |
  r bes( d bes d bes d bes) |
  r4 bes'2( a4) |
  bes ees,( f4. g16 aes) |
  g1~ |
  g8 d ees f g4 r |
  d8( bes) d-. d-. d8( bes) c-. c-. |
  d4 r r8 bes' d, f |
  ees4 r r8 a c a |
  bes4 r r8 ees, ees ees |
  ees2~ ees8 d c bes |
  a4 a'2 a4 |
  bes8 r r4 c8 r r4 |
  r8 bes bes bes bes bes a a |

  bes4 r
  \repeat unfold 2
  {
    \grace c,16 bes8( a bes c) |
    d( bes d bes ees f g ees) |
    d( bes d f) \repeat unfold 12 bes |
    a2
  }
  bes,8 r bes r |
  a2 bes'8 r bes r |
  a2 a,( | bes c | d ees | d) ees4 ees |
  d d c c |
  bes8 bes'\f c d ees16 d ees f g f g a |
  bes4 r8 f,8\p bes4 ees |
  f8 r r4 bes,8 r r4 |
  \repeat unfold 8 bes8 |
  bes16\mcresc bes bes bes bes4:16 a2:16 |

  %tutti
  bes16(\f d f d f d f d) f(\p ees d c bes a g f) |
  g(\f bes ees bes ees bes ees bes) g'(\p f ees d c bes a g) |
  f(\f bes d bes d bes d bes) d(\p c bes a g f ees d) |
  c16 c c c ees2:16 a4:16 |
  bes2:16 bes:16 |
  bes2:16 a:16 |
  bes4 d4. c16 bes \grace bes16 a8 g16 a |
  bes4 bes,8. bes16 bes4 r |

  %solo
  r8 des4\p des des des8 |
  r ees4 ees ees ees8 |
  r ees4 ees ees ees8 |
  r des4 des des des8 |
  r bes4 bes bes bes8 |
  a4 bes c2 |
  des4 bes'2 bes4 |
  a c,2 aes4 |
  << \repeat unfold 4 {aes16 des f des} {s16( s16*14 s16)} >> |
  << \repeat unfold 4 {bes16 ees ges ees} {s16( s16*14 s16)} >> |
  << \repeat unfold 4 {aes,16 ees' ges ees} {s16( s16*14 s16)} >> |
  f4 r8 ces-. ces( bes) bes( aes) |
  << \repeat unfold 4 {bes16 ees ges ees} {s16( s16*14 s16)} >> |
  << \repeat unfold 4 {ces16 f aes f} {s16( s16*14 s16)} >> |
  << \repeat unfold 4 {bes,16 f' aes f} {s16( s16*14 s16)} >> |
  ges4 r8 des-. des( c) c( bes) |
  << \repeat unfold 4 {aes16 c f c} {s16( s16*14 s16)} >> |
  bes16( des f des bes des f des) bes( des ges des bes des ges des) |
  bes( c g' c, bes c g' c, bes c g' c, g c e c) |
  r8 c c c r aes aes aes |
  r aes aes aes r a a a |
  g d' d d ees ees ees ees |
  d d' d d ees ees ees ees |
  d d,4 d d d8 |
  r d4 d d d8 |
  r bes4\mcresc bes bes bes8 |

  %tutti
  g16\p( \repeat unfold 7 {bes ees} bes) |
  g16( \repeat unfold 7 {bes ees} bes) |
  aes( bes f' bes, f' bes, f' bes,) bes( d f d f d f d) |
  bes( ees g ees g ees g ees) bes( ees g ees g ees g ees) |
  c(\f ees aes ees aes ees aes ees) c'(\p bes aes g f ees d c) |
  bes(\f ees g ees g ees g ees) bes'(\p aes g f ees d c bes) |
  d4:16\f f:16 d:16 f:16 |
  g16 ees f g aes bes c d ees f g aes bes g f ees |
  <bes' bes, d,>4 bes,,8. bes16 bes4 r |

  %solo
  g16(\p bes ees bes g bes ees bes g bes ees bes g bes ees bes) |
  aes( bes f' bes, aes bes f' bes, aes bes f' bes, g bes ees bes) |
  \repeat unfold 8 f'8 |
  ees4 r8 ees-.\f bes-. ees-. aes,-. ees'-. |
  g,\p bes bes bes r bes bes bes |
  r aes aes aes r aes aes aes |
  bes2~ bes4 r |
  g'8( f) ees2( d4) |
  ees r16 ees'\f d c bes c bes aes g aes g f |
  ees4 r r bes\p |
  f' r r f |
  g1 |
  f4 a( bes c) |
  \repeat unfold 24 bes8 |
  bes4 r r8 g16 aes \grace c16 bes8 aes16 g |
  aes4 r r8 aes16 bes \grace des16 c8 bes16 aes |
  bes4 r r8 des( c des) |
  c8 r aes r f r c' r |
  bes4 d,8 d d-. d( ees f) |

  %tutti
  r8 g( bes g bes g bes g) |
  r bes,( ees bes ees bes ees bes) |
  bes4 ees2( d4) |
  ees r r2 |

  %solo
  r8 g( bes g bes g bes g) |
  r bes,( ees bes ees bes ees bes) |
  bes4 ees2( d4) |
  ees aes,( bes4. c16 des) |
  c4 r r2 |
  r8 e( f g aes g aes a |
  bes4) r r2 |
  r8 d,( ees d ees f fis g) |
  r8 aes4 g f ees8~ |
  ees d4 c bes aes8 |
  g8 bes bes bes r c c c |
  r bes bes bes r bes bes bes |

  %tutti
  bes4 r ees8( d ees f) |
  g( ees g ees aes bes c aes) |
  g( ees g ees) \repeat unfold 12 ees |

  %solo
  d2 \grace f16 ees8( d ees f) |
  g( ees g ees aes bes c aes) |
  g( ees g ees) \repeat unfold 12 ees |
  d2 ees'8 r ees r |
  d2 ees,8 r ees r |
  d2 d8( bes d bes) |
  ees( bes ees bes f' bes, f' bes,) |
  g'( bes, g' bes, aes' bes, aes' bes,) |
  g'( bes, g' bes,) f'4 f |
  ees ees ees d |
  ees8 ees\f ees ees ees f16 g aes bes c d |
  ees4 r8 ees,8\p ees4 aes |
  g r ees r |
  \repeat unfold 8 ees8 |
  ees2:16\mcresc d:16 |

  %tutti
  ees16(\f g bes g bes g bes g) bes(\p aes g f ees d c bes) |
  c(\f ees aes ees aes ees aes ees) c'(\p bes aes g f ees d c) |
  bes(\f ees g ees g ees g ees) bes'(\p aes g f ees d c bes) |
  d4:16\f f:16 d:16 f:16 |
  ees2:16 ees:16 |
  ees':16 d:16 |
  ees4 <g bes,>4. f16 ees \grace ees16 d8 c16 d |
  ees4 <ees, g,>8. <ees g,>16 <ees g,>4 r |
}

