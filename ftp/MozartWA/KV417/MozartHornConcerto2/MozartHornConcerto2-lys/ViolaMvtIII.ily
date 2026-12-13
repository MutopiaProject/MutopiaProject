\include "defs.ily"

violaMvtIIIMain = \relative c
{
  ees4\p r8 g4 r8 |
  bes2. |
  ees4 r8 c4. |
  f, r |
  ees4 ees8 g4 bes8 |
  bes2.~ |
  bes8 r c c r bes |
  bes bes bes bes4 r8 |

  ees(\f g) g-. g( bes) bes-. |
  bes2.~ |
  bes4 r8 ees,4( c8) |
  bes( d ees) d4 d8 |
  ees( g) g-. g( bes) bes-. |
  bes2.~ |
  bes8 r g c4 bes16 aes |
}

violaMvtIIIMainEnd = \relative c''
{
  g8 bes, bes bes4 r8 |
}

violaMvtIII = \relative c'
{
  \key ees \major
  \clef alto
  r8
  \violaMvtIIIMain
  \violaMvtIIIMainEnd

  r8 bes\p bes r bes bes |
  r bes bes bes bes bes |
  bes4 r8 bes4 r8 |
  \repeat unfold 12 bes8 |
  bes ees g bes4 ees,8 |
  bes4 r8 bes4 r8 |
  bes4( aes8) g8 r ees' |
  ees( f g) d r r |
  c4.( bes8) r r |
  ees,4.( f8) r r |
  a4.( bes8) r r |
  bes2. |
  c( |
  d4. e |
  f8) r r c'4.\fp |
  f, g8 f ees |
  d2. |
  ees4.( a,) |
  bes8 r r bes4. |
  bes ees4( c8) |
  bes2. |
  bes4.~ bes4( f8) |
  bes4 r8 f'4( ees8) |
  aes,4( g8) d'4( ees8) |
  \repeat unfold 4 bes2.~ |
  bes4. r4\fermata r8 |

  \violaMvtIIIMain
  \violaMvtIIIMainEnd

  R2. |
  g2.~\p | g~ | g4.~ g8 r r |
  R2. |
  g2.~ |
  g4.( b) |
  c( g) |
  d'~\fp d8( g,) g |
  g4.( c,) |
  d4 r8 r4. |
  ees4.( g) |
  c( a) |
  bes4( ees8) d4( c8) |
  bes4 r8 r4. |
  r8 e,( g) r g( c) |
  c4 r8 r4 des8 |
  c c c r bes bes |
  aes4 r8 r4. |
  r8 f( d') r bes( f') |
  ees4 r8 r4 c8 |
  bes bes bes r aes aes |
  g4 r8 r4 g'8 |
  g2.~ |
  g4 r8 r4 g8 |
  g2.~ |
  g4 r8 r4. |
  r8 b, b r f' f |
  r ees ees r aes, aes |
  r g g r f f |
  ees4 r8 r4. |
  R2. |
  f8\f r f16 f \repeat unfold 3 {f8 r f16 f} |
  \violaMvtIIIMain

  g'2.\p
  c,~ | c |
  bes~ |
  bes4. g |
  f2. | ees | f |

  g2. |
  g'4.~ g8( f ees) |
  c2. |
  d8( ees f ees d c) |
  bes( c d ees4.~) |
  ees8( f ees d ees f) |
  ees4.( c) |

  f,2. |
  g4.( a) |
  bes8 r r f'4.\sf |
  g4 ees8 c bes aes |
  g2. |
  aes4.( d,) |
  ees8 r r bes'4. |
  c( bes~) |
  bes g |
  f2. |
  g4. c~ |
  c bes |
  g4 bes8\f ees4 f8 |
  g4 aes8 bes4 aes8 |
  g8. aes16 g8 f8.\trill ees16 f8 |
  << {s4. s\p} ees2.~ >> | ees~ | ees~ |
  ees8 bes bes bes bes bes |
  bes4\p bes8 bes4 bes8 |
  bes2.~ |
  bes8 r r r4. |
  bes( c) |
  d4 r8 r4. |
  g,4 g8 g4 bes8 |
  bes2.~ |
  bes8 r r r4. |
  bes4 bes8 bes4 aes8 |
  g bes bes bes4 r8 |

  g4\p g8 bes4 ees8 |
  g4( f8) d4( ees16 f) |
  g4 bes,8 g4 bes8 |
  d4. bes4 aes8 |
  g4 g8 bes4 ees8 |
  g4( f8) d4( ees16 f) |
  g4 bes,8 d8. ees16 d8 |
  ees2.:16\f |
  d2.:16 |
  ees4.:16 d16 d f f aes aes |
  g8 r r r4. |
  R2. |
  r8 r ees16\f ees ees8
    \repeat unfold 3 {r ees16 ees ees8} r8 r r4. |
}

