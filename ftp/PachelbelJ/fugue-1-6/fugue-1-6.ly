\version "2.26.0"

\header {
  title = "Fugues on the Magnificat"
  mutopiatitle = "Fugues on the Magnificat I. 6."
  subtitle = "I. 6."
  composer = "Johann Pachelbel"
  mutopiacomposer = "PachelbelJ"
  mutopiainstrument = "Organ, Harpsichord, Piano"
  style = "Baroque"
  source = "Wien: Artaria, 1901 (Denkmäler der Tonkunst in Österreich, Jahrgang VIII/2, Bd. 17, ed. Hugo Botstiber and Max Seiffert)"
  license = "Creative Commons Public Domain Dedication 1.0"
  maintainer = "Yiyu Zhou"
}

% Source: Denkmäler der Tonkunst in Österreich, Bd. 17, page 6,
% "Magnificat primi toni", piece I. 6 (IMSLP #273600,
% https://imslp.org/wiki/Special:ImagefromIndex/273600).  The
% Revisionsbericht (page 105) names a single source for this piece, the
% manuscript L, and makes no further remarks on it.
%
% The edition places the soprano and alto on the upper staff and the
% tenor and bass on the lower staff; this typesetting keeps that layout,
% including the cross-staff notes in bars 12, 15 and 20, and a voice
% that falls silent without a printed rest is silent here too.
%
% In bar 29 the edition prints the soprano f' (tied from the half note)
% as an eighth without a dot, followed by a sixteenth, which leaves the
% soprano a sixteenth short.  The dot has been added, as in the same
% figure in bar 30.
%
% No naturals are printed for the last tenor g in bar 9 or for the g in
% the last bass chord of bar 18, so these notes keep the sharp given
% earlier in the bar, as the edition's notation implies.
%
% At the start of bar 9 the edition prints a short curved stroke just
% before the soprano d', at the level of f'.  It is not connected to any
% note and is not reproduced.

global = {
  \key c \major
  \time 4/4
}

soprano = {
  r8 d' f' a' f' d' d'' d'' |
  c''16 d'' c'' bes' a' c'' bes' a' bes' c'' bes' a' g' bes' a' g' |
  a'4. gis'8 a'8. b'16 c''4 |
  b'8 b' e'' e'' a' a' d''4~ |
  % 5
  d''4 cis''\trill d''4. cis''8 |
  d''4 bes' a'2 |
  d'4 bes'2 a'4 |
  g'2 f' |
  d'4( s e') r |
  % 10
  c'4 f' e'2 |
  a4 d'~ d'16 e' d' c' b c' d' e' |
  cis'8. d'16 e'4~ e'16 a d'8
  e'16 \change Staff = "lower" a g a \change Staff = "upper" |
  r8 d' f' a' f' d' d'' d'' |
  c''16 d'' c'' bes' a' c'' bes' a' bes' c'' bes' a' g' bes' a' g' |
  % 15
  a'1~ |
  a'16 a' g' f' g' a' d' f' e' c'8 f'16 f'8.\trill e'16 |
  f'16 c' d' e' f'4~ f'16 f' e'8 d'8. e'16 |
  r2 r8 a' c'' e'' |
  c''8 a' a'' a'' g''16 a'' g'' f'' e'' g'' f'' e'' |
  % 20
  f''16 g'' f'' e'' d'' f'' e'' d'' e''4. e''8~ |
  e''16 e'' d'' c'' b' d'' c'' b' c''8. bes'16 a' c'' bes' a' |
  bes'16 c'' bes' a' g' bes' a' g' a' bes' a' g' f' a' g' f' |
  g'16 a' g' f' e' g' f' e' f'4~ f'16 g' f' e' |
  f'4. d''8 e''4 f'' |
  % 25
  d''4 e''~ e''16 e'' d'' e'' f''4~ |
  f''4 e''2 d''4~ |
  d''4 c''2 bes'4~ |
  bes'4 a'2 g'4~ |
  g'4 f'2\trill~ f'8. e'16~ |
  % 30
  e'16 e' fis' g' fis'8.\trill e'16 fis'2\fermata |
}

