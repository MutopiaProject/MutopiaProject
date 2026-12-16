\version "2.26.0"

violinI = {
  \globalI
  \clef treble
  R2.*12 |
  \barNumberCheck 13
  r8 d''8 bes''8 a''4 g''16 fis'' |
  g''8 g' g'' f''4 ees''16 d'' |
  ees''8 g' g'4 fis'8 c'' |
  bes'16 a' g'8 r4 r |
  R2. |
  r8 d''8 bes''8 a''4 g''16 fis'' |
  g''8 g' g'' f''4 ees''16 d'' |
  % 20
  ees''8 g' g'4 fis'8 c'' |
  bes'8 bes'16 a' bes'8 g'16 a' bes' d'' g''8~ |
  g''16 f'' ees'' d'' ees''8 c''16 d'' ees''8 g'' |
  r8 a'16 g' a'8 f'16 g' a' c'' f''8~ |
  f''16 ees'' d'' c'' d''8 bes'16 c'' d''8 f'' |
  r8 bes' bes''2~ |
  bes''8 bes' bes''2~ |
  bes''4 a''2 |
  bes''4 r r |
  r16 bes' ees'' bes' g' bes' ees' bes' g' bes' ees' bes' |
  % 30
  f' bes' d'' bes' f' bes' d' bes' f' bes' d' bes' |
  ees' d'' ees'' d'' c'' bes' c'' d'' c'' d'' ees'' f'' |
  d''8 bes'16 a' bes' c'' d'' ees'' f'' ees'' f'' d'' |
  ees''16 f'' ees'' d'' ees'' f'' g''8~ g''16 f'' ees'' d'' |
  c'' a' f'8 r bes'16 g'' a' f'' g' e'' |
  f' g' a'8 r bes'16 g'' a' f'' g' e'' |
  f' g' a' bes' c''8 a' f'4 |
  r16 f'' bes'' a'' bes'' f'' g'' ees'' f'' d'' ees'' c'' |
  d'' f'' bes'' a'' bes'' f'' g'' ees'' f'' d'' ees'' c'' |
  d'' c'' d'' ees'' f''2~ |
  % 40
  f''16 bes' c'' d'' ees'' f'' g'' f'' ees'' d'' c'' bes' |
  a'16 g' a' bes' c''2 |
  f'8 f'' d'' bes' c'' f' |
  r8 d'' bes' g' a' d' |
  r8 bes' g' ees' f' bes' |
  ees''2.~ |
  ees''8 c''16 bes' c''8 ees''16 d'' ees''8 c'''16 bes'' |
  c'''4~ c'''16 bes'' a'' g'' f'' ees'' d'' c'' |
  d'' bes'' g'' ees'' d''4 c''\trill |
  bes'4 r r |
  % 50
  R2.*8 |
  \barNumberCheck 58
  r8 f''8 d'''8 c'''4 bes''16 a'' |
  bes''8 bes' bes'' aes''4 g''16 f'' |
  % 60
  g''8 bes' bes'4( a'8) ees'' |
  d''16 c'' bes'8 r4 r |
  R2. |
  r8 d''8 bes''8 a''4 g''16 fis'' |
  g''8 g' g'' f''4 ees''16 d'' |
  % Keeps the slur off the sharp of bar 65
  ees''8 g' g'4-\tweak details.accidental-collision #1000 ( fis'8) c'' |
  bes'16 a' g'8 r4 r |
  R2. |
  r16 g' bes' d'' ees''8 ees'' ees'' ees'' |
  ees''16 aes' c'' ees'' f''8 f'' f'' f'' |
  % 70
  f''16 bes' d'' f'' g''8 g'' g'' g'' |
  g''8 c''4 aes''16 g'' f'' g'' aes''8 |
  r8 bes'4 g''16 f'' ees'' f'' g''8 |
  r8 aes'4 f''16 ees'' d'' ees'' f''8 |
  r8 g' b' d'' g''4~ |
  g''8 g' c'' ees'' g''4~ |
  g''8 c'' e'' g'' c'''4~ |
  c'''8 c'' f'' aes'' c'''4~ |
  c'''8 f' a' c'' f''4~ |
  f''8 f' bes' d'' f''4~ |
  % 80
  f''8 bes' d'' f'' bes''4~ |
  bes''8 bes' ees'' g'' bes''4 |
  r8 g'4 bes'8 ees'' g'' |
  aes'4 r r |
  r8 f'4 aes'8 d'' f'' |
  g'4 r g''~ |
  g''16 f'' ees''8~ ees''16 d'' c''8~ c''16 bes' a' g' |
  f'8 aes''16 g'' aes''8 f''16 e'' f''8 des''16 c'' |
  des''8 f'' r f''16 g'' aes'' g'' f'' ees'' |
  d''16 ees'' f'' aes'' aes''4 g''8 f'' |
  % 90
  ees''16 f'' g'' aes'' g'' f'' ees'' g'' f'' ees'' d'' f'' |
  ees''16 f'' g'' aes'' g'' f'' ees'' g'' f'' ees'' d'' f'' |
  ees''16 c'' aes'' g'' ees''4 d'' |
  c''16 d'' ees'' g'' ees'' d'' ees'' g'' ees'' d'' ees'' g'' |
  c'' c''' c''' bes'' bes'' a'' a'' g'' g'' f'' f'' ees'' |
  d'' c'' d'' f'' d'' c'' d'' f'' d'' c'' d'' f'' |
  bes' bes'' bes'' a'' a'' g'' g'' f'' f'' ees'' ees'' d'' |
  c''16 bes' c'' ees'' c'' bes' c'' ees'' c'' bes' c'' ees'' |
  a' a'' a'' g'' g'' fis'' fis'' ees'' ees'' d'' d'' c'' |
  bes'16 a' g'8 r4 r |
  % 100
  R2.*4 |
  \barNumberCheck 104
  r4 r8 g''16 e'' fis'' d'' e'' cis'' |
  d''4 r8 g''16 e'' fis'' d'' e'' cis'' |
  d''4~ d''16 e'' fis'' g'' a'' g'' a'' fis'' |
  g''4~ g''16 a'' b'' c''' d''' c''' d''' b'' |
  c'''16 g'' c'' d'' ees'' g'' c'' d'' ees'' d'' ees'' c'' |
  d''16 g'' bes' c'' d'' g'' bes' c'' d'' c'' d'' bes' |
  % 110
  c''16 bes' a' g' a' g' a' bes' a' bes' c'' d'' |
  bes'16 a' g' a' bes' c'' d'' c'' bes' a' g' f' |
  ees'8 g' g''2~ |
  g''8 g' g''2~ |
  g''4 fis''2 |
  g''4 r b' |
  c''8 ees''16 d'' ees''8 g''16 f'' g''8 ees''16 d'' |
  ees''8 c''16 bes' c''8 c''16 bes' aes' bes' c'' bes' |
  a'16 fis' a' c'' c''4( bes'8) a' |
  g'16 a' bes' c'' bes' a' g' bes' a' g' fis' a' |
  % 120
  g'16 a' bes' c'' bes' a' g' bes' a' g' fis' a' |
  g'8. a'16 g'4 a' |
  bes'16 c'' d'' ees'' d'' c'' bes' d'' c'' bes' a' c'' |
  bes'16 c'' d'' ees'' d'' c'' bes' d'' c'' bes' a' c'' |
  bes'16 d'' g'' f'' ees'' c'' a'' g'' fis'' ees'' d'' c'' |
  bes'16 g'' ees'' c'' bes'4 a' |
  g'2 r4 | \fine
}
