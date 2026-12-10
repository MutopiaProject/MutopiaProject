\version "2.26.0"

\header {
  title = "Fugues on the Magnificat"
  subtitle = "I. 1."
  composer = "Johann Pachelbel"
  mutopiatitle = "Fugues on the Magnificat I. 1."
  mutopiacomposer = "PachelbelJ"
  mutopiainstrument = "Piano"
  style = "Baroque"
  source = "Wien: Artaria, 1901 (Denkmäler der Tonkunst in Österreich, Jahrgang VIII/2, Bd. 17, ed. Hugo Botstiber and Max Seiffert)"
  license = "Creative Commons Public Domain Dedication 1.0"
  maintainer = "Yiyu Zhou"
}

% Transcribed from the Denkmäler der Tonkunst in Österreich edition,
% page 1 (Magnificat primi toni, fugue 1).  The edition gives no
% fingerings, and none are added here.  The parenthesized trill in bar 28
% is printed so in the edition.

ped = \markup \concat { \musicglyph "pedal.Ped" \musicglyph "pedal.." }

upperOne = {
  \oneVoice
  d'4 a' f'8 d' bes'4 | % 1
  a'8 g' f' e' d'4. e'8 | % 2
  \voiceOne
  f'4. g'8 a'2 | % 3
  gis'4 a'8 b' c''4. d''16 c'' | % 4
  b'4 e''4. d''4 cis''8 | % 5
  d''2 cis''4 d''8 e'' | % 6
  f''2 e'' | % 7
  d''8 c''16 d'' b'8 c''16 d'' c''4. d''8 | % 8
  bes'8.\trill a'16 g'8 a'16 bes' a'8 g' f'4 | % 9
  e'4 f'8 g' a'2 | % 10
  gis'4 a'8 b' c''2 | % 11
  bes'2 a'2~ | % 12
  a'8 g'16 a'
    << { \once \override Rest.staff-position = #6 r2 }
       \new Voice { \voiceOne s4 a'4 } >>
    d''4 | % 13
  c''8 a' f''4 e''8 d'' c'' b' | % 14
  a'4~ a'16 a' b' c'' b'8 g' c''4 | % 15
  d''4~ d''16 d'' e'' f'' e''8. f''16 g'' f'' g'' e'' | % 16
  f''16 g'' f'' g'' a'' g'' f''8~ f'' g''16 f'' e'' f'' d'' e'' | % 17
  f''8. a''16 g'' a'' g'' a'' f''4 e'' | % 18
  f''4 g'' a''4. g''8 | % 19
  f''2 e''4 f'' | % 20
  e''4 d'' e''2~ | % 21
  e''4 d''2 c''4 | % 22
  b'2 a' | % 23
  r16 g' f' g' e' a' g' a' f'4 e' | % 24
  f'4 g' a'2~ | % 25
  a'4 bes'~ bes'8.[ bes'16 a'8.\trill g'16] | % 26
  fis'2 g'8[ d'' e''8. d''16] | % 27
  cis''16 e'' d'' cis'' d'' f'' e'' d''
    a'' d'' e'' d'' d''8.-\parenthesize \trill cis''16 | % 28
  d''8 a' bes'16 a' bes' g' a' g' a' f' g' f' g' e' | % 29
  f'4 g'16 f' g' e' f' e' f' d' e' d' e' cis' | % 30
  \oneVoice
  d'16 a bes e' a d' g cis' d'4 r | % 31
}

upperTwo = {
  s1*2 | % 1-2
  a4 d' c'8 a f'4 | % 3
  e'8 d' c' b a4 a'~ | % 4
  a'8 g'! f' e' f'4 e' | % 5
  f'4 g' a'2~ | % 6
  a'8 b'16 c'' b'8. a'16 gis'8 e' a'4~ | % 7
  a'4 gis' a'8 e' f'4~ | % 8
  f'4 e'2 d'4 | % 9
  cis'4 d' e' d' | % 10
  e'2. f'4~ | % 11
  f'8 g'16 f' e'4. s8 s4 | % 12
  s4 f'8.^\tweak outside-staff-priority ##f \tweak staff-padding ##f \tweak padding #1 \trill e'16 f'4. g'8 | % 13
  a'4 r r2 | % 14
  s1*2 | % 15-16
  d'8 e' f' a' g' c' c'' bes' | % 17
  a'8 f' bes' c'' d''4. cis''8 | % 18
  d''4. e''16 d'' cis''8 b' a' b'16 cis'' | % 19
  d''2 c''!4. b'8 | % 20
  c''4 b'8 a' gis' fis'16 gis' a'8 b' | % 21
  c''8. b'16 a'8 b' gis' e' a'4~ | % 22
  a'4 g'!2 f'4 | % 23
  b4 cis' d' cis' | % 24
  d'2 cis'4 d'8 e' | % 25
  f'2 e' | % 26
  d'2~ d'4 g'~ | % 27
  g'4 f' e'2 | % 28
  f'4 g'8 e' f' d' e' cis' | % 29
  s1*2 | % 30-31
}

lowerOne = {
  \oneVoice
  R1*4 | % 1-4
  \voiceOne
  r2 d4 a | % 5
  f8 d bes4 a8 g f e | % 6
  d4 d'2 c'4 | % 7
  b4 e' a d' | % 8
  g4 c' f4. g8 | % 9
  a2 r | % 10
  R1 | % 11
  s2 s8 a d'4~ | % 12
  d'4 cis' d'2 | % 13
  e'4 d' c' e'~ | % 14
  e'4 d'2 c'4~ | % 15
  c'4 b \once \override Beam.positions = #'(5.5 . 3.19) c'8[
    \change Staff = "upper" \stemDown d' e' c']
    \change Staff = "lower" \voiceOne | % 16
  \oneVoice
  R1 | % 17
  r2 \clef treble \stemUp d'4 a' | % 18
  f'8 d' bes'4 a'8 g' f' e' | % 19
  \voiceOne
  d'8 e' f' g' a'4 r | % 20
  s1*9 | % 21-29
  \change Staff = "upper" \stemDown d'8[
    \change Staff = "lower" \stemUp a] \voiceOne
    bes16 a bes g a g a f g f g e | % 30
  f8 g f e << { a4 } \new Voice { \voiceThree f4 } >> r4 | % 31
}

lowerTwo = {
  s1*4 | % 1-4
  R1 | % 5
  R1 | % 6
  R1 | % 7
  R1 | % 8
  R1 | % 9
  a,4 d c8 a, f4 | % 10
  e8 d c b, a,4 a | % 11
  g4 c f2 | % 12
  e4 a d bes | % 13
  a4 d a4. g8 | % 14
  f2. e4 | % 15
  d4 g c r | % 16
  s1*3 | % 17-19
  r2 a4 d' | % 20
  \oneVoice
  c'8 a f'4 e'8 d' c' b \clef bass | % 21
  a8 g f4 e2~ | % 22
  e8 b e'16 f' e' d' cis'8 a r16 d' c' d' | % 23
  r2 d,4_\ped a, | % 24
  f,8 d, bes,4 a,8 g, f, e, | % 25
  d,4 d c2~ | % 26
  c8.[ c16 bes,8.\trill a,16] bes,2 | % 27
  a,1 | % 28
  d,1~ | % 29
  \voiceTwo
  d,1~ | % 30
  d,1 | % 31
}

\score {
  \new GrandStaff <<
    \new Staff = "upper" \with {
      midiInstrument = "church organ"
    } <<
      \clef treble
      \key c \major
      \time 4/4
      \new Voice { \voiceOne \upperOne \bar "|." }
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
