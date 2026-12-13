\include "defs.ily"

bassMvtIIIMain = \relative c
{
  ees4\p r8 ees4 r8 |
  bes4. bes'4( aes8) |
  g4 r8 c,4. |
  bes bes'16 c bes aes g f |
  ees4 ees8 g4 ees8 |
  bes4. bes'4( aes8) |
  g8 r c aes r bes |
  ees, ees ees ees4 r8 |

  ees4\f ees8 g4 ees8 |
  bes'4 bes,8 bes'4 aes8 |
  g4. c |
  bes4 f8 bes16 c bes aes g f |
  ees4 ees8 g4 ees8 |
  bes'4 bes,8 bes'4 aes8 |
  g4 c8 aes4 bes8 |
}

bassMvtIIIMainEnd = \relative c'
{
  ees, ees ees ees4 r8 |
}

bassMvtIII = \relative c
{
  \clef bass
  \key ees \major

  r8
  \bassMvtIIIMain
  \bassMvtIIIMainEnd

  ees4\p r8 ees4 r8 |
  ees2. |
  d4 r8 ees4 r8 |
  bes8 bes' bes aes( g f) |
  ees4 r8 ees4 r8 |
  ees2. |
  d4 r8 ees4 r8 |
  bes4.( ees8) r r |
  R2. |
  a4.( bes8) r r |
  ees,4.( d8) r r |
  R2. |
  g2. |
  f~ | f~ |
  f8 r r a4.\fp |
  bes4 bes8 ees, f f |
  bes,2.~ | bes~ |
  bes8 r r d4. |
  ees4( d8 ees4 f8) |
  g4. d |
  ees4( d8 ees4 f8) |
  \repeat unfold 6 bes,2.~ |
  bes4. r4\fermata r8 |

  \bassMvtIIIMain
  \bassMvtIIIMainEnd

  R2. |
  r4. r4 c8\p |
  b4.( c) |
  g4.~ g8 r r |
  R2.*2 |
  b4.( g) |
  c2. |
  b\fp |
  c4.( aes) |
  g4 r8 r4. |
  c2.~ | c |
  bes4 c8 d4 d8 |
  g,4 r8 r4. |
  c4.( bes) |
  aes4 r8 r4 bes8 |
  c4 r8 c4 r8 |
  f,4 r8 r4. |
  bes4.( aes) |
  g4 r8 r4 aes8 |
  bes4 r8 bes4 r8 |
  ees,4 r8 r4 ees''8 |
  d4.( c) |
  b4 r8 r4 c8 |
  bes4.( aes) |
  g4 r8 r4. |
  f4.( d) |
  ees( f) |
  g g, |
  c4 r8 r4. |
  R2. |
  bes8\f r bes16 bes \repeat unfold 3 {bes8 r bes16 bes} |

  \bassMvtIIIMain

  ees2.\p |
  c |
  aes |
  bes8( c d c bes aes) |
  g2. |
  aes4.( bes |
  g c |
  f, bes) |

  ees2. |
  c' |
  aes |
  bes8( c d c bes aes) |
  g2. |
  aes4.( bes) |
  g( c,) |
  bes2.~ | bes~ |
  bes8 r r d4.\sf |
  ees4 ees8 aes, bes bes |
  ees,2.~ | ees~ |
  ees8 r r g'4.( |
  aes bes) |
  g c,( |
  aes bes) |
  g c'( |
  aes bes) |
  ees,2.\f |
  ees2. |
  ees4. ees |
  << {s4. s\p} ees2.~ >> | ees~ | ees ~ |
  ees8 ees ees ees ees ees |
  ees4\p ees8 g4 ees8 |
  bes'4 bes,8 bes'4 aes8 |
  g8 r r r4. |
  g4.( c) |
  bes4 r8 bes16 c bes aes g f |
  ees4 ees8 g4 ees8 |
  bes'4 bes,8 bes'4 aes8 |
  g8 r r r4. |
  ees4 g8 bes4 bes,8 |
  ees ees ees ees4 r8 |

  ees4\p ees8 g4 ees8 |
  bes'4 bes,8 bes'4 aes8 |
  g4 g8 ees4 g8 |
  bes4 bes,8 bes4 d8 |
  ees4 ees8 g4 ees8 |
  bes'4 bes,8 bes'4 aes8 |
  g4 g8 bes4 bes,8 |
  ees8\f ees ees g ees g |
  bes bes bes bes, bes' aes |
  g ees g bes bes, bes |
  ees r r r4. |
  R2. |
  r8 r ees16\f ees ees8
    \repeat unfold 3 {r8 ees16 ees ees8} r r r4. |
}

