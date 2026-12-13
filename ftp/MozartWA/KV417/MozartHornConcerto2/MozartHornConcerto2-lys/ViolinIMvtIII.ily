\include "defs.ily"

violinIMvtIIIMain = \relative c'
{
  bes4\p r8 ees4 r8 |
  g4( f8) d4( ees16 f) |
  g4 r8 a4. |
  bes r |
  bes,4 bes8 ees4 g8 |
  bes4( aes8) f4. |
  g8 r g f r f |
  ees ees ees ees r bes'\f |

  bes( ees) ees-. ees( g) g-. |
  bes4( aes8) f4( g16 aes) |
  bes8( g) ees \grace f ees8( d ees) |
  f8.(
    \set stemLeftBeamCount = #1
    \set stemRightBeamCount = #2
    d16
    \set stemLeftBeamCount = #2
    ees c) bes4 bes8 |
  bes( ees) ees-. ees( g) g-. |
  g( bes aes) f4( g16 aes) |
  bes8 g ees f8. g16 f8 |
}

violinIMvtIIIMainEnd = \relative c''
{
  ees <ees, g,> <ees g,> <ees g,>4 r8 |
}

violinIMvtIII = \relative c'
{
  \key ees \major
  r8
  \violinIMvtIIIMain
  \violinIMvtIIIMainEnd

  r8 ees\p ees r ees ees |
  r ees ees ees( g bes) |
  aes4 r8 g4 r8 |
  f f f f( ees d) |
  \repeat unfold 6 ees |
  ees g bes ees4 bes8 |
  aes4 r8 g4 r8 |
  f4.( ees8) r g' |
  g( a) bes-. f r r |
  f,4.~ f8 r r |
  g4.( f8) r f' |
  f( g) ees-. d4 r8 |
  d4.~ d4( e8) |
  f4.( ees |
  d des |
  c8) r r g'4.\fp |
  f8( bes) f-. \appoggiatura f16 ees8 d-. c-. |
  bes4.( aes |
  g ges |
  f8) r r bes4. |
  g8( a) bes-. bes( c) a-. |
  bes2.~ |
  bes8( c d) d( ees c) |
  bes4 bes'8 d,4( ees8) |
  f4( ees8) aes4( g8) |
  f16( g f8) r aes,4( g8) |
  d4( ees8) f4( ees8) |
  f4.( g) |
  f4.( g) |
  f4. r4\fermata r8 |

  \violinIMvtIIIMain
  \violinIMvtIIIMainEnd

  R2. |
  r8 g\p g g g g |
  g( f) f-. f( ees) ees-. |
  ees( d) d-. d r r |
  R2. |
  r8 aes' aes aes aes aes |
  aes( g) g-. g( f) f-. |
  ees4. r |
  R2.*2 |
  r8 \repeat unfold 5 {\grace fis'16 g8} |
  R2.*3 |
  r8 \repeat unfold 5 {\grace fis,16 g8} |
  R2. |
  r8 \repeat unfold 3 {\grace e'16 f8} r8 r |
  R2. |
  r8 \repeat unfold 5 {\grace b16 c8} |
  R2. |
  r8 \repeat unfold 3 {\grace d,16 ees8} r8 r |
  R2. |
  r8 \repeat unfold 5 {\grace a16 bes8} |
  R2. |
  r8 \repeat unfold 5 {\grace fis16 g8} |
  R2. |
  r8 \repeat unfold 5 {\grace fis,16 g8} |
  R2. |
  r4. r8 f f |
  r ees ees r d d |
  c8\p r c16 c \repeat unfold 3 {c8 r c16 c} |
  <d aes>8\f r <d aes>16 <d aes> \repeat unfold 3 {<d aes>8 r <d aes>16 <d aes>} |

  \violinIMvtIIIMain
  ees'2.\p | g, | aes| f |
  ees2.~ |
  ees4.( d) |
  ees2. |
  c4.( bes) |

  ees'4.~ ees8 f g |
  ees4.~ ees8( d ees) |
  f( g aes g f ees) |
  d4.( f8) r r |
  bes4.~ bes8( aes bes) |
  c( aes g f g aes) |
  bes( aes g f g ees) |

  bes4.( aes |
  g ges) |
  f8 r r c'4.\sf |
  bes8( ees) bes-. \appoggiatura bes16 aes8 g-. f-. |
  ees4.( des |
  c ces |
  bes8) r r ees4. |
  f8( g aes) aes( g f) |
  bes( g) ees-. ees4.~ |
  ees( d) |
  ees ees' |
  f8( g aes) aes( g f) |
  ees4 bes8\f ees4 f8 |
  g4 aes8 bes4 aes8 |
  g8. aes16 g8 f8.\trill ees16 f8 |
  << {s4. s\p} ees2.~ >> | ees~ | ees~ |
  ees8 ees, ees ees ees ees |
  ees4\p ees8 ees4 g8 |
  bes4( aes8) f4.( |
  g8 r r r4. |

  g4.( a) |
  bes4 r8 r4. |
  ees,4 ees8 ees4 g8 |
  bes4( aes8) f4.( |
  g8) r r r4. |
  g4 g8 f4 f8 |
  ees8 ees ees ees4 r8 |

  bes''8\p r bes16 bes
    \repeat unfold 12 {bes8 r bes16 bes}
    bes8 r bes,\f |
  bes( ees) ees-. ees( g) g-. |
  g bes16( aes bes aes) f4 g16 aes |
  bes8( g) ees-. aes( f) d-. |
  ees r r bes\p r r |
  g r r bes r r |
  ees r r <g bes, ees,>\f r r |
  <ees, g,> r r <g' bes, ees,> r r |
  <ees, g,> r r r4. |
}

