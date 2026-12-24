\version "2.26.0"

% Bars 39 to 42, also bars 115 to 118, relative to the pitch before each use
fluteIIIA = {
  aes,16 g aes f' g, ees' |
  % 40
  f,16 bes d f, g ees' |
  aes,16 g aes f' g, ees' |
  f,16 bes d ees f g |
}

fluteIII = \relative c'' {
  \globalIII
  \tempo "Allegro"
  \repeat volta 2 {
    R4. |
    r16 aes' g f ees d |
    ees8 ees, ees |
    ees16 aes' g f ees d |
    ees8 bes' c |
    f,8 g8. aes32 bes |
    f8 g8. aes32 bes |
    f16 ees d c bes aes |
    g16 ees g bes ees bes |
    % 10
    c16 c' bes aes g f |
    g16 ees, g bes ees bes |
    c16 c' bes aes g f |
    g16 f ees f g aes |
    bes16 f d bes f' d |
    ees16 d c d ees f |
    g16 d bes g d' bes |
    c16 aes ees' c bes aes |
    bes16 g ees' bes aes g |
    aes16 g aes bes g aes |
    % 20
    f16 c' bes aes g f |
    g16 f' ees d c bes |
    a16 g' f ees d c |
    d8 d bes |
    c8 f r |
    r8 bes, g |
    a8 d r |
    r8 g, bes~ |
    bes8 f bes |
    a16 bes c8 bes |
    % 30
    g'16 aes g f ees d |
    ees16 f ees d c bes |
    a8 f' f |
    f4.~ |
    f4.~ |
    f4.~ |
    f8 c16 bes c d |
    ees16 d c ees d c |
    r16 bes d f, g ees' |
    \fluteIIIA
    aes16 g f aes g f |
    g16 f ees d c bes |
    a16 bes c ees d c |
    d16 ees f4~ |
    f16 c c ees d c |
    d16 ees f4~ |
    f16 c c ees d c |
    % 50
    d16 ees ees f f g |
    g16 a a bes bes bes, |
    g'16 ees \appoggiatura d8 c4 |
    bes16 c d4~ |
    d16 a a c bes a |
    bes16 c d4~ |
    d16 a a c bes a |
    bes16 d f4~ |
    f8 ees d |
    ees16 c \appoggiatura bes8 a4 |
    % 60
    bes4. |
  }
  \repeat volta 2 {
    R4. |
    r16 ees d c bes a |
    bes8 bes' bes,~ |
    bes16 ees d c bes a |
    bes8 f' g |
    c,8 d8. ees32 f |
    c8 d8. ees32 f |
    c8 f, f'~ |
    f16 aes g f ees d |
    % 70
    ees16 d ees f g8~ |
    g8 f16 ees d c |
    b8 c8. d32 ees |
    b8 c8. d32 ees |
    b16 g' g f f ees |
    ees8 e4 |
    r16 f f ees ees d |
    d8 d4 |
    ees8 ees, ees' |
    d8 d4\trill |
    % 80
    r16 g aes g f ees |
    f16 f g f ees d |
    ees8 r r |
    r8 a,4~ |
    a8 d, g16 f |
    ees8 ees'16 d c bes |
    a8 bes8. c32 d |
    a8 bes8. c32 d |
    a8 r r |
    r16 g' g f f ees |
    % 90
    ees8 e4 |
    r16 f f ees ees d |
    d16 d ees d c bes |
    c16 c d c bes a |
    bes8 bes4 |
    a8 a4 |
    g16 bes' bes a a g |
    \appoggiatura g8 fis4 g16 d |
    ees16 c \appoggiatura bes8 a4 |
    g16 bes c d ees f |
    % 100
    g4 r8 |
    r16 aes g f ees d |
    ees8 ees, ees |
    ees16 aes' g f ees d |
    ees16 bes ees g bes bes, |
    c16 bes' aes g aes c, |
    bes16 aes' g f g bes, |
    aes16 g' f ees f aes, |
    g8 r r |
    % 109
    R4.*3 |
    \barNumberCheck 112
    r16 bes ees des c bes |
    c16 des c bes aes g |
    f16 bes d f, g ees' |
    \fluteIIIA
    aes16 g f g aes f |
    % 120
    g8 ees ees |
    ees4.~ |
    ees4.~ |
    ees4.~ |
    ees8. f16 g aes |
    bes16 aes g bes aes g |
    aes8 c16 bes aes g |
    f16 ees d f ees d |
    ees16 f g4~ |
    g16 d d f ees d |
    % 130
    ees16 f g4~ |
    g16 d d f ees d |
    ees4.~ |
    ees16. aes32 aes8 g |
    f8 \appoggiatura ees8 d4 |
    ees8 bes4~ |
    bes16 f f aes g f |
    g16 aes bes4~ |
    bes16 f f aes g f |
    g16 bes ees d c bes |
    % 140
    c16 bes c d ees ees, |
    c'16 aes \appoggiatura g8 f4\trill |
  }
  \alternative {
    { ees4. | }
    { ees4.\fermata | }
  }
  \fine
}
