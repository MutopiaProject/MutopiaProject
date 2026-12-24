\version "2.26.0"

\header {
  title = "Russian Song"
  subtitle = "Album for the Young"
  composer = "Peter Ilyich Tchaikovsky (1840-1893)"
  opus = "Op. 39, No. 11"
  date = "1878"
  style = "Romantic"
  source = "G. Schirmer, New York, 1904, ed. Adolf Ruthardt, Plate 17224 (IMSLP07996)"

  mutopiamaintainer = "ZhouY"
  license = "CC0-1.0"

  mutopiacomposer = "TchaikovskyPI"
  mutopiainstrument = "Piano"
  moreInfo = "Fingering as in the source edition."
}

%--------Definitions
global = {
  \key f \major
  \time 2/4
}

dynamics = {
  s2\f |
  s2*17 |
  \barNumberCheck #19
  s2\f-"sempre" |
  s2*11 |
}

% The upper voice of the right hand carries the melody and every passage
% in which the right hand has a single voice, except the chords of bar 1,
% which the lower voice carries because they are slurred to its G in
% bar 2.
rightUpper = {
  \voiceOne
  s2 |
  g'8-2( bes' a'4) |
  g'8( bes' a'4) |
  d'4-2 d'-1 |
  g'8-2( bes' a'4) |
  % 6
  bes'4 f'-2 |
  <e'-1 c''>4 <f'-1 c''> |
  g'8-2( bes' a'4) |
  g'8( bes' a'4) |
  d'4-2 d'-1 |
  % 11
  g'8-3( bes' a'4) |
  g'4 d' |
  c''4 c'' |
  g'8-2( bes' a'4-3) |
  g'8-2( bes'-4 a'4-3) |
  % 16
  d'4-2 d'-1 |
  g'8-2( bes' a'4) |
  <f' bes'-4>4 f'-2 |
  c''4 c'' |
  g'8-2( bes' a'4) |
  % 21
  g'8( bes' a'4) |
  d'4-2 d'-1 |
  g'8-3( bes' a'4 |
  % The slur ends on the last eighth, the A that the source prints in the
  % lower voice, so that A is written in this voice.
  g'4-5 << { f'4-4 } { s8 a8) } >> |
  g'4-5 f'-3 |
  % 26
  e'8-2( g' f'4) |
  g'4 f' |
  e'8( g' f'4) |
  c''4( c'' |
  f'2) \fine
}

% Right hand, lower voice
rightLower = {
  \oneVoice
  <e'-1 c''-5>4( <f'-1 c''> |
  \voiceTwo g'4) f' |
  g'4 f' |
  s2 |
  g'4 f' |
  % 6
  f'4 f' |
  s2 |
  g'4 f' |
  g'4 f' |
  s2 |
  % 11
  d'4 d' |
  d'4 d' |
  e'4-2 e'8( f'8-1 |
  g'4) f' |
  e'4 f' |
  % 16
  s2 |
  s2 |
  s2 |
  <e' g'>4 f'8-1( a' |
  g'4) f' |
  % 21
  g'4 f' |
  s2 |
  s4 e'8( f'8-2 |
  d'8-1 e'-3 f') s8 |
  d'4-2 d'-1 |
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
  c4( d |
  \voiceTwo e4-3)( f-2) |
  e4-4( f) |
  \oneVoice <fis-2 c'>4 <g-5 bes-3> |
  <bes d'>4 d' |
  % 6
  <bes d'>4 <a c'> |
  <g bes>4 <f-3 a-1> |
  \voiceTwo e4( f) |
  e4( f) |
  \oneVoice <g-2 bes-1>4 <g bes> |
  % 11
  <bes,-5 g-1>4( <d-3 f-2>) |
  <g-2 bes>4 <d f a> |
  c4-3 c8( d |
  e4) f8-5( a-3 |
  c'4) f8( a |
  % 16
  c'4)-> bes8-. a-. |
  bes8( g f-.) e-.-2 |
  d8( cis d-.) bes,-. |
  bes4-1 a8-2( f |
  e4) f8-4( c' |
  % 21
  e4) f8( c' |
  bes8)( a bes-.) g-.-1 |
  e8-2( d cis d |
  bes,4 d-3) |
  <d-5 bes-2>4 <d a-1> |
  % 26
  \voiceTwo d2 |
  \oneVoice <d bes-2>4 <d a> |
  \voiceTwo d2 |
  c4-4 c-5 |
  f2-2 |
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
  g8-3( bes-2 a4-1) |
  s2 |
  g8( bes a4) |
  bes4-1( bes |
  a2-1) |
}

%-------Typeset music
\score {
  \new PianoStaff <<
    \new Staff = "upper" <<
      \clef treble
      \global
      \tempo "Comodo."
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
