\version "2.26.0"

\header {
  title = "Fugues on the Magnificat"
  mutopiatitle = "Fugues on the Magnificat I. 2."
  subtitle = "I. 2."
  composer = "Johann Pachelbel"
  mutopiacomposer = "PachelbelJ"
  mutopiainstrument = "Organ, Harpsichord, Piano"
  style = "Baroque"
  source = "Wien: Artaria, 1901 (Denkmäler der Tonkunst in Österreich, Jahrgang VIII/2, Bd. 17, ed. Hugo Botstiber and Max Seiffert)"
  license = "Creative Commons Public Domain Dedication 1.0"
  maintainer = "Yiyu Zhou"
}

% Transcribed from the Denkmäler der Tonkunst in Österreich edition,
% page 2 (Magnificat primi toni, fugue 2).  The edition gives no
% fingerings, and none are added here.

ped = \markup \concat { \musicglyph "pedal.Ped" \musicglyph "pedal.." }

upperOne = {
  R1*12 | % 1-12
  r4 d' a'4. a'8 | % 13
  f'4 d' a'8 b' c''4 | % 14
  b'2 a'4. b'8 | % 15
  c''2~ c''8 d''16 c'' b'8 a' | % 16
  b'4 e''4. a'8 d''4~ | % 17
  d''4 cis'' d''2 | % 18
  c''8 b'16 c'' a'2 gis'4 | % 19
  a'2 r | % 20
  r2 r4 a' | % 21
  d''4. d''8 cis''4 a' | % 22
  d''8 e'' f''4 e''2 | % 23
  d''2~ d''8 c'' bes' a' | % 24
  bes'4 f'8 g' a' c'' d'' e'' | % 25
  f''8 e'' f'' g''16 f'' e''2 | % 26
  d''8 e'' f'' g''16 f'' e''8 d'' e'' f''16 e'' | % 27
  d''8 e''16 f'' e''8 d'' c''2 | % 28
  b'2 a'8 e'' f'' g'' | % 29
  a''8 a' b' cis'' d'' f'' e''4 | % 30
  d''4. cis''8 d'' e'' f''4 | % 31
  e''4 cis''8 d''16 e'' f''8 e'' d''4~ | % 32
  d''4 c''2 bes'4 | % 33
  a'2 bes' | % 34
  a'2 a'~ | % 35
  a'4. b'8 c''4. b'16 a' | % 36
  d''2. cis''4 | % 37
  d''4. c''8 bes'2 | % 38
  a'2~ a'8 g'16 f' e'8 a' | % 39
  fis'1\fermata | % 40
}

upperTwo = {
  r4 a d'4. d'8 | % 1
  cis'4 a d'8 e' f'4 | % 2
  e'2 d' | % 3
  cis'8 d' e'4 d'8 e' f' g'16 f' | % 4
  e'4 a'2 gis'4 | % 5
  a'4 e'8 f' g' f'16 g' a'8 g' | % 6
  f'2 e' | % 7
  f'8 e' f' g' a'4. g'8 | % 8
  f'4 e'8 d' g'2 | % 9
  fis'8 d' g'4. f'16 e' f'4~ | % 10
  f'8 c' d' c' bes a bes c'16 bes | % 11
  a8 c' f'2 e'4~ | % 12
  e'4 d' e'2 | % 13
  d'2 e' | % 14
  f'4 e'8 d' cis'4 a~ | % 15
  a8 b c' d' e'4 fis' | % 16
  g'8 g' f' e' f'4. f'8 | % 17
  e'2 f' | % 18
  e'4. f'16 e' d'8 c' d' e'16 d' | % 19
  cis'8 e' f' g' a'4 g' | % 20
  f'4 e'4. a8 d'4~ | % 21
  d'8 f' e' d' e'2 | % 22
  d'2. c'4 | % 23
  bes2 a | % 24
  g4 r r2 | % 25
  r4 d' a'4. a'8 | % 26
  f'4 d' a'8 b' c''4 | % 27
  b'2~ b'8 e' a'4~ | % 28
  a'4 gis' a' g' | % 29
  f'4 e' d'8 a' g'4 | % 30
  f'8 g'16 f' e'4 f'8 g' a'4~ | % 31
  a'2 a' | % 32
  g'2 fis'4 g'~ | % 33
  g'8 f'16 e' f'4. f'8 e' d' | % 34
  cis'4 d'2 cis'4 | % 35
  d'8 e' f'4 e'2 | % 36
  d'4. e'8 f'4 e' | % 37
  d'2~ d'8. f'16 e'8 d' | % 38
  cis'4 d'2 cis'4 | % 39
  d'1 | % 40
}

lowerOne = {
  \oneVoice
  R1*2 | % 1-2
  \voiceOne
  r2 r4 d | % 3
  a4. a8 f4 d | % 4
  a8 b c'4 b2 | % 5
  a8 b cis' d' e'2~ | % 6
  e'8 a d'2 cis'4 | % 7
  d'2 e'8 d' cis'4 | % 8
  d'2. c'4~ | % 9
  c'4 bes a2~ | % 10
  a2 g | % 11
  a2 g | % 12
  f8 e f g16 f e2 | % 13
  d8 e f4 e a~ | % 14
  a4 gis a r | % 15
  R1 | % 16
  r2 r4 d | % 17
  a4. a8 f4 d | % 18
  a8 b c'4 b2 | % 19
  a4 g f8 a bes c' | % 20
  d'8 d g4 f2 | % 21
  bes2 a | % 22
  f8 e d4 g a~ | % 23
  a4 g2 fis4 | % 24
  g8 f16 e d8 e f4 e | % 25
  d2. cis4 | % 26
  d2 r | % 27
  R1*3 | % 28-30
  r4 a d'4. d'8 | % 31
  cis'4 a d'8 e' f'4 | % 32
  e'2 d'~ | % 33
  d'4. d8 g2~ | % 34
  g8 f f e16 d e2 | % 35
  d2 e4 a~ | % 36
  a4 gis a2~ | % 37
  a8 d a2 g8 f | % 38
  e4 f e a~ | % 39
  a1 | % 40
}

lowerTwo = {
  s1*2 | % 1-2
  R1*4 | % 3-6
  r2 r4 a, | % 7
  d4. d8 cis4 a, | % 8
  d8 e f4 e2 | % 9
  d2~ d4. e8 | % 10
  f2. e4 | % 11
  f4. a,8 b,4 cis | % 12
  d2. cis4 | % 13
  d2 c4 a, | % 14
  d4 e a, r | % 15
  R1*19 | % 16-34
  r4 d,-\ped a,4. a,8 | % 35
  f,4 d, a,8 b, c4 | % 36
  b,2 a,4. g,8 | % 37
  fis,2 g,~ | % 38
  g,4 f,8 g, a,2 | % 39
  d,1\fermata | % 40
}

\score {
  \new PianoStaff <<
    \new Staff = "upper" \with {
      midiInstrument = "church organ"
    } <<
      \clef treble
      \key c \major
      \time 4/4
      \new Voice { \voiceOne \upperOne \fine }
      \new Voice { \voiceTwo \upperTwo }
    >>
    \new Staff = "lower" \with {
      midiInstrument = "church organ"
    } <<
      \clef bass
      \key c \major
      \time 4/4
      \new Voice { \voiceOne \lowerOne }
      \new Voice { \voiceTwo \lowerTwo }
    >>
  >>
  \layout { }
  \midi {
    \tempo 4 = 60
  }
}
