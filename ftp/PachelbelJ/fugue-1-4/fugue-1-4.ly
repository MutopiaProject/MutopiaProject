\version "2.26.0"

\header {
  title = "Fugues on the Magnificat"
  mutopiatitle = "Fugues on the Magnificat I. 4."
  subtitle = "I. 4."
  composer = "Johann Pachelbel"
  mutopiacomposer = "PachelbelJ"
  mutopiainstrument = "Organ, Harpsichord, Piano"
  style = "Baroque"
  source = "Wien: Artaria, 1901 (Denkmäler der Tonkunst in Österreich, Jahrgang VIII/2, Bd. 17, ed. Hugo Botstiber and Max Seiffert)"
  license = "Creative Commons Public Domain Dedication 1.0"
  maintainer = "Yiyu Zhou"
}

% Source: Denkmäler der Tonkunst in Österreich, Bd. 17, page 4,
% "Magnificat primi toni", piece I. 4 (IMSLP #273600,
% https://imslp.org/wiki/Special:ImagefromIndex/273600).
%
% The edition places the soprano and alto on the upper staff and the
% tenor and bass on the lower staff; this typesetting keeps that layout.
% According to the Revisionsbericht (page 105), the only known source of
% this piece is the edition by G. W. Körner, in which the soprano entry
% in bar 4 begins on a'.  The editors replaced it with g', which is
% reproduced here.  The accidentals printed above the notes in bars 14
% and 20 are editorial in the source and are engraved the same way.

global = {
  \key c \major
  \time 4/4
}

soprano = {
  R1 | R1 | R1 | r2 g'4 d'' |
  % 5
  c''4 bes'8 a' bes'2 | a'2 r | R1 | R1 |
  % 9
  r2 a'4 e'' | d''4 c''8 b' c''2 | b'4 r r2 | r2 d''4 a'' |
  % 13
  g''4 f''8 e'' f''4 d''~ |
  d''4 c''8 d''16 c''
  \once \set suggestAccidentals = ##t
  \once \override AccidentalSuggestion.parenthesized = ##t
  bes'2 |
  a'4. b'8 c''2 | R1 |
  % 17
  R1 | d''4 g'' f'' e''8 d'' | e''4. f''16 e'' d''2~ |
  d''4 c''
  \once \set suggestAccidentals = ##t
  bes'2 |
  % 21
  a'4. b'8 c''2~ | c''8 bes'16 a' bes'2 a'4 | g'2 a' | g'4 r r2 |
  % 25
  R1 | a'4 d'' c'' b'8 a' | b'2 a' | e'2. fis'8 g' |
  % 29
  fis'1\fermata |
}

alto = {
  d'4 a' g' f'8 e' | f'2 e' | d'4 g'2 f'4 | e'2 d' |
  % 5
  e'4 fis' g'2~ | g'4 fis' g'2 | R1 | r2 d'4 a' |
  % 9
  g'4 fis'8 e' fis' gis' a'4~ | a'4 gis' a'2 |
  g'8 a' b' c''16 b' a'2 | g'2 f' |
  % 13
  e'2 d'8 e' f' g' | a'8 e' a'2 g'4 | f'2 e'4 c' |
  f'4 e'8 d' cis'4 d'~ |
  % 17
  d'8 e'16 d' c'4 b4. c'8 | a4 b8 cis' d'2~ | d'4 c' bes8 c' d' e' |
  f'8 g' a'4. d'8 g'4~ |
  % 21
  g'4 f' e' f' | d'4. g'16 f' e'4 f'~ | f'4 e' f'2 |
  e'8 f' g' a'16 g' f'2 |
  % 25
  e'2 d'4. e'8 | f'2 e'4 c' | f'4 e'8 d' cis' a d'4~ |
  d'4 cis'8 b cis'2 |
  % 29
  d'1 |
}

tenor = {
  R1 | a4 d' c' bes8 a | bes2 a8 b16 cis' d'4~ | d'4 c'2 bes4 |
  % 5
  a2 g8 a bes c' | d'4 c' b2 | a4 d' c' bes8 a | bes2 a4. d'8~ |
  % 9
  d'4 cis' d' a | b2 a8 b c' d' | e'8 f' g'4. c'8 f'4~ | f'4 e'2 d'4~ |
  % 13
  d'4 cis' d' r | R1 | R1 | d4 g f e8 d |
  % 17
  e4 a d e | f4 e d f | g4 a bes2 | R1 |
  % 21
  a4 d' c' bes8 a | bes2 c'~ | c'2 f8 g a b | c'8 d' e'4. a8 d'4~ |
  % 25
  d'8 c'16 b c'2 bes4 | a4 b gis a~ | a4 g2 f8 g | a1~ |
  % 29
  a1\fermata |
}

bass = {
  R1 | R1 | R1 | R1 |
  % 5
  R1 | d4 a g f~ | f4 e8 d e4 c | d4 e f2 |
  % 9
  e2 d4 c | b,4 e a, r | R1 | R1 |
  % 13
  R1 | R1 | a,4 d c bes,8 a, | bes,2 a,~ |
  % 17
  a,2 r | R1 | R1 | R1 |
  % 21
  R1 | R1 | R1 | R1 |
  % 25
  r2 d4 g | f4 e8 d e4 f | d4 e a,2~ | a,1 |
  % 29
  <d, d>1 |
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
    \tempo 4 = 72
  }
}
