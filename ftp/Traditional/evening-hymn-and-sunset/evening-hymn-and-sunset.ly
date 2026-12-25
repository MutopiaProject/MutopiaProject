\version "2.26.0"

\header {
  title = "Evening Hymn and Sunset"
  arranger = "arr. Peter Bray"

  mutopiacomposer = "Traditional"
  mutopiaarranger = "Peter Bray"
  mutopiainstrument = "Bugle, Piano"
  style = "Hymn"
  source = "Peter Bray, Evening Hymn and Sunset, for bugle and piano"
  license = "CC0-1.0"
  maintainer = "Yiyu Zhou"
  moreInfo = "The bugle plays the Sunset call, written for bugle in B-flat."
}

global = {
  \time 4/4
  \tempo "Andante" 4 = 72
  s1*28 |
  \fine
}

pianoGlobal = {
  \key bes \major
  \global
}

% Written pitch
bugle = {
  \transposition bes
  R1*7 | % 1-7
  \barNumberCheck 8
  r2 r4 g''8.\mf g''16 | % 8
  g''4 e''8. e''16 e''4 c''8. c''16 | % 9
  c''4 g'8. g'16 g'4\fermata g'8. g'16 | % 10
  c''4 g'8. c''16 e''4 c''8. e''16 | % 11
  g''8 g'' e'' c'' g'4 g''8. g''16 | % 12
  g''4 e''8. e''16 e''4 c''8. c''16 | % 13
  c''4 g'8. g'16 g'4 r8 g'16 g' | % 14
  g'8 c'' e'' g'' g'8 g'16 g' g'8 g' | % 15
  c''4 c''8. c''16 c''4 g'8.\mf g'16 | % 16
  g'4 c''8 c'' g'4 e''8 e'' | % 17
  c''2\< r4 g''8. g''16 | % 18
  g''4\f e''8 c'' g''4 e''8 c'' | % 19
  e''8-> g''-> e''-> c''-> g'4->\fermata g''8. g''16 | % 20
  g''4\> e''8. e''16 e''4 c''8. c''16 | % 21
  c''4 g'8. g'16 g'4 r8\! g'16 g' | % 22
  g'8 c'' e'' g'' g'8 g'16 g' g'8 g' | % 23
  c''4 c''8. c''16 c''2 | % 24
  R1*4 | % 25-28
}

soprano = {
  c''4 bes'8 a' bes'4 g' | % 1
  g'4 f'8 ees' f'4 f'8 a' | % 2
  bes'4 a'8 g' f'4 g'8 bes' | % 3
  d''8 c'' bes' f' f'4 c'' | % 4
  c''4 bes'8 a' bes'4 c'' | % 5
  g'4 f'8 ees' f'2 | % 6
  f'8 bes' d'' c'' bes' f' g' a' | % 7
  bes'1\fermata | % 8
  c''4 bes'8 a' bes'4 g' | % 9
  g'4 f'8 ees' f'4\fermata f'8 a' | % 10
  bes'4 a'8 g' f'4 g'8 bes' | % 11
  d''8 c'' bes' f' f'4 c'' | % 12
  c''4 bes'8 a' bes'4 g' | % 13
  g'4 f'8 ees' f'2 | % 14
  f'8 bes' d'' c'' bes' f' g' a' | % 15
  bes'2.\fermata r4 | % 16
  f'4 f'8 g' f'4 bes'8 a' | % 17
  bes'2. f'4 | % 18
  f'4 g' f' f' | % 19
  d''8-> f''-> d''-> bes'-> a'2->\fermata | % 20
  c''4 bes'8 a' bes'4 g' | % 21
  g'4 f'8 ees' f'2 | % 22
  f'8 bes' d'' c'' bes' f' g' a' | % 23
  bes'1 | % 24
  c''4 bes'8 a' bes'4 g' | % 25
  g'4 f'8 ees' f'2 | % 26
  f'8 bes' d'' f'' bes'4 a' | % 27
  bes'1 | % 28
}

alto = {
  a'4 f' g' ees' | % 1
  ees'4 d' c' c' | % 2
  ees'4 f' d' ees' | % 3
  f'4 d' c' a' | % 4
  a'4 f' g' g' | % 5
  ees'4 d' c'2 | % 6
  d'4 f'8 d' d'4 c' | % 7
  <d' f'>1 | % 8
  a'4 f' g' ees' | % 9
  ees'4 d' c' c' | % 10
  ees'4 f' d' ees' | % 11
  bes'2 c'4 a' | % 12
  a'4 f' g' c' | % 13
  ees'4 d' c'2 | % 14
  d'4 f'8 d' d'4 c' | % 15
  <d' f'>2. r4 | % 16
  c'4 d' f' ees' | % 17
  bes8 c' d' ees' f'4 f' | % 18
  c'4 d' c' d' | % 19
  bes'8-> c''-> bes'-> d'-> c'2-> | % 20
  a'4 f' g' ees' | % 21
  ees'4 d' c'2 | % 22
  d'4 f'8 d' d'4 c' | % 23
  f'1 | % 24
  a'4 f' g' ees' | % 25
  ees'4 d' c'2 | % 26
  d'4 f'8 d' d'4 f' | % 27
  f'1 | % 28
}

