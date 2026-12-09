\version "2.26.0"

\header {
  title = "Fugues on the Magnificat"
  mutopiatitle = "Fugues on the Magnificat I. 5."
  subtitle = "I. 5."
  composer = "Johann Pachelbel"
  mutopiacomposer = "PachelbelJ"
  mutopiainstrument = "Organ, Harpsichord, Piano"
  style = "Baroque"
  source = "Wien: Artaria, 1901 (Denkmäler der Tonkunst in Österreich, Jahrgang VIII/2, Bd. 17, ed. Hugo Botstiber and Max Seiffert)"
  license = "Creative Commons Public Domain Dedication 1.0"
  maintainer = "Yiyu Zhou"
}

% Source: Denkmäler der Tonkunst in Österreich, Bd. 17, page 5,
% "Magnificat primi toni", piece I. 5 (IMSLP #273600,
% https://imslp.org/wiki/Special:ImagefromIndex/273600).
%
% The edition places the soprano and alto on the upper staff and the
% tenor and bass on the lower staff; this typesetting keeps that layout,
% and a voice that falls silent without a printed rest is silent here
% too.  The edition prints the rests that fill half a bar as plain half
% rests (once as a whole rest); they are engraved here as dotted half
% rests.
%
% In bar 11 the edition prints the bass g (second note from the end of
% the bar) as a quarter note without a dot, which leaves the bar one
% eighth short.  The dot has been added.
%
% No naturals are printed for the last soprano g' in bar 9 or for the
% last tenor f in bar 31, so these notes keep the sharp given earlier in
% the bar, as the edition's notation implies.

global = {
  \key c \major
  \time 12/8
}

soprano = {
  d'8 e' d' e' f' e' f' g' f' g' f' g' |
  a'4 f'8 g'4 a'8 d'4 d''8 c''4 b'8 |
  c''4. b'4. a'4. b'4 a'8 |
  gis'4 a'8 b'4. c''4. d''4. |
  % 5
  e''4 e''8 b'4 cis''8 d''2.~ |
  d''8 cis'' b' cis''4. d''4. cis''4. |
  d''4. e''4 d''8 cis''4 d''8~ d''4 c''8~ |
  c''4 b'8 b'4.~ b'4 a'8 a'4.~ |
  a'4. gis'4. a'4. gis'4. |
  % 10
  a'4. b'4 a'8 gis'4 a'8~ a'4 gis'8 |
  a'4. a'4. bes'4.~ bes'8 c'' g' |
  \oneVoice
  s4. r8 c' f' r8 d' g' r8 e' a' |
  r8 f' e' r8 d' a' \voiceOne r2. |
  \oneVoice
  d'8 e' d' e' f' e' f' g' f' g' f' g' |
  % 15
  a'4 f'8 g'4 a'8 d'4 d''8 c''4 b'8 |
  c''4 e'8 f'4.~ f'4 e'8 d' e' f' |
  e'4. d'4. c'4. s4. |
  a'8 b' a' b' c'' b' c'' d'' c'' d'' c'' d'' |
  e''4 c''8 d''4 e''8 a'4 a''8 g''4 f''8 |
  % 20
  g''4 g''8 f''4 e''8 \voiceOne f''4. e''4. |
  d''4. e''4 d''8 cis''4 d''8 e''4. |
  f''4. g''4. e''4 f''8 d''4 e''8 |
  c''4. d''4. e''4. d''4 c''8 |
  b'4 c''8 b'4 b'8 c''4 c''8 f''4.~ |
  % 25
  f''8 e'' d'' e''4. f''4 c''8 d''4. |
  e''2. a'4. cis''4. |
  d''4. e''4 d''8 cis''4 d''8~ d''4 c''8~ |
  c''4. bes'4. a'2. |
  g'2. f'2. |
  % 30
  e'2. d'2. |
  \oneVoice
  r8 a d' r8 a d' r8 g d' r8 a d' |
  r8 bes d' r8 bes d' r8 bes d' r8 bes d' |
  r8 bes d' r8 bes d' r8 a d' r8 g cis' |
  r8 a d' r4. r2. |
}

alto = {
  s1. | s1. |
  a8 b a b c' b c' d' c' d' c' d' |
  e'4 c'8 d'4 e'8 a4 a'8 g'4 f'8 |
  % 5
  g'2. f'8 e' f' d' e' f' |
  e'4.~ e'8 a' g' f'4. g'4. |
  a'4. g'4 f'8 e'4 f'8 e'4. |
  f'4. e'4\trill d'8 e'4. d'4\trill c'8 |
  d'8 e' f' e' f' d' c'4. d'4. |
  % 10
  e'4. f'4. b4 c'8 b4. |
  c'4. f'4.~ f'8 g' d' e'4. |
  <f' a'>4. s4. s2. |
  s1. |
  s1. |
  % 15
  s1. | s1. | s1. | s1. | s1. |
  % 20
  s2. d'8 e' d' e' f' e' |
  f'8 g' f' g' f' g' a'4 f'8 g'4 a'8 |
  d'4 d''8 c''4 b'8 c'' b' a' b' a' gis' |
  a'4. g'4.~ g'4 c''8 b'4 a'8 |
  gis'4 a'8~ a'4 gis'8 a'4 c''8 bes'4 a'8 |
  % 25
  bes'4.~ bes'8 c'' g' a'2.~ |
  a'4 a'8 g' a' e' f'4. g'4. |
  a'4. bes'4. e'4 f'8 e'4. |
  fis'4. g'2. f'4.~ |
  f'4. e'2. d'4.~ |
  % 30
  d'4. cis'4. a4. bes4. |
  s1. | s1. | s1. | s1. |
}

tenor = {
  \oneVoice
  R1. | R1. | R1. | R1. |
  % 5
  R1. |
  r2. d8 e d e f e |
  f8 g f g f g a4 f8 g4 a8 |
  d4 d'8 c'4 b8 c'4. b4 a8 |
  \voiceOne
  b4. e4. a4. r4. |
  % 10
  s1. | s1. | s1. |
  s2. r8 cis' d' e' a g |
  f4. a2. g4. |
  % 15
  f4. e4. fis4. gis4. |
  a4. s4. s2. |
  s2. s4. b4. |
  c'4. e'2. d'4. |
  c'4. b4. cis'4 d'8~ d'4.~ |
  % 20
  d'4. cis'4. s2. |
  \oneVoice
  R1. | R1. |
  a8 b a b c' b c' d' c' d' c' d' |
  e'4 c'8 d'4 e'8 a4 a'8 g'4 f'8 |
  % 25
  g'4. c'4. f'4. e'4 d'8 |
  \voiceOne
  cis'2. d'4. r4. |
  s1. | s1. | s1. |
  % 30
  s1. |
  fis2. d4. fis4. |
  g1.~ |
  g4. g4. fis4. e4. |
  fis4. s4. s2. |
}

bass = {
  s1. | s1. | s1. | s1. |
  % 5
  s1. | s1. | s1. | s1. |
  r2. a,8 b, a, b, c b, |
  % 10
  c8 d c d c d e4 c8 d4 e8 |
  \oneVoice
  a,4 a8 g4 f8 g4. c4. |
  f8 g a a,4. bes,4. c4. |
  \voiceTwo
  d4. f4. e4 d8 cis4. |
  d4. cis4. d4. e4.~ |
  % 15
  e4 d8~ d4 c8~ c4 b,8 e4. |
  a,4. a8 g f g c c'~ c'4 b8 |
  c'8 g c'~ c' fis b~ b e a~ a a gis |
  a4. gis4. a4. b4.~ |
  b4 a8~ a4 g8~ g4 f8 bes4. |
  % 20
  e4. a4. d4. r4. |
  s1. | s1. | s1. | s1. |
  % 25
  s1. |
  r2. d,8 e, d, e, f, e, |
  \oneVoice
  f,8 g, f, g, f, g, a,4 f,8 g,4 a,8 |
  d,4 d8 c4 bes,8 c c' bes a d' a, |
  \voiceTwo
  bes,8 bes a g c' g, a, a g f bes f, |
  % 30
  g,8 g f e a a, fis d fis g g, g |
  d4. c4. bes,4. a,4. |
  g,4. a,4. bes,4. c4. |
  d1. |
  d4. \oneVoice d,4. r2. |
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
    \tempo 4. = 56
  }
}
