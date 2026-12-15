\version "2.26.0"

\include "defs.ily"

clarinetOneMvtIV = \relative c''
{
  \transposition bes
  \key f \major
  \grace {s16 s}
  \tag #'score \voiceOne
  R2*6 |
  bes4\ff r |
  bes-. bes-. |
  bes-. bes-.\sf |
  r bes\sf |
  e2\sf\fermata |
  R2*8 |
  r4 f,8\p r |
  r4 c'8 r |
  r4 c,8 r |
  r4 f8 r |
  r f r e |
  r f r fis |
  g-. e-. f-. b,-. |
  c4 r |
  R2 |
  c''8-.\ff c-. c-. r |
  R2 |
  c4.\p\fermata r8 |
  R2*5 |
  c8-.\ff c-. c-. r |
  R2 |
  c4.\p\fermata r8 |
  r4 a,8 r |
  r4 bes8 r |
  r c r c |
  r4 f,8 r |
  R2 |
  \repeat volta 2
  {
    R2*6
  }
  \alternative
  {
    {R2*2 |}
    {r4 r8}
  }
  \repeat volta 2
  {
    r8 |
    R2*3 |
    r4.\fermata r8 |
    R2*3 |
    r4 r8
  }
  \repeat volta 2
  {
    r8 |
    R2*7 |
    r4 r8
  }
  \repeat volta 2
  {
    r8 |
    R2*3 |
    r4.\fermata r8 |
    R2*3 |
    r4 r8
  }
  a8(_\mDolce |
  c4. a8) |
  bes4.( e,8) |
  e4.( bes'8) |
  c4.( a8) |
  \override DynamicTextSpanner.style = #'none
  \crescTextCresc
  c4-.(\< c-.) |
  a8( c4\sf d8~) |
  \dimTextDecresc
  d(\> c4 d8) |
  c(\p b c) r |
  r8 c-.\f c-. c-. |
  \repeat unfold 3 {r8 c-. c-. c-. |}
  c c c c |
  c\sf c c c |
  bes c c d |
  c c c r |
  R2 |
  g'8-.\f g-. g-. r |
  R2 |
  e4.\p\fermata r8 |
  f,4.( c'8) |
  d4.( g,8) |
  a4( bes) |
  a8 r r4 |
  r8 c'-.\f c-. c-. |
  c-. c-. c-. r |
  r e,16( f g a bes a) |
  bes4.\f\fermata r8 |
  r8 c,-. c-. c-. |
  r d d d |
  c c c c |

  %A
  c r r4 |
  R2*5 |
  r8 cis\f d d |
  cis cis d d |
  cis4-.\ff a'-. |
  cis,-. r |
  R2*2 |
  r8 g'\p g g |
  g4( f8) r |
  R2*17 |
  a,2\p |
  d |
  d,4. d8 |
  d d d d |
  d4. d8 |
  d\< d d d |
  d r r4 |
  d'2\< |
  a'~\f |
  a4 d, |
  d d |
  \repeat unfold 2
  {
    d4. d8 |
    \repeat tremolo 4 d8 |
  }
  d8 r r4 |
  r g,4~\sf |
  g c, |
  R2*3 |
  d'2( |
  c4. d8) |
  ees2 |
  d4.( e16 d) |
  cis8 r r4 |
  R2*4 |
  b2\f |
  e8-. e,-. r4 |
  R2 |
  g'2~\f | g~ | g~ | g |

  %B
  gis4\p r |
  R2*23 |
  \repeat unfold 3 {r4 \tuplet 3/2 {a,8\sf a a} |}
  r4 \tuplet 3/2 {b8 b b} |
  \repeat unfold 2 {r4 \tuplet 3/2 {e8 e e} |}
  e8 r dis r |
  e r r4 |
  e2\ff |
  e4 e~ |
  e dis |
  e8 r r4 |

  %C
  R2*15 |
  r16 f,(\ff g a b cis d e) |
  f4-. f8.-. f16-. |
  f8( e) e8.-. f16-. |
  g8.-. g16-. g8.-. g16-. |
  g4( f8) r |
  f2\sf |
  e\sf |
  e4-. e-. |
  e16 f,( g a b cis d e) |
  f4-. f8.-. f16-. |
  f8( e) e8.-. f16-. |
  g8.-. g16-. g8.-. g16-. |
  g4( f8) r |
  f2\sf |
  e\sf |
  e4 e |
  e r |
  f2\sf |
  e\sf |
  e4 e |
  \repeat unfold 8 {e8. e16} |
  \repeat unfold 4 {c8-. c-. d-. d-.} |

  %D
  c4 r |
  a r |
  R2*18 |
  \crescHairpin
  g2\p\< |
  \crescTextCresc
  c |
  \dimHairpin
  c,\> |
  \dimTextDecresc
  f8\! r r4 |
  R2*36 |
  r4 f'~\ff |

  %E
  f2 |
  c' |
  c, |
  f4. c8-. |
  bes-. a-. g-. bes-. |
  a4. c8-. |
  bes-. a-. g-. bes-. |
  a-. g-. f-. a-. |
  g f ees g |
  f ees d f |
  ees d c ees |
  d c' c c |
  c f f f |
  e4 r |
  a,2\sf |
  d4-. d, |
  R2 |
  r8 c'-. f-. f,-. |
  r bes-. e-. e,-. |
  r a d4( |
  c8 b bes e) |
  a, d4 c8~ |
  c( bes) bes-. bes-. |
  bes e e g |
  g r c, c, |
  e' e, g' g, |
  bes'-. bes-. bes-. bes-. |
  bes f e f |
  e f e f |
  e4 r |
  R2 |
  r4 bes~\sf |
  bes g'~\sf |
  g4.\fermata

  %poco andante
  r8 |
  c,4\p c |
  c4.( d16 c) |
  bes4 bes8..(\sf a32) |
  a4. a8 |
  c4-.(\< c-.) |
  \dimHairpin
  c4.\sf\> f8 |
  f(\p c) c( b16 f')
  \crescHairpin
  << {s8\< s\> s\!} {f4( e8) r} >> |
  R2 |
  r8 c16( d) e-.( f-. g-. a-.) |
  bes8 r r4 |
  R2 |
  \crescTextCresc
  r4 bes8..(\< a32) |
  a4.\sf\> a8~ |
  a\p g4 f8~ |
  \crescHairpin
  << {s8\< s\> s\!} {f4( e8) r} >> |
  \repeat unfold 4 {\tuplet 3/2 {g,,16 bes c} \tuplet 3/2 {e c bes}} |
  \repeat unfold 2 {\tuplet 3/2 {bes c e} \tuplet 3/2 {g e c}} |
  \tuplet 3/2 {bes c e} \repeat unfold 3 {\tuplet 3/2 {g e c}} |
  \crescTextCresc
  \tuplet 3/2 {c\< f a} \tuplet 3/2 {c f a} \tuplet 3/2 {c a f} \tuplet 3/2 {c a f} |
  \tuplet 3/2 {d g bes} \tuplet 3/2 {d g bes} \tuplet 3/2 {d bes g} \tuplet 3/2 {d bes g} |
  \tuplet 3/2 {a c f} \tuplet 3/2 {a g f} \tuplet 3/2 {e d c} \tuplet 3/2 {bes a g} |
  a8 r r4 |
  c,16-.\p bes'8-> a16-. a-. g8-> f16-. |
  f-. e8-> f16-. g-. a-. bes-. c-. |
  cis-. d8-> c16-. c-. bes8-> a16-. |
  a-. g8-> fis16-. g-. gis-. a-. bes-. |
  b-.\< c8 c16-. r4 |
  cis16-. d8 d16-. r4 |
  \crescHairpin
  b16\p\< c8 c16 b\> c8 c16 |
  \crescTextCresc
  f,8\! r r f\ff |

  %F
  a4.\sf f8 |
  e4.\sf g8 |
  bes4.\sf g8 |
  f4.\sf a8 |
  c4-. c-. |
  c4.\sf a8 |
  c16( bes) g8-. bes16( a) f8-. |
  a4( g8) c,16( b) |
  c-. d-. e-. f-. g-. a-. bes-. a-. |
  bes8-. bes-. bes-. c,16( b) |
  c-. d-. e-. f-. g-. a-. bes-. a-. |
  bes4.( b8) |
  c4.\sf a8 |
  g4.\sf d'8 |
  f,4(\sf a8. g16) |

  %G
  f8\fp r a4(\p |
  c f) |
  e2~\< |
  e |
  f16\p f, f f f( a) a-. a-. |
  a( c) c-. c-. c( f) f-. f-. |
  e2(\< |
  ees |
  d8)\p r r4 |
  r16 f f f g8->( f16) r |
  R2 |
  \crescHairpin
  \dimHairpin
  \repeat unfold 2 {r16 f(\< g\> f)\!} |
  \crescTextCresc
  f4-.\< f-. |
  f2 |
  f4-. f-. |
  f2 |
  aes4-.\< aes-. |
  aes2 |
  aes4-.\f aes-. |
  aes2 |
  \once \override Staff.DynamicText.self-alignment-X = #LEFT
  b,4-.\semprePiuF b-. |
  d2 |
  c\ff |
  b4 b |
  c8 r r4 |
  R2*10 |

  %presto
  a'2~\ff |
  a16 g f e f e d c |
  d c b a bes a g f |
  e f g f e c d e |
  f8 r r4 |
  R2 |
  r8. f'16 a8.(\sf f16) |
  e8[ r16 g] bes8.(\sf g16) |
  \repeat tremolo 4 f16 a8.(\sf f16) |
  e16( g) g-. g-. bes8.(\sf g16) |
  f16( a) a-. a-. f8.(\sf a16) |
  g16 c, c c c8.\sf c16 |
  c16-. c-. c-. c-. c c c c |
  \repeat tremolo 4 c \repeat unfold 5 {\repeat tremolo 4 c\sf} |
  c16 f, g a bes\sf a bes b |
  c\sf b c cis d\sf cis d e |
  f8 d r bes |
  r g r c |
  r d\sf r bes |
  r g r c |
  f,16-. c-. f-. c-. f-. c-. a'-.\sf f-. |
  a-. f-. a-. f-. a f c'\sf a |
  c a f'\sf c f c a'\sf f |
  a f a\sf f a f a\sf f |
  \once \override Staff.DynamicText.self-alignment-X = #LEFT
  a2\semprePiuF |
  a |
  a16 f, g a bes c d e |
  f f, g a bes c d e |
  f4\ff r |
  f r |
  f8 r f r |
  f r f r |
  f r r4 |
  a8 r r4 |
  a8 r a r |
  a r a r |
  a16 f, g a bes c d e |
  f f, g a bes c d e |
  f8 r r4 |
  a8 r r4 |
  f4 r\fermata |
}