tenor = {
  f'4 d' d' c' | % 1
  bes4 bes a a | % 2
  g4 f bes ees' | % 3
  bes2 a4 d' | % 4
  f'4 d' ees'8 d' c'4 | % 5
  bes4 bes a2 | % 6
  bes4 bes8 a bes4 a | % 7
  bes1\fermata | % 8
  f'4 d' d' c' | % 9
  bes4 bes a a | % 10
  g4 f bes ees' | % 11
  bes2 a4 d' | % 12
  f'4 d' ees' c' | % 13
  bes4 bes a2 | % 14
  bes4 bes8 a bes4 a | % 15
  bes2.\fermata r4 | % 16
  a4 bes a bes | % 17
  d'1 | % 18
  a4 bes a bes | % 19
  f8-> a-> f-> f-> f2-> | % 20
  f'4 d' d' c' | % 21
  bes4 bes a2 | % 22
  bes4 bes8 a bes4 a | % 23
  d'1 | % 24
  f'4 d' d' c' | % 25
  bes4 bes a2 | % 26
  bes4 bes8 a bes4 c'8 ees' | % 27
  <bes d'>1 | % 28
}

bass = {
  f,4 bes, g, c | % 1
  ees,4 f, f, f, | % 2
  ees,4 a, bes, ees, | % 3
  bes,2 f,4 f, | % 4
  f,4 bes, g, ees, | % 5
  ees,4 f, f,2 | % 6
  bes,4 ees,8 f, f,4 f, | % 7
  bes,,1 | % 8
  f,4 bes, g, c | % 9
  ees,4 f, f,\fermata f, | % 10
  ees,4 a, bes, ees, | % 11
  bes,2 f,4 f, | % 12
  f,4 bes, g, ees, | % 13
  ees,4 f, f,2 | % 14
  bes,4 ees,8 f, f,4 f, | % 15
  bes,,2. r4 | % 16
  f,4 bes, f, g, | % 17
  bes,,1 | % 18
  f,4 g, f, f, | % 19
  bes,,8 f, bes, bes,, f,2\fermata | % 20
  f,4 bes, g, c | % 21
  ees,4 f, f,2 | % 22
  bes,4 ees,8 f, f,4 f, | % 23
  bes,1 | % 24
  f,4 bes, g, c | % 25
  ees,4 f, f,2 | % 26
  bes,4 ees,8 f, f,4 f, | % 27
  bes,,1 | % 28
}

pianoDynamics = {
  s1\p | % 1
  s1 | % 2
  s1\< | % 3
  s1*3 | % 4-6
  \barNumberCheck 7
  s1\! | % 7
  s1 | % 8
  s1\p | % 9
  s1 | % 10
  s1\< | % 11
  s1*3 | % 12-14
  \barNumberCheck 15
  s1\! | % 15
  s1 | % 16
  s1\mf | % 17
  s1\< | % 18
  s1\f | % 19
  s1 | % 20
  s1\p | % 21
  s1*2 | % 22-23
  \barNumberCheck 24
  s1\> | % 24
  s1\p | % 25
  s1*2 | % 26-27
  \barNumberCheck 28
  s1\> <>\! | % 28
}

bugleStaff = \new Staff \with {
  instrumentName = "Bugle"
  midiInstrument = "trumpet"
} << \global \bugle >>

upper = <<
  \new Voice = "soprano" { \voiceOne << \pianoGlobal \soprano >> }
  \new Voice = "alto" { \voiceTwo << \pianoGlobal \alto >> }
>>

lower = <<
  \new Voice = "tenor" { \voiceOne << \pianoGlobal \tenor >> }
  \new Voice = "bass" { \voiceTwo << \pianoGlobal \bass >> }
>>

\score {
  <<
    \bugleStaff
    \new PianoStaff \with { instrumentName = "Piano" } <<
      \new Staff = "upper" \upper
      \new Dynamics \pianoDynamics
      \new Staff = "lower" \with { \clef bass } \lower
    >>
  >>
  \layout { }
}

\score {
  <<
    \bugleStaff
    \new PianoStaff \with { midiInstrument = "acoustic grand" } <<
      \new Staff = "upper" << \upper \pianoDynamics >>
      \new Staff = "lower" << \lower \pianoDynamics >>
    >>
  >>
  \midi {
    % Each piano dynamic applies to both voices of each hand.
    \context {
      \Voice
      \remove "Dynamic_performer"
    }
    \context {
      \Staff
      \consists "Dynamic_performer"
    }
  }
}
