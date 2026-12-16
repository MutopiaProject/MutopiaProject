\version "2.26.0"

% Bars 4 to 8, also bars 57 to 61
celloIIIA = {
  % Keeps the slur off the sharp of bar 4
  d8.. d'32-\tweak details.accidental-collision #1000 ( dis'4.\f) dis'8 |
  e'4( d'4) r4 |
  r8 c'8\p c' c' c' c' |
  g8\f g g g c c |
  g,8\p g, g, g, c, c, |
}

celloIII = {
  \clef bass
  % 1
  g4\p r4 r4 |
  c4 r4 r4 |
  % Slur below, as in the source, clear of the flags
  r8 r16. cis32-\tweak direction #DOWN ( \after 4 \cresc d2) ~ |
  \celloIIIA
  d,2.\cresc |
  % 10
  g,4\f r8 g8 c8 d8 |
  b4(\p g8) r16. g32( b8. g16) |
  a8.( b64 a gis a c'8) r16. a,32( e8. c16) |
  b,4 ~ b,8.( a,16) c'8.(\cresc b16) |
  a4( g8) g8(\f fis e) |
  a,8\p a a a a a |
  a,8 a a a a a |
  a,8 a\cresc a a a a |
  a,8 a a a a a |
  a,8\f a a a a a |
  % 20
  a4\p ~ a16(\cresc gis b a g fis e d) |
  cis8-.\p e8-. a,8 r8 r4 |
  a4\p ~ a16(\cresc gis b a g fis e d) |
  cis8-.\p e8-. a,8-. r8 r4 |
  d8 d d d\cresc d d |
  d8 d d\f d d d |
  g8\p r8 a8 r8 a,8 r8 |
  b,16( b) b-. b-. b( e) e-.\cresc e-. e( g) g-. g-. |
  g16(\f cis) cis-. cis-. cis( e) e-. e-. e( d) d-. d-. |
  g,16( g) g-. g-. g8 r8 g8\p r8 |
  % 30
  g2\cresc ~ g8 b8-.\f |
  a8-.\f fis'-.\p d'-. a-. fis-. d-. |
  a,8\cresc a, a, a, a,\f a, |
  d4 r4 g,8\f r16 g16 |
  fis4( g8) r8 r4 |
  r8 a,8(\p a) a a a |
  d4 ~ d8 r8 g,8\f r16 g16 |
  fis4( g8) r8 r4 |
  r8 a,8(\p a) a a a |
  d4 ~ d8 r8 r4 |
  % 40
  fis4(\p d8) r16. d32( fis8. d16) |
  g8.(\fp a64 g fis g b8) r8 r4 |
  e4( cis8) r16. cis32( e8. cis16) |
  fis8.(\fp g64 fis e fis a8) r8 r4 |
  g8 g fis fis c\cresc c |
  b,8 b, e\f e e e |
  a8\p r8 b8 r8 b,8 r8 |
  c16( c') c'-. c'-. c'( fis) fis-.\cresc fis-. fis( b) b-. b-. |
  b16( e) e-. e-. e(\f a) a-. a-. a( g) g-. g-. |
  a8\p r8 b8 r8 b,8\mf r8 |
  % 50
  c8\p c c c cis cis |
  d8 d d d dis dis |
  e8 e e\cresc e e e |
  fis16(\f g fis e) d( e d c b, c b, a,) |
  g,4\p r4 r4 |
  c4 r4 r4 |
  % Slur below, as in the source, clear of the flags
  r8 r16. cis32-\tweak direction #DOWN ( d2)\cresc ~ |
  \celloIIIA
  d,2.\cresc |
  g,4 r8 b8( c' d') |
  e'4(\p c'8) r16. c'32( e'16. c'32 e'16. c'32) |
  % Keeps the slur off the natural of bar 65
  d'8.-\tweak details.accidental-collision #1000 ( e'64 d' cis' d' f'8) r16. d32 bes32( a16.) g32( f16.) |
  e4 ~ e8.( d16) f'8.(\cresc e'16) |
  d'4( c'8) c8(\f b, a,) |
  d,8\p d d d d d |
  d,8 d d d d d |
  % 70
  d,8 d d\cresc d d d |
  d,8 d d d d d |
  d,8\f d d d d d |
  d4\p\cresc ~ d16( cis e d c b, a, g,) |
  fis,8-.\p a,8-. d,8-. r8 r4 |
  % Keeps the slur off the natural of bar 75
  d'4\p ~ d'16-\tweak details.accidental-collision #1000 (\cresc cis' e' d' c' b a g) |
  fis8-.\p a8-. d8-. r8 r4 |
  g,8 g g g g\cresc g |
  g8 g g\f g g g |
  c'8\p r8 d'8 r8 d8 r8 |
  % 80
  e16(\cresc e') e'-. e'-. e'( a) a-. a-. a( c') c'-. c'-. |
  c'16(\f fis) fis-. fis-. fis( a) a-. a-. a( g) g-. g-. |
  c16( c') c'-. c'-. c'8 r8 e'8\p r8 |
  d16(\f d') d'-. d'-. d'8-. r8 f'8\p r8 |
  e,16(\f e) e-. e-. e8\p r8 g8 r8 |
  % Keeps the slur off the flat of bar 85
  ees16-\shape #'((0 . 0) (-0.3 . -1.8) (-0.1 . -0.5) (0 . 0)) (\f ees,) ees,-. ees,-. ees,8\p r8 ees'8 r8 |
  r16 d16(\cresc d'8.) d16( d'8.) d16(\f d' d) |
  d'8 r8 r4 r4 |
  d,8\p d,\cresc d, d, d,\f d, |
  g,4 r4 c,8\f r16 c16 |
  % 90
  b,4( c8) r8 r4 |
  r8 d,8(\p d) d d d |
  g,4 ~ g,8 r8 c,8\f r16 c'16 |
  b4( c'8) r8 r4 |
  % Keeps the slur off the sharp of bar 94
  d,16(\p d) d-. d-. d-\shape #'((0 . 0) (0 . -0.8) (0 . -1.6) (0 . -0.8)) (\cresc gis,) gis,-. gis,-. gis,( b,) b,-. b,-. |
  b,16(\f d,) d,-. d,-. d,( g,) g,-. g,-. g,( b,) b,-. b,-. |
  c8\p c c c c c |
  % Room for "cresc." before the f
  cis8 cis cis-\tweak DynamicTextSpanner.minimum-length #7 \cresc cis cis\f cis |
  d8 r8 r4 r4 |
  r16 d16-.\p d(\cresc g) g( b,) b,( d) d-.\f g,-. b,-. cis,-. |
  % 100
  d,8 d\p d r8 r4 |
  d,16(\p\cresc c) c-. c-. c( fis,) fis,( a,) a,(\f d,) d,( fis,) |
  g,4 r4 d4(\p |
  g8) r8 r4 d4( |
  g,8) r8 r8 g'8-.(\pp g'-. g'-.) |
  g'4 r4 r4 |
}
