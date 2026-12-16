\version "2.26.0"

violaIII = {
  \clef alto
  % 1
  g'4\p r4 r4 |
  e'4 r4 r8 r16. e'32( |
  d'2) ~ d'8.(\cresc fis16) |
  fis'4 ~ fis'8 fis'4\f fis'8 |
  g'2 ~ g'4\p ~ |
  \after 4 \cresc g'2. ~ |
  g'2.\f |
  g'2.\p |
  g'16(\cresc d'' b' g') << { \voiceTwo d'4( c'4\f) } \new Voice { \voiceOne d'2 } >> |
  % 10
  << { b4 } \new Voice { \voiceOne d'4 } >> \oneVoice r8 r16. b32 c'16( e' c' a) |
  d'4(\p b8) r16. b32( d'8. b16) |
  c'8.( d'64 c' b c' e'8) r16. e32( c'8. a16) |
  g4 ~ g8.( fis16) e'8.(\cresc d'16) |
  c'4( b8) b8(\f a g) |
  e'16(\p dis' e' dis' e'8) r8 e'8 r8 |
  fis'16( eis' fis' eis' fis'8) r8 fis'8 r8 |
  cis'16( d' cis' d' cis'8)\cresc r8 g'8 r8 |
  % Keeps the slur off the flat of bar 18
  a'16-\shape #'((0 . 0.8) (0 . 1.5) (0 . 1.2) (0 . 0)) ( bes' a' bes' a'8) r8 a'8 r8 |
  f'16(\f e' f' e' f'8) r8 b'8 r8 |
  % 20
  e'4 r4 r4 |
  e'4\p ~ e'16(\cresc dis' fis' e' a' g' fis' e') |
  fis'8 cis''16\trill( b'32 cis'' d''8) r8 r4 |
  e'4\p ~ e'16(\cresc dis' fis' e' a' g' fis' e') |
  fis'4(\p \after 8 \cresc a'4 g'4) |
  cis'4( e'4\f a4) |
  r16 g'-.\p g'-. g'-. g'( fis') fis'-. fis'-. fis'( e') e'-. e'-. |
  d'4( \after 8 \cresc e'4 b4) |
  e'4\f a4.( d'8) |
  d'16( b) b-. b-. b8 r8 d'8\p r8 |
  % 30
  % Keeps the slur off the sharp of bar 30
  e'2\cresc ~ e'8-\tweak details.accidental-collision #1000 ( gis'8\f) |
  a'2.\fp |
  r16 fis'\cresc fis' fis' g' g' g' g' g'\f g' g' g' |
  fis'4 r4 g8\f r16 d'16 |
  d''4( d'8) r8 r4 |
  e'4\p ~ e'8 cis'4( e'8) |
  g'4( fis'8) r8 g8\f r16 d'16 |
  d''4( d'8) r8 r4 |
  e'8\p ~ e'4 cis'8( e'4) |
  g'4( fis'8) r8 r4 |
  % 40
  a4(\p fis8) r16. fis32( a8. fis16) |
  b8.(\fp c'64 b a b d'8) r8 r4 |
  g4( e8) r16. e32( g8. e16) |
  a8.(\fp b64 a g a c'8) r8 r4 |
  b4( cis'4 e'4\cresc) |
  fis'4( b4\f e'4) |
  r16 a'\p a' a' a'( g') g'-. g'-. g'( fis') fis'-. fis'-. |
  e'4( \after 8 \cresc fis'4 d'4) |
  e'4 ~ e'16(\f dis') dis'-. dis'-. dis'( e') e'-. e'-. |
  g'16(\p fis') fis'-. fis'-. fis'( e') e'-. e'-. e'(\mf d') d'-. d'-. |
  % 50
  d'8(\p c'8) r8 g8( e8) e'8 ~ |
  e'8( d'8) r8 a8( fis8) fis'8 ~ |
  fis'8( e'8) r8\cresc b8( g8 g'8) |
  fis'8.\f g'16 fis'16( g' fis' e' d' e' d' c') |
  b4\p r4 r4 |
  e'4 r4 r8 r16. e'32 |
  \after 4 \cresc d'2 ~ d'8.( fis16) |
  fis'4 ~ fis'8 fis'4\f fis'8 |
  g'2 ~ g'4\p ~ |
  % Room for "cresc." before the f
  \after 4. -\tweak DynamicTextSpanner.minimum-length #7 \cresc g'2. ~ |
  % 60
  g'2.\f ~ |
  g'2.\p ~ |
  g'16(\cresc d'' b' g') << { \voiceTwo d'4( c'4\f) } \new Voice { \voiceOne d'2 } >> |
  % Keeps the slur off the natural of bar 63
  << { b4 } \new Voice { \voiceOne d'4 } >> \oneVoice r8 d'8-\tweak details.accidental-collision #1000 ( e' f') |
  g'4(\p e'8) r16. e'32( g'16. e'32 g'16. e'32) |
  f'8.( g'64 f' e' f' a'8) r16. a32 g'32( f'16.) e'32( d'16.) |
  c'4 ~ c'8.( b16) a'8.(\cresc g'16) |
  f'4( e'8) e8(\f d c) |
  % Keeps the slur off the sharp of bar 68
  a16-\tweak details.accidental-collision #1000 (\p gis a gis a8) r8 a8 r8 |
  % Keeps the slur off the sharp of bar 69
  b16-\tweak details.accidental-collision #1000 ( ais b ais b8) r8 b8 r8 |
  % 70
  c'16( b c' b c'8)\cresc r8 c'8 r8 |
  % Keeps the slur off the flat of bar 71
  d'16-\shape #'((0 . 0.8) (0 . 1.5) (0 . 1.2) (0 . 0)) ( ees' d' ees' d'8) r8 d'8 r8 |
  bes16(\f a bes a bes8) r8 e'8 r8 |
  a4 r4 r4 |
  % Keeps the slur off the sharp of bar 74
  a4\p ~ a16-\tweak details.accidental-collision #1000 ( gis b a d' c' b a) |
  b8\p fis'16\trill( e'32 fis' g'8) r8 r4 |
  a'4\p ~ a'16(\cresc gis' b' a' d'' c'' b' a') |
  b'4( d''4 c''4\cresc) |
  c''8.( a'16) fis'4(\f g'4) |
  r16 c''-.\p c''-. c''-. c''( b') b'-. b'-. b'( a') a'-. a'-. |
  % 80
  g'4(\cresc a'4 e'4) |
  a'4\f d'4.( g'8) ~ |
  g'16( e') e'-. e'-. e'8 r8 g'8\p r8 |
  g'16(\f f') f'-. f'-. f'8-. r8 g'8\p r8 |
  b16(\f c') c'-. c'-. c'8\p r8 e'8 r8 |
  g'16(\f g) g-. g-. g8\p r8 g'8 r8 |
  g'8 ~ g'32(\cresc b' c'' a') g'8 ~ g'32( b' c'' a') g'32(\f d' c'' a' g' d' c'' a') |
  g'8 r8 r4 r4 |
  r16 b16\p b\cresc b c' c' c' c' c'\f c' c' c' |
  b4 r4 <c c'>8\f r16 g16 |
  % 90
  g'4( g8) r8 r4 |
  a4\p ~ a8 fis4( a8) |
  c'4( b8) r8 <c c'>8\f r16 g'16 |
  g'4 ~ g'8 r8 c'8\p r16 c'16 |
  b2.\cresc |
  b4\f ~ b16( d') d'-. d'-. b( g') g'-. g'-. |
  g16(\p g') g'-. g'-. g'( e') e'-. e'-. e'( c') c'-. c'-. |
  % Room for "cresc." before the f
  \after 4 -\tweak DynamicTextSpanner.minimum-length #7 \cresc bes4. g8( e8\f) e'8( |
  d'8) r8 r4 r16 g16-.\p g( b) |
  b16(\cresc d') d'( g') g'( b) b( d') d'-.\f g-. b-. cis-. |
  % 100
  d16 b'\p b' b' b'( g') g'( b') b'( b) b( d') |
  d'8\cresc fis4 a8( fis8\f d8) |
  d16( b\p) b-. b-. ais( b) b-. b-. c'4( |
  b16) b b-. b-. ais( b) b-. b-. fis4( |
  g8) r8 r8 d''8-.(\pp d''-. d''-.) |
  d''4 r4 r4 |
}
