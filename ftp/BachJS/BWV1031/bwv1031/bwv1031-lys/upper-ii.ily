\version "2.26.0"

upperII = \relative c'' {
  \globalII
  bes,16 g' bes g fis g bes, g' bes g fis g |
  a,16 c ees c a c a c ees c a c |
  a16 d a' fis e fis d a' c a d, a' |
  r16 a g fis g d bes ees d c d bes |
  g16 g' bes g fis g c, c' ees c bes c |
  f,16 c' bes a bes f d bes' d bes a bes |
  g16 bes ees bes aes bes g bes c a bes g |
  a8 f r r4. |
  r16 f a c bes d c bes a g f ees |
  % 10
  d16 bes' d bes a bes d, bes' d bes a bes |
  c,16 ees g ees c ees c ees g ees c ees |
  c16 f c' a g a f c' ees c f, c' |
  bes8 r16 f g a bes c d bes f bes |
  bes16 g a e f g a bes c a d, a'~ |
  a16 fis g a bes c d d g f e d |
  c16 c f e d c bes c bes a g f |
  e16 gis a e f d cis4 d8 |
  e16 gis a e f d cis4 d8 |
  e8 a, r r4. |
  % 20
  R2. |
  r4 d'8 ees16 g fis g a g |
  d16 g fis g a g c, ees d c bes a |
  bes,16 g' bes g fis g bes, g' bes g fis g |
  a,16 c ees c a c a c ees c a c |
  a16 d a' fis e fis d a' c a d, a' |
  g8. f16 ees d c8 c'16 bes a g |
  fis4 g8 a16 cis d a bes g |
  fis4 g8 a16 cis d a bes g |
  fis16 e fis g a bes c8 bes a |
  % 30
  % Keeps the slur off the sharp of bar 30
  g4.~ g16. a32 \once \override Slur.details.accidental-collision = #1000 \appoggiatura g8 fis4 |
  r16 g bes g fis g bes, g' bes g fis g |
  r16 g fis g bes g g16. a32 fis4 |
  g2.\fermata |
  \fine
}
