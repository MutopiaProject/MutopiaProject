\version "2.26.0"

%--Default staff size is 20
#(set-global-staff-size 20)

\paper {
  top-margin = 8\mm                         %-minimum: 8 mm
  top-markup-spacing.basic-distance = #6    %-dist. from bottom of top margin to the first markup/title
  markup-system-spacing.basic-distance = #5 %-dist. from header/title to first system
  top-system-spacing.basic-distance = #12   %-dist. from top margin to system in pages with no titles
  last-bottom-spacing.padding = #2          %-min #1.5 -pads music from copyright block
}

\header {
  title = "Russian Song"
  subtitle = "Album for the Young"
  composer = "Peter Ilyich Tchaikovsky (1840-1893)"
  opus = "Op. 39, No. 12"
  date = "1878"
  style = "Romantic"
  source = "G. Schirmer, New York, 1904, ed. Adolf Ruthardt, Plate 17224 (IMSLP07996)"

  maintainer = "Yiyu Zhou"
  license = "Creative Commons Public Domain Dedication 1.0"

  mutopiatitle = "Russian Song"
  mutopiaopus = "Op. 39, No. 12"
  mutopiacomposer = "TchaikovskyPI"
  mutopiainstrument = "Piano"
  moreInfo = "Fingering as in the source edition."
}

%--------Definitions
global = {
  \key f \major
  \time 2/4
}

% Printed as "sempre f" but performed as an ordinary f in the MIDI output
sempreF = -\tweak DynamicText.self-alignment-X #LEFT
          \tweak DynamicText.text
            \markup { \normal-text \italic "sempre" \dynamic "f" } \f

% Line breaks of the source edition
breaks = {
  s2*7 \break
  s2*8 \break
  s2*7 \break
  s2*8 \bar "|."
}

dynamics = {
  s2\f |
  s2*17 |
  \barNumberCheck #19
  s2\sempreF |
  s2*11 |
}

% The upper voice of the right hand carries the melody and every passage
% in which the right hand has a single voice.
rightUpper = {
  \voiceOne
  s2 |
  g'8^2( bes' a'4) |
  g'8( bes' a'4) |
  d'4_2 d'_1 |
  g'8^2( bes' a'4) |
  % 6
  bes'4 f'^2 |
  <e'_1 c''>4 <f'_1 c''> |
  g'8^2( bes' a'4) |
  g'8( bes' a'4) |
  d'4_2 d'_1 |
  % 11
  g'8^3( bes' a'4) |
  g'4 d' |
  c''4 c'' |
  g'8^2( bes' a'4^3) |
  g'8^2( bes'^4 a'4^3) |
  % 16
  d'4_2 d'_1 |
  g'8_2_( bes' a'4) |
  <f' bes'^4>4 f'_2 |
  c''4 c'' |
  g'8^2( bes' a'4) |
  % 21
  g'8( bes' a'4) |
  d'4^2 d'^1 |
  g'8_3( bes' a'4 |
  % The 1 above the 5 belongs to the D of the lower voice.
  g'4^1^5 f'^4) |
  % The lower fingering of each pair belongs to the D of the lower voice.
  g'4^2^5 f'^1^3 |
  % 26
  e'8^2( g' f'4) |
  g'4 f' |
  e'8( g' f'4) |
  c''4( c'' |
  f'2) |
}

% Right hand, lower voice
rightLower = {
  \voiceTwo
  \stemUp <e'^1 c''^5>4_( <f'_1 c''> |
  \stemDown g'4) f' |
  g'4 f' |
  s2 |
  g'4 f'! |
  % 6
  f'4 f' |
  s2 |
  g'4 f' |
  g'4 f' |
  s2 |
  % 11
  d'4 d' |
  d'4 d' |
  e'4_2 e'8( \once \set fingeringOrientations = #'(right) <f'-1>8 |
  g'4) f' |
  e'4 f' |
  % 16
  s2 |
  s2 |
  s2 |
  <e' g'>4 \once \set fingeringOrientations = #'(left) <f'-1>8( a' |
  g'4) f' |
  % 21
  g'4 f' |
  s2 |
  s4 e'8( \once \set fingeringOrientations = #'(right) <f'-2>8 |
  d'8 e'^3 f') a |
  d'4 d' |
  % 26
  d'4 d' |
  d'4 d' |
  d'4 d' |
  e'4 e' |
  f'2 |
}

% The main voice of the left hand carries every passage in which the left
% hand has a single voice, and the lower voice of the other passages.
leftMain = {
  \oneVoice
  c4_( d |
  \voiceTwo e4_3)( f_2) |
  e4_4( f) |
  \oneVoice <fis_2 c'>4 <g_5 bes_3> |
  <bes d'>4 d' |
  % 6
  <bes d'>4 <a c'> |
  <g bes>4 <f_3 a_1> |
  \voiceTwo e4( f) |
  e4( f) |
  \oneVoice <g_2 bes_1>4 <g bes> |
  % 11
  <bes,_5 g_1>4^( <d_3 f_2>) |
  <g_2 bes>4 <d f a> |
  c4_3 c8( d |
  e4) f8_5( a_3 |
  c'4) f8( a |
  % 16
  c'4)-> bes8-. a-. |
  bes8( g f-.) e!-.^2 |
  d8_( cis d-.) bes,-. |
  \once \set fingeringOrientations = #'(left) <bes-1>4
  \once \set fingeringOrientations = #'(left) <a-2>8( f |
  e4) f8^4( c' |
  % 21
  e4) f8( c' |
  bes8)[( a bes-.) g-.^1] |
  \stemUp e8_2[_( d cis d] |
  bes,4 d_3) |
  \stemNeutral <d_5 bes^2>4 <d a^1> |
  % 26
  \voiceTwo d2 |
  \oneVoice \once \set fingeringOrientations = #'(left) <d bes-2>4 <d a> |
  \voiceTwo d2 |
  c4_4 c_5 |
  % The upper fingering belongs to the A of the upper voice.
  f2_1_2 |
}

% Left hand, upper voice
leftUpper = {
  \voiceOne
  s2 |
  c'2 |
  c'2 |
  s2*4 |
  % 8
  c'2 |
  c'2 |
  s2*16 |
  \barNumberCheck #26
  g8^3( bes_2 a4_1) |
  s2 |
  g8( bes a4) |
  bes4^1( bes |
  a2) |
}

%-------Typeset music
\score {
  \new PianoStaff <<
    \new Staff = "upper" <<
      \clef treble
      \global
      \tempo "Comodo."
      \breaks
      \new Voice = "rightUpper" \rightUpper
      \new Voice = "rightLower" \rightLower
    >>
    \new Dynamics \dynamics
    \new Staff = "lower" <<
      \clef bass
      \global
      \new Voice = "leftMain" \leftMain
      \new Voice = "leftUpper" \leftUpper
    >>
  >>
  \layout { }
}

%-------Generate midi
\score {
  \new PianoStaff <<
    \new Staff = "upper" <<
      \global
      \new Voice \dynamics
      \new Voice \rightUpper
      \new Voice \rightLower
    >>
    \new Staff = "lower" <<
      \global
      \new Voice \dynamics
      \new Voice \leftMain
      \new Voice \leftUpper
    >>
  >>
  \midi {
    \tempo 4 = 100
    \context {
      \Staff
      \consists "Dynamic_performer"
    }
    \context {
      \Voice
      \remove "Dynamic_performer"
    }
  }
}
