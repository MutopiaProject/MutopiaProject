\version "2.26.0"

% Bars 1 to 4, also bars 100 to 103, relative to the pitch before each use
upperIIIA = {
  r16 ees g bes ees bes |
  c16 c' bes aes g f |
  g16 ees, g bes ees bes |
  c16 c' bes aes g f |
}

% Bars 38 to 42, also bars 114 to 118, relative to the pitch before each use
upperIIIB = {
  d8 bes bes |
  bes4.~ |
  % 40
  bes4.~ |
  bes4.~ |
  bes8 bes16 c d ees |
}

upperIII = \relative c' {
  \globalIII
  \repeat volta 2 {
    \upperIIIA
    g16 bes aes g f ees |
    d8 ees8. f32 g |
    d8 ees8. f32 g |
    d16 c bes aes g f |
    ees4 bes'16 g |
    % 10
    ees16 aes' g f ees d |
    ees8 ees, ees |
    ees16 aes' g f ees d |
    ees8 g ees |
    f8 bes r |
    r8 ees, c |
    d8 g r |
    r8 c, ees~ |
    ees8 bes ees |
    d16 ees f8 ees |
    % 20
    d8 r r |
    R4. |
    R4. |
    r16 f, bes c d ees |
    f16 c a f c' a |
    bes16 a g a bes c |
    d16 a f d a' f |
    g16 ees bes' g f ees |
    f16 d bes' f ees d |
    ees16 d ees f d ees |
    % 30
    c8 c' r |
    g'16 aes g f ees d |
    c16 f a c, d bes' |
    ees,16 d ees c' d, bes' |
    c,16 f a c, d bes' |
    ees,16 d ees c' d, bes' |
    c,16 f a g a bes |
    c16 bes a g f ees |
    \upperIIIB
    f16 ees d f ees d |
    ees8 g16 f ees d |
    c16 bes a c bes a |
    bes16 c d4~ |
    d16 a a c bes a |
    bes16 c d4~ |
    d16 a a c bes a |
    % 50
    bes4.~ |
    bes16. ees32 ees8 d |
    c8 \appoggiatura bes8 a4 |
    d16 ees f4~ |
    f16 c c ees d c |
    d16 ees f4~ |
    f16 c c ees d c |
    d16 f bes a g f |
    g16 f g a bes8 |
    g16 ees \appoggiatura d8 c4 |
    % 60
    bes4. |
  }
  \repeat volta 2 {
    r16 bes, d f bes f |
    g16 g' f ees d c |
    d16 bes, d f bes f |
    g16 g' f ees d c |
    d16 f ees d c bes |
    a8 bes8. c32 d |
    a8 bes8. c32 d |
    a4 r8 |
    r8 d4~ |
    % 70
    d8 g, c16 bes |
    aes8 aes'16 g f ees |
    d8 ees8. f32 g |
    d8 ees8. f32 g |
    d8 r r |
    r16 c' c bes bes aes |
    aes8 a4 |
    r16 bes bes aes aes g |
    g16 g aes g f ees |
    f16 f g f ees d |
    % 80
    ees8 ees, ees' |
    d8 d4\trill |
    r8 c, c'~ |
    c16 ees d c bes a |
    bes16 a bes c d8~ |
    d8 c16 bes a g |
    fis8 g8. a32 bes |
    fis8 g8. a32 bes |
    fis16 d' d c c bes |
    bes8 b4 |
    % 90
    r16 c c bes bes a |
    a4. |
    bes4. |
    a8 a4 |
    r16 d ees d c bes |
    c16 c d c bes a |
    bes16 d d c c bes |
    \appoggiatura bes8 a4 g8~ |
    % Keeps the slur off the sharp of bar 98
    g16 a \once \override Slur.details.accidental-collision = #1000 \appoggiatura g8 fis4 |
    g4 r8 |
    % 100
    \upperIIIA
    g4 r8 |
    R4. |
    R4. |
    R4. |
    r16 bes, ees g bes bes, |
    c16 bes' aes g aes c, |
    % 110
    bes16 aes' g f g bes, |
    aes16 g' f ees f aes, |
    g8. bes16 aes g |
    aes16 ees' aes g f ees |
    \upperIIIB
    f16 ees d ees f d |
    % 120
    r16 ees g bes, c aes' |
    des,16 c des bes' c, aes' |
    bes,16 ees g bes, c aes' |
    des,16 c des bes' c, aes' |
    bes,16 ees g aes bes c |
    des16 c bes des c bes |
    c16 bes aes g f ees |
    d16 ees f aes g f |
    g16 aes bes4~ |
    bes16 f f aes g f |
    % 130
    g16 aes bes4~ |
    bes16 f f aes g f |
    g16 aes aes bes bes c |
    c16 d, d ees ees bes |
    c16. aes'32 \appoggiatura g8 f4 |
    ees8 g,4~ |
    g16 d d f ees d |
    ees16 f g4~ |
    g16 d d f ees d |
    ees8 bes'4~ |
    % 140
    bes8 aes g |
    aes16 f \appoggiatura ees8 d4 |
  }
  \alternative {
    { ees4. | }
    { ees4.\fermata | }
  }
  \fine
}
