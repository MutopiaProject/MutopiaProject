\version "2.26.0"

% Bars 14 to 17, also bars 64 to 67
lowerIA = {
  ees2 b,4 |
  c4 d d, |
  g,4 bes, d |
  g,4 bes, d |
}

% Bars 107 to 110, also bars 111 to 114
lowerIB = {
  g4 g, g |
  c4 r8 c' c' c' |
  bes4 r8 bes bes bes |
  % 110
  a4 d' d |
}

lowerI = {
  \globalI
  \clef bass
  % 1
  g4 bes d' |
  g4 bes d' |
  g4 r16 c' bes c' a c' f a |
  bes4 r8 bes g ees |
  a4 r16 a g a fis a d fis |
  g4 r8 g, bes, g, |
  c4 r8 c16 d ees8 c |
  d4 r8 d' d' d' |
  d'4 r8 d d d |
  % 10
  d4 r fis |
  g8 c d4 d, |
  g,2 r4 |
  g,2 d4 |
  \lowerIA
  g,4 r d |
  ees2 b,4 |
  % 20
  c4 d d, |
  g,4 r g |
  c4 r c8 ees |
  f4 r f, |
  bes,4 r bes,8 d |
  ees4 r8 ees ees ees |
  d4 r8 d d d |
  c4 f f, |
  bes,4 r8 bes, c d |
  ees4 r8 ees ees ees |
  % 30
  d4 r8 d d d |
  c4 f f, |
  bes,4 r r |
  ees2 ees4 |
  f4 r8 f f f |
  f4 r8 f f f |
  f4 f, f |
  bes,4 r8 bes, bes, bes, |
  bes,4 r8 bes, bes, bes, |
  bes,4 r8 d16 c bes,8 d |
  % 40
  ees4 r8 ees16 d c8 ees |
  f4 r8 a16 g f8 a |
  bes2 a4 |
  g2 f4 |
  ees2 d4 |
  c4. bes,8 a, g, |
  f,2.~ |
  f,16 f c a, f,8 f, f, f, |
  bes,8 ees f ees f f, |
  bes,4 d f |
  % 50
  bes,4 d f |
  bes,4 r16 ees' d' ees' c' ees' a c' |
  d'4 r8 d' b g |
  c'4 r16 c' bes c' a c' f a |
  bes4 r8 bes, d bes, |
  ees4 c c' |
  f4 f, f |
  bes,8 ees f4 f, |
  bes,2 f4 |
  g2 d4 |
  % 60
  ees4 f f, |
  bes,4 d f |
  bes,4 d f |
  bes,4 r d |
  \lowerIA
  g4 r8 g16 f ees f g ees |
  aes4 r8 a16 g f g a f |
  % 70
  bes4 r8 b16 a g a b g |
  c'4 f f |
  bes4 ees ees |
  aes4 d d |
  g2 f4 |
  ees2 b,4 |
  c2 bes4 |
  aes2 e4 |
  f2 ees4 |
  d2 a,4 |
  % 80
  bes,2 aes4 |
  g2 d4 |
  ees4 ees' d' |
  c'4 r r |
  d4 d' c' |
  b4 r r |
  c'4 c ees |
  f4 f, f, |
  f,4 f, f, |
  g,4 r8 g,16 g a, a b, b |
  % 90
  c4 r8 c g g, |
  c4 r8 c g g, |
  c8 f g f g g, |
  c4 c' bes |
  a4 f a |
  bes,4 bes a |
  g4 ees g |
  a,4 a g |
  fis4 d fis |
  g,4 bes, d |
  % 100
  g,4 bes, d |
  g4 c ees |
  f4 bes, d |
  ees4 a, c |
  d4 r8 d d d |
  d4 r8 d d d |
  d4 d' d |
  \lowerIB
  \lowerIB
  g4 g, g |
  c4 c c |
  c4 c c |
  d4 r8 d,16 d e, e fis, fis |
  g4 r8 g d' d |
  % 120
  g4 r8 g d' d |
  g8 c' d' c' d' d |
  g,4 r8 g, d d, |
  g,4 r8 g, d d, |
  g,8 bes, c, c d fis |
  g8 c d4 d, |
  g,2 r4 | \fine
}

figuresI = \figuremode {
  % 1
  s2.*9 |
  % 10
  s2.*3 |
  % 13
  s2 <_+>4 |
  <5>2 <6>4 |
  s4 <6 4> <5 _+> |
  s2.*2 |
  s2 <_+>4 |
  <5>2 <6>4 |
  % 20
  s4 <6 4> <5 _+> |
  s2.*9 |
  % 30
  s2.*10 |
  % 40
  s2.*10 |
  % 50
  s2.*9 |
  % 59
  <5>2 <6 5->4 |
  s4 <6 4> <5 3> |
  s2.*2 |
  % Figure clear of the stem
  s2 \once \override BassFigure.extra-offset = #'(0.4 . 0) <_+>4 |
  s2 <6 5>4 |
  s4 <6 4> <5 _+> |
  s2.*4 |
  % 70
  s2.*10 |
  % 80
  s2.*10 |
  % 90
  s2.*3 |
  % 93
  \bassFigureExtendersOn
  s4 <_->4 <_-> |
  <6 5>4 <6 5> <6 5> |
  <3>4 <3> <3> |
  <6 5>4 <6 5> <6 5> |
  <3 5->4 <3 5-> <3 5-> |
  <6 5>4 <6 5> <6 5> |
}