alto = {
  R1 | R1 |
  r8 a c' e' c' a a' a' |
  g'16 a' g' f' e' g' f' e' f' g' f' e' d' f' e' d' |
  % 5
  e'8 a a'8. g'16 f'4. e'8 |
  f'4 f' e' f'~ |
  f'4 g'~ g'16 c' d' e' f'4~ |
  f'4 e'2 d'4~ |
  d'4~ d'16 d' c' b c'4. b8 |
  % 10
  s4 c' b c'~ |
  c'4 b s2 |
  s1 | s1 | s1 |
  % 15
  \change Staff = "lower" \voiceOne f16
  \change Staff = "upper" \voiceTwo f' e' d' c'16 s8. s2 |
  s1 | s1 | s1 | s1 |
  % 20
  \change Staff = "lower" \voiceOne d'8
  \change Staff = "upper" \voiceTwo a' b'4 gis'8 e' a'4~ |
  a'4 gis' a'8 e' f'4~ |
  f'8 d' e'4. c'8 d'4~ |
  d'8 b cis'4 d'~ d'16 e' d' cis' |
  d'4. f'8 g'4 a' |
  % 25
  f'4 bes' c''2 |
  bes'2 a' |
  g'2 f' |
  e'2 d' |
  cis'4 d'2~ d'8 d'~ |
  % 30
  d'4 cis' <a d'>2 |
}

tenor = {
  \oneVoice
  R1 | R1 | R1 | R1 |
  % 5
  r2 r8 d f a |
  f8 d d' d' c'16 d' c' bes a c' bes a |
  bes16 c' bes a g bes a g a4~ a16 f g a |
  bes16 g a bes c'8 b16 c' a8 g16 a b c' b a |
  gis8 e fis gis \voiceOne a4. gis8 |
  % 10
  a4 s2. |
  s2 gis8 a4 gis8 |
  s1 |
  f4. e8 d4 f |
  g4 a g2 |
  % 15
  s1 |
  d4 bes4. a8 g4 |
  a4~ a16 a g f s2 |
  c'8. d'16 b8. d'16 c'4 e'~ |
  e'4 c' d' e' |
  % 20
  s1 | s1 | s1 | s1 | s1 |
  % 25
  s1 | s1 | s1 | s1 | s1 |
  % 30
  s1 |
}

bass = {
  s1 | s1 | s1 | s1 |
  % 5
  s1 | s1 | s1 | s1 |
  s2 r8 a, c e |
  % 10
  c8 a, a a g16 a g f e g f e |
  f16 g f e d f e d e2 |
  a,8 a~ a16 g f e f8. e32 d cis4 |
  d4. cis8 d4 d |
  e4 f2 e4 |
  % 15
  f4 r16 bes a g f g a g f e d c |
  bes,2 c |
  f4 r g8 c'~ c'16 c' b8~ |
  b16 b a8~ a16 a gis8 a4 r8 <gis b> |
  a2 b4 cis' |
  % 20
  d'2. c'4 |
  \oneVoice
  b4 e' a4. f8 |
  g4. e8 f4. d8 |
  e4 a r8 d, f, a, |
  f,8 d, d d c16 d c bes, a, c bes, a, |
  % 25
  bes,16 c bes, a, g, bes, a, g, a,4~ a,16 a g f |
  g16 f' e' d' c' bes a g f e' d' c' bes a g f |
  e16 d' c' bes a g f e d c' bes a g f e d |
  c16 bes a g f e d c bes, a g f e d c bes, |
  a,16 g f e d c bes, a, gis,2 |
  % 30
  a,2 <d, d>\fermata |
}

\score {
  \new PianoStaff <<
    \new Staff = "upper" \with {
      midiInstrument = "church organ"
    } <<
      \clef treble
      \global
      \new Voice = "soprano" { \voiceOne \soprano \fine }
      \new Voice = "alto" { \voiceTwo \alto }
    >>
    \new Staff = "lower" \with {
      midiInstrument = "church organ"
    } <<
      \clef bass
      \global
      \new Voice = "tenor" { \voiceOne \tenor }
      \new Voice = "bass" { \voiceTwo \bass }
    >>
  >>
  \layout { }
  \midi {
    \tempo 4 = 66
  }
}
