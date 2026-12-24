\version "2.26.0"

violinTwoIII = {
  \clef treble
  % 1
  b'4(\p g'8) r16. g'32( b'8. g'16) |
  a'8.( b'64 a' gis' a' c''8) r16. a32( e'8. c'16) |
  b4 ~ b8.( a16) c''8.(\cresc b'16) |
  a'4 ~ a'8 a'4\f a'8 |
  g'4( b'4) r4 |
  b'4( c''4) ~ c''16 c''(\f e'' c'') |
  b'16( g' d' c' b d' g' b) c'( e' g' c'') |
  b'16(\p d'' b' g' d' b g b) c'( e' g' c'') |
  % Keeps the slur off the sharp of bar 9
  b'4\cresc ~ b'16-\tweak details.accidental-collision #1000 ( ais' a' g') fis'4\f |
  % 10
  g'4 r8 r16. d'32 e'16( c'' a' fis') |
  g'4\p ~ g'8 g'4 g'8 ~ |
  g'8( e''4) d''32( c''16.) b'32( a'16.) c''32( a'16.) |
  d''8.( b'32 g' d'8-.) d'4\cresc d'8 |
  % Keeps the slur off the sharp of bar 14
  dis'8.\trill-\tweak details.accidental-collision #1000 ( cis'32 dis' e'8) e'8(\f fis' g') |
  g'16(\p fis' g' fis' g'8) r8 g'8 r8 |
  % Keeps the slur off the sharp of bar 16
  a'16-\tweak details.accidental-collision #1000 ( gis' a' gis' a'8) r8 a'8 r8 |
  g'16( fis' g' fis' g'8)\cresc r8 cis''8 r8 |
  d''16( cis'' d'' cis'' d''8) r8 d''8 r8 |
  d''16(\f cis'' d'' cis'' d''8) r8 d''8 r8 |
  % 20
  cis''4 r4 r4 |
  g''4\p ~ g''16(\cresc fis'' a'' g'' fis'' e'' d'' cis'') |
  d''8 e''16\trill( d''32 e'' fis''8) r8 r4 |
  g''4\p ~ g''16(\cresc fis'' a'' g'' fis'' e'' d'' cis'') |
  d''4(\p \after 8 \cresc c''4 b'4) |
  g''8.( e''16) cis''4(\f d''4) |
  r16 b'-.\p b'-. b'-. b'( a') a'-. a'-. a'( g') g'-. g'-. |
  % Room for "cresc." before the f
  fis'4 \after 8 -\tweak DynamicTextSpanner.minimum-length #7 \cresc g'2 ~ |
  % Keeps the slur off the sharp of bar 28
  g'4\f e'8-\shape #'((0 . 0) (0 . -2) (0 . -2) (0 . 0)) ( cis' a' ais') |
  b'16( d') d'-. d'-. d'8 r8 b'8\p r8 |
  % 30
  d''2\cresc ~ d''8 <d' e'>8\f |
  <d' fis'>2.\fp |
  r16 d''\cresc d'' d'' d'' d'' d'' d'' cis''\f cis'' cis'' cis'' |
  d''4 r4 <d' b' g''>8\f r16 g''16 |
  a''4( g''8) r8 r4 |
  % Keeps the slur off the sharp of bar 35
  g'4\p ~ g'8 e'4-\tweak details.accidental-collision #1000 ( cis''8) |
  cis''4( d''8) r8 <d' b' g''>8\f r16 g''16 |
  a''4( g''8) r8 r4 |
  g'4\p ~ g'8 e'4( g'8) |
  % Keeps the slur off the sharp of bar 39
  cis''4( d''8) g'8-\tweak details.accidental-collision #1000 (\cresc fis' <cis' e'>) |
  % 40
  d'4\p r4 r4 |
  b'4(\p g'8) r16. g'32( b'8. g'16) |
  cis''8.(\fp d''64 cis'' b' cis'' e''8) r8 r4 |
  % Keeps the slur off the sharp of bar 43
  fis'4-\tweak details.accidental-collision #1000 ( dis'8) r16. dis'32( fis'8. dis'16) |
  e'2( ais'4\cresc) |
  % Keeps the slur off the sharp of bar 45
  a'8-\tweak details.accidental-collision #1000 ( dis''8) e''8(\f b'4 e''8) |
  r16 c''\p c'' c'' c''( b') b'-. b'-. b'( a') a'-. a'-. |
  g'4( \after 8 \cresc a'4 gis'4) |
  g'4 ~ g'16(\f fis') fis'-. fis'-. fis'( g') g'-. g'-. |
  c'8\p r8 b8 r8 g4 |
  % 50
  g16( g') g'-. g'-. g'( bes) bes-. bes-. bes( a) a-. a-. |
  a16( a') a'-. a'-. a'( c') c'-. c'-. c'( b) b-. b-. |
  b16( b') b'-. b'-. b'(\cresc d') d'-. d'-. d'( c') c'-. c'-. |
  c'16(\f c'') c''-. c''-. c''8( fis' g' a') |
  b'4(\p g'8) r16. g'32( b'16. g'32 b'16. g'32) |
  a'8.( b'64 a' gis' a' c''8) r16. a32 f'16.( e'32) d'16.( c'32) |
  b4 ~ b8.(\cresc a16) c''8.( b'16) |
  a'4 ~ a'8 a'4\f a'8 |
  g'4( b'4) r4 |
  b'4(\p c''4) ~ c''16 c''(\f e'' c'') |
  % 60
  b'16(\f g' d' c' b d' g' b) c'( e' g' c'') |
  b'16(\p d'' b' g' d' b g b) c'( e' g' c'') |
  % Keeps the slur off the sharp of bar 62
  b'4 ~ b'16-\tweak details.accidental-collision #1000 (\cresc ais' a' g') fis'4\f |
  g'4 r8 g8( g') g' |
  c'4\p ~ c'8 c'4 c'8 ~ |
  % Keeps the slur off the sharp of bar 65
  c'8 a'8 ~ a'16-\shape #'((0 . 0) (0 . -2.5) (0 . -2.5) (0 . 0)) ( cis' d' cis' d' e' f' fis') |
  g'8.( e'32 c'32) g8 \after 8 \cresc g4 g8 |
  gis4( a8) a8(\f b c') |
  c'16(\p b c' b c'8) r8 c'8 r8 |
  % Keeps the slur off the sharp of bar 69
  d'16-\tweak details.accidental-collision #1000 ( cis' d' cis' d'8) r8 d'8 r8 |
  % 70
  fis'16( g' fis' g' fis'8)\cresc r8 fis'8 r8 |
  g'16( fis' g' fis' g'8) r8 g'8 r8 |
  g'16(\f fis' g' fis' g'8) r8 g'8 r8 |
  fis'4 r4 r4 |
  c''4\p ~ c''16( b' d'' c'' b' a' g' fis') |
  g'8\p a'16\trill( g'32 a' b'8) r8 r4 |
  c'''4 ~ c'''16(\cresc b'' d''' c''' b'' a'' g'' fis'') |
  g''4( f''4 e''4\cresc) |
  fis''4( ees''4\f d''4) |
  r16 e''-.\p e''-. e''-. e''( d'') d''-. d''-. d''( c'') c''-. c''-. |
  % 80
  b'4(\cresc c''2) ~ |
  c''4\f a'8( fis' d'' dis'') |
  e''16( g') g'-. g'-. g'8 r8 a'8\p r8 |
  f''16(\f g') g'-. g'-. g'8-. r8 b'8\p r8 |
  g''16(\f g') g'-. g'-. g'8\p r8 c''8 r8 |
  % Keeps the slur off the sharp of bar 85
  cis''16-\shape #'((0 . 0) (-0.5 . -1.25) (0 . -2.5) (0 . -1.25)) (\f cis') cis'-. cis'-. cis'8\p r8 cis''8 r8 |
  d''8.(\cresc d'16) d''8.( d'16) d''32(\f b' a' fis' d'' b' a' fis') |
  d''8 r8 r4 r4 |
  r16 d'16(\p g'\cresc) g'-. g'16 g' g' g' fis'\f fis' fis' fis' |
  g'4 r4 <g e' c''>8\f r16 c''16 |
  % 90
  d''4( c''8) r8 r4 |
  c'4\p ~ c'8 a4( fis'8) |
  fis'4( g'8) r8 <g e' c''>8\f r16 c''16 |
  d''4( c''8) r8 g'8\p r16 g'16 |
  gis'2.\cresc |
  % Keeps the slur off the natural of bar 95
  g'4\f ~ g'16-\shape #'((0 . 0) (0 . 1.25) (0 . 2.5) (0 . 1.25)) ( f'') f''-. f''-. f''( d'') d''-. d''-. |
  b'4(\p c''4) r4 |
  e'16( e'') e''-. e''-. e''(\cresc bes') bes'-. bes'-. bes'(\f g') g'-. g'-. |
  g'8 r8 r16 b'16-.\p b'( d'') d''( g') g'( b') |
  b'16(\cresc d'') d''( g'') g''( b') b'( d'') d''-.\f g'-. b'-. cis'-. |
  % 100
  d'16( g''\p) g''-. g''-. g''( b') b'( d'') d''( g') g'( b') |
  fis'8\cresc d'4 <c' d'>4 <c' d'>8\f |
  <b d'>16( d'\p) d'-. d'-. cis'( d') d'-. d'-. fis'4( |
  g'16)( d') d'-. d'-. cis'( d') d'-. d'-. c'4( |
  b8) r8 r8 <b' g''>8-.(\pp <b' g''>-. <b' g''>-.) |
  <b' g''>4 r4 r4 |
}
