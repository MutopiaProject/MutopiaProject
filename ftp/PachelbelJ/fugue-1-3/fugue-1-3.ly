\version "2.26.0"

\header {
  title = "Fugues on the Magnificat"
  mutopiatitle = "Fugues on the Magnificat I. 3."
  subtitle = "I. 3."
  composer = "Johann Pachelbel"
  mutopiacomposer = "PachelbelJ"
  mutopiainstrument = "Organ, Harpsichord, Piano"
  style = "Baroque"
  source = "Wien: Artaria, 1901 (Denkmäler der Tonkunst in Österreich, Jahrgang VIII/2, Bd. 17, ed. Hugo Botstiber and Max Seiffert)"
  license = "Creative Commons Public Domain Dedication 1.0"
  maintainer = "Yiyu Zhou"
}

% Transcribed from the Denkmäler der Tonkunst in Österreich edition,
% pages 3 and 4 (Magnificat primi toni, fugue 3).  The edition gives no
% fingerings, and none are added here.  In bar 12 the edition prints the
% first note of the lower staff as a plain crotchet, which leaves the bar
% a quaver short; the missing dot is restored here.

upper = {
  R1. | % 1
  R1. | % 2
  a'4 a'8 e''4 e''8 e'' a' d'' d'' g' c'' | % 3
  c''8 f' b' b' e' a' a'4 gis'8 a'4. | % 4
  f'8 bes'16 a' g' f' g'8 c''16 bes' a' g' a'8 f''16 e'' d'' c'' b'8 e''16 d'' c'' b' | % 5
  c''4. r8 c''16 d'' e'' c'' f'' e'' f'' g'' f'' g'' e'' d'' e'' f'' e'' f'' | % 6
  d''16 c'' d'' e'' d'' e'' c'' b' c'' d'' c'' d'' b' a' b' c'' b' d'' cis''4 d''8 | % 7
  e''4 a'8 g' a' e' f'4. r4. | % 8
  d'4 d'8 a'4 a'8 a' d' g' g' c' f' | % 9
  f'8 b e' e' a d' d'4 cis'8 d'4. | % 10
  s1. | % 11
  f'4 f'8 c''4 c''8 c'' f' bes' bes' e' a' | % 12
  a'8 d' g' g' c' f' f'4 e'8 f'4. | % 13
  r8 d'16 e' f' d' g'4. r8 e'16 f' g' f' e'8 d' c' | % 14
  c''4. r8 e'16 f' g' e' a' g' a' b' a' b' g' f' g' a' g' a' | % 15
  f'16 e' f' g' f' g' e' d' e' f' e' f' d' c' d' e' d' f' e' f' e' d' c'8 | % 16
  r4. g'16 a' g' f' e'8 r2. | % 17
  a'4 a'8 e''4 e''8 e'' a' d'' d'' g' c'' | % 18
  c''8 f' b' b' e' a' a'4 gis'8 a'4. | % 19
  fis'8 d' fis' g'4. r8 e'16 f' g' e' f'4. | % 20
  d'8 e' f'~ f' bes' e'~ e' a' d' e' f' d' | % 21
  cis'8 d' e' a a' e' f'4. r8 f'16 g' a' f' | % 22
  bes'16 a' bes' c'' bes' c'' a' g' a' bes' a' bes' g' f' g' a' g' a' f' e' f' g' f' g' | % 23
  e'16 d' e' f' e' g' f'4. r4. r4 a'8 | % 24
  g'16 f' g' a' g' a' f' e' f' g' f' g' e' d' e' f' e' f' d'4 d''8 | % 25
  c''16 bes' c'' d'' c'' d'' bes' a' bes' c'' bes' c'' a' g' a' bes' a' bes' g' f' g' a' g' a' | % 26
  f'16 e' f' g' f' g' e'4.~ e'8 a d'~ d' e' cis' | % 27
  d'1.\fermata | % 28
}

lower = {
  d'4 d'8 a'4 a'8 a' d' g' g' c' f' | % 1
  f'8 b e' e' a d' d'4 cis'8 d'4. | % 2
  r4. r8 c'16 d' e' c' f' e' f' g' f' g' e' d' e' f' e' f' | % 3
  d'16 c' d' e' d' e' \clef bass c' b c' d' c' d' b a b c' b d' cis'8 a cis' | % 4
  d'4. e'4. f'4. r4. | % 5
  a4 a8 e'4 e'8 e' a d' d' g c' | % 6
  c'8 f b b e a a4 gis8 a e' d' | % 7
  cis'4 d'8 e'4 cis'8 d'4 a8 g4. | % 8
  f4. r8 f16 g a f bes a bes c' bes c' a g a bes a bes | % 9
  g16 f g a g a f e f g f g e d e f e g fis8 d16 e fis d | % 10
  <<
    { b8 g16 a b g c'4. a4. r4. } \\
    { g4. e8 c16 d e c f8 a, bes, c g e }
  >> | % 11
  f4. r8 a16 bes c' a d' c' d' e' d' e' c' bes c' d' c' d' | % 12
  bes16 a bes c' bes c' a g a bes a bes g f g a g bes a8 f16 g a f | % 13
  bes4. r8 g16 a bes g c'4. r4. | % 14
  c4 c8 g4 g8 g c f f b, e | % 15
  e8 a, d d g, c c4 b,8 c4. | % 16
  e16 f e d c8 r4. g16 a g f e8 c'16 d' c' b a8 | % 17
  c16 d c b, a,8 r8 c16 d e c f e f g f g e d e f e f | % 18
  d16 c d e d e c b, c d c d b, a, b, c b, d cis8 a, cis | % 19
  d4. r8 b16 c' d' b c'4. r8 a16 bes c' a | % 20
  bes4 a8 g4. f4. g4. | % 21
  a4. r4. d4 d8 a4 a8 | % 22
  a8 d g g c f f b, e e a, d | % 23
  d4 cis8 d4 a8 g16 f g a g a f e f g f g | % 24
  e16 d e f e f d4 d'8 c'16 bes c' d' c' d' bes a bes c' bes c' | % 25
  a16 g a bes a bes g f g a g a f e f g f g e d e f e f | % 26
  d8 a d' g16 f g a g a f4. e4. | % 27
  d1.\fermata | % 28
}

\score {
  \new PianoStaff <<
    \new Staff = "upper" \with {
      midiInstrument = "church organ"
    } {
      \clef treble
      \key c \major
      \time 12/8
      \upper
      \fine
    }
    \new Staff = "lower" \with {
      midiInstrument = "church organ"
    } {
      \clef treble
      \key c \major
      \time 12/8
      \lower
    }
  >>
  \layout { }
  \midi {
    \tempo 4. = 52
  }
}
