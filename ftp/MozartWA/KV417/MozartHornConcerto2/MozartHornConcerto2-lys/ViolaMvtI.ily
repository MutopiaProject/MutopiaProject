\include "defs.ily"

violaMvtI = \relative c'
{
  \key ees \major
  \clef alto
  ees8\p \repeat unfold 15 ees |
  \repeat unfold 8 bes |
  \repeat unfold 8 ees |
  aes,\f c c c aes'16(\p g f ees d c bes aes) |
  g8\f bes bes bes g'16( f ees d c bes aes g) |
  f4:16\f aes:16 f:16 d':16 |
  ees8 ees d aes' bes g ees ees |
  f4 bes,8. bes16 bes4 r |

  <<
    {s8 s\p}
    \repeat unfold 2
    {
      r8 ees( g ees g ees g ees) |
      r ees,( g ees g ees g ees) |
      g2 c4( bes) |
      bes4 r r2 |
    }
  >>
  r4 ees2( d4) |
  des8( bes aes g) ees'( c bes aes) |
  f'8\f f4 f8 <aes bes,>8 <aes bes,>4 <aes bes,>8 |
  \repeat unfold 2 { g2:16 aes:16 | }
  g4 r bes \grace bes16 aes8 g16 aes |
  g4 bes,8. bes16 bes4 r |

  %solo
  ees8\p \repeat unfold 15 ees8 |
  \repeat unfold 8 d |
  ees4 r8 ees-.\f bes-. ees-. aes,-. ees'-. |
  g,\p g g g r ees ees ees |
  r ees ees ees r f f f |
  f2( g4) r |
  r r8. c16 bes4 bes |
  bes r16 ees'\f d c bes c bes aes g aes g f |
  ees4 r r g,\p |
  d' r r d |
  c1~ | c2 f |
  \repeat unfold 8 f8 |
  \repeat unfold 8 g |
  aes aes aes aes aes f( g aes) |
  aes( g) g g ees ees d d |
  d( ees) ees ees ees ees b b |
  c r c r c r c r |
  c4 f,8 f f2~ |
  f4 r r2 |
  f4 r r2 |
  r4 d g( f) |
  f r r2 |
  r8 bes( d bes d bes d bes) |
  r f( bes f bes f bes f) |
  r4 d'( g f) |
  f c( d4. ees16 f) |
  ees8( c) ees-. ees-. ees( c) d-. d-. |
  ees4 r r2 |
  f1~ | f4 r r2 |
  a,4 r r8 f' f f |
  f4 r r8 bes, bes bes |
  c2~ c8 bes a g |
  f4 c'2 c4 |
  d8 r r4 g8 r r4 |
  f2.( ees4) |
  d4 r r2 |

  bes'1~ |
  bes2 cis,8 r cis r |
  d r d r e r e r |
  f4 f, r2 |

  bes'1~ |
  bes2 \repeat unfold 12 bes,8 |
  f'2 e,8 r e r |
  f2 bes8 r bes r |
  f'2 a,8( f a f |
  bes f bes f c' f, c' f,) |
  d'( f, d' f, ees' f, ees' f,) |
  d'( f, d' f,) c'4 c |
  bes bes bes a |
  bes r8 bes'\f g4 ees |
  d r8 d\p g4 bes |
  bes8 r r4 ees,8 r r4 |
  \repeat unfold 8 f8 |
  f\mcresc f f f ees ees ees ees |

  %tutti
  d16(\f bes' d bes d bes d bes) d(\p c bes a g f ees d) |
  ees(\f g bes g bes g bes g) ees'(\p d c bes a g f ees) |
  d(\f f bes f bes f bes f) bes(\p a g f ees d c bes) |
  a2:16\f c:16 |
  bes2.:16 ees4:16 |
  d2:16 ees:16 |
  d4 r f \grace f16 ees8 d16 ees |
  d4 bes8. bes16 bes4 r |

  %solo
  r8 bes4\p bes bes bes8 |
  r8 a4 a a a8 |
  r8 c4 c c c8 |
  r8 bes4 bes bes bes8 |
  r8 f4 f f f8 |
  ees4 ees'2( f8 ges) |
  f2( bes,) |
  c4 a( aes ges) |
  f1 |
  ges1~ |
  ges4( ees c aes') |
  aes r8 aes-. aes( ges) ges( f) |
  ges1 |
  aes~ |
  aes4( f d bes'~) |
  bes r8 bes-. bes( aes) aes( g) |
  f1~ | f2 bes |
  g2.( e'4) |
  f2( des) |
  f,( ees) |
  d8 b' b b c c c c |
  b b' b b c c c c |
  b8 b,4 b b b8 |
  r8 b4 b b b8 |
  r8 <<
    {
      \voiceOne
      aes4 aes aes aes8 | g
    }
    \new Voice
    {
      \voiceTwo
      f4 f f f8 | ees
    }
  >> ees'\p ees ees \oneVoice \repeat unfold 12 ees |

  \repeat unfold 8 bes |
  \repeat unfold 8 ees |
  aes,8\f c c c aes'16(\p g f ees d c bes aes) |
  g8\f bes bes bes g'16(\p f ees d c bes aes g) |
  f4:16\f aes:16 f:16 d':16 |
  ees8 ees d aes' bes g ees ees |
  f4 bes,8. bes16 bes4 r |

  %solo
  ees8\p \repeat unfold 15 ees8 |
  \repeat unfold 8 d |
  ees4 r8 ees-.\f bes-. ees-. aes,-. ees'-. |
  g,\p g g g r ees ees ees |
  r ees ees ees r f f f |
  f2( g4) r |
  r r8. c16 bes4 bes |
  bes r16 ees'\f d c bes c bes aes g aes g f |
  ees4 r r g,\p |
  d' r r d |
  c1~ | c2 f |
  \repeat unfold 8 f8 |
  \repeat unfold 8 g |
  aes aes aes aes f f d d |
  ees bes bes bes bes bes g bes |
  aes aes aes aes aes ees' ees( c) |
  des( bes) bes bes bes bes( aes g) |
  aes r c r c r f r |
  f4 bes,8 bes bes2 |

  %tutti
  r8 ees( g ees g ees g ees) |
  r8 ees,( g ees g ees g ees) |
  g2 c4( bes) |
  bes r r2 |

  %solo
  r8 ees( g ees g ees g ees) |
  r8 ees,( g ees g ees g ees) |
  g2 c4( bes) |
  bes f( g4. aes16 bes) |
  aes4 c2( des4) |
  c4 r r2 |
  bes2.( ces4) |
  bes4 r r2 |
  c2( d4 ees) |
  f bes,( c d) |
  ees8 g, g g r f f f |
  r g g g r aes aes aes |
  g4 r r2 |

  %tutti
  ees'1~ |
  ees2 fis,8 r fis r |
  g r g r a r a r |
  bes4 bes' r2 |

  %solo
  ees,1~ |
  ees2 \repeat unfold 12 ees,8 |
  bes'2 a'8 r a r |
  bes2 ees,,8 r ees r |
  bes'2 d( | ees f | g aes |
  g) aes,4 aes |
  g g \grace g16 f8( ees f g) |
  ees4 r8 ees'8\f c4 aes |
  g r8 ees'8\p ees4 ees |
  ees r bes r |
  \repeat unfold 8 bes8 |
  bes2:16\mcresc aes:16 |
  g8\f g' g g g16(\p f ees d c bes aes g) |
  aes8\f c c c aes'16(\p g f ees d c bes aes) |
  g8\f bes bes bes g'16(\p f ees d c bes aes g) |
  f4:16\f aes:16 f:16 d':16 |
  ees:16 g:16 aes2:16 |
  g:16 aes:16 |
  g4 r bes \grace bes16 aes8 g16 aes |
  g4 bes,8. bes16 bes4 r |
}

