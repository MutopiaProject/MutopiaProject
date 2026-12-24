\version "2.26.0"

% Bars 1 to 5, also bars 335 to 339
violaIVA = {
  R2 |
  d'4\p r4 |
  d'4 r4 |
  R2*2 |
}

% Bars 6 to 9, also bars 340 to 343
violaIVB = {
  d'4 r4 |
  d'4 r4 |
  R2*2 |
}

% Bars 10 to 21, also bars 208 to 219
violaIVC = {
  d'2 ~ |
  d'2 ~ |
  d'2 ~ |
  d'2 |
  d2 ~ |
  d2 ~ |
  d2 ~ |
  d4 r4 |
  r4 a4 |
  d'4 r4 |
  % 20
  r4 a4 |
  d4 r4 |
}

% Bars 114 to 117, also bars 118 to 121
violaIVD = {
  \tuplet 3/2 { e'8 e' e' } \tuplet 3/2 { e' e' e' } |
  \tuplet 3/2 { e'8 e' e' } \tuplet 3/2 { e' e' e' } |
  \tuplet 3/2 { e'8 e' e' } \tuplet 3/2 { e' e' e' } |
  \tuplet 3/2 { e'8(\f e'') e'-. } \tuplet 3/2 { e'\p e' e' } |
}

violaIV = {
  \clef alto
  \repeat volta 2 {
    % 1
    \violaIVA
    \barNumberCheck 6
    \violaIVB
    \barNumberCheck 10
    \violaIVC
    \tuplet 3/2 { a8(\f gis b } \tuplet 3/2 { a g fis) } |
    % Keeps the slur off the sharp of bar 23
    \tuplet 3/2 { e8-\tweak details.accidental-collision #1000 ( dis fis } e8) r8 |
    \tuplet 3/2 { g8( fis a } g8) r8 |
    R2 |
    \tuplet 3/2 { b8( a c' } \tuplet 3/2 { b a g) } |
    \tuplet 3/2 { fis8( e g } fis8) r8 |
    % Keeps the slur off the sharp of bar 28
    \tuplet 3/2 { a8-\tweak details.accidental-collision #1000 ( gis b } a8) r8 |
    R2 |
    % 30
    \tuplet 3/2 { c'8( b d' } \tuplet 3/2 { c' b a) } |
    \tuplet 3/2 { g8( fis a } g8) r8 |
    \tuplet 3/2 { b8( a c' } b8) r8 |
    R2 |
    \tuplet 3/2 { d'8( cis' e' } \tuplet 3/2 { d' cis' b) } |
    e'2 |
    \tuplet 3/2 { d'8( cis' e' } \tuplet 3/2 { d' cis' b) } |
    e'2 |
    % Keeps the slur off the flat of bar 38
    \tuplet 3/2 { d'8-\tweak details.accidental-collision #1000 ( cis' e' } \tuplet 3/2 { d' c' bes) } |
    a4 r4 |
    % 40
    cis''8\p r8 cis''8 r8 |
    cis''4 r4 |
    % Keeps the pp off the bar line
    e4-\tweak extra-spacing-width #'(-0.5 . 0) \pp e4 |
    e2\fermata |
    R2*2 |
    \barNumberCheck 46
    b2 |
    cis'4.(\startTrillSpan b16\stopTrillSpan cis') |
    d'4 r4 |
    R2 |
    % 50
    b2 |
    cis'4.(\startTrillSpan b16\stopTrillSpan cis') |
    d'2 |
    b4( e4) |
    e4. e8 |
    e8( d) d4 |
    a2( |
    b2) |
    e4.( g8) |
    fis4 r4 |
    % 60
    fis'2( |
    b'2) |
    e'4. e'8 |
    e'8( d') d'4 |
    a'2( |
    b'2) |
    c''4( a'8 fis') |
    d'2 |
    a'4.(\cresc fis'8) |
    d'2 |
    % 70
    c''4(\f a'8 fis') |
    f'8 f' f' f' |
    e'8 e' e' e' |
    e'8 e' e' e' |
    e'8 e' e' e' |
    e'4 r4 |
    % Keeps the slur off the sharp of bar 77
    a2-\tweak details.accidental-collision #1000 (\p |
    gis4) r4 |
    b4 r4 |
    \tuplet 3/2 { d''8( cis'' e'' } d''8) r8 |
    % 80
    gis2( |
    g4) r4 |
    cis'4 r4 |
    \tuplet 3/2 { e''8( dis'' fis'' } e''8) r8 |
    cis'4 ~ \tuplet 3/2 { cis'8( d' e') } |
    f'2( |
    c'2 |
    cis'2) |
    cis'2( |
    d'2 |
    % 90
    c'2 |
    cis'2) |
    cis'4\f ~ \tuplet 3/2 { cis'8( d' e') } |
    f'4 d'4 |
    % Keeps the slur off the flat of bar 94
    \tuplet 3/2 { d'8-\tweak details.accidental-collision #1000 ( cis' e' } \tuplet 3/2 { d' c' bes) } |
    a4 a'4 ~ |
    a'4 a4 |
    b4 r4 |
    R2*3 |
    \barNumberCheck 101
    \tuplet 3/2 { r8 e''(\f d'' } \tuplet 3/2 { cis'')\p a'-. gis'-. } |
    \tuplet 3/2 { fis'8 e' d' } \tuplet 3/2 { cis' b a } |
    gis4 r4 |
    R2 |
    \tuplet 3/2 { r8 e''(\f d'' } \tuplet 3/2 { cis'')\p a'-. gis'-. } |
    \tuplet 3/2 { fis'8 e' d' } \tuplet 3/2 { cis' b a } |
    d'2 ~ |
    d'2 |
    cis'4( d'4) |
    % 110
    cis'2\sf |
    a'4.(\p fis'8) |
    % Keeps the slur off the sharp of bar 112
    e'4-\tweak details.accidental-collision #1000 ( gis'4) |
    \tuplet 3/2 { a'8\p e' e' } \tuplet 3/2 { e' e' e' } |
    \violaIVD
    \violaIVD
    \tuplet 3/2 { e'8 e' e' } \tuplet 3/2 { e' e' e' } |
    fis'2 ~ |
    fis'2 ~ |
    fis'2\cresc ~ |
    \tuplet 3/2 { fis'8( eis' fis') } \tuplet 3/2 { fis'( eis' fis') } |
    a'4\f r4 |
    a'4 r4 |
    e'4 r4 |
    % 130
    cis'4( b4) |
    a4\p r4 |
    R2 |
    fis'2\p |
    gis'4.\trill( fis'16 gis') |
    a'4 r8 fis'8 |
    fis'8( e') e'( d') |
    cis'4 r4 |
    R2 |
    fis'2 |
    % 140
    gis'4.\trill( fis'16 gis') |
    a'4.( ais'8 |
    b'8 fis' gis' e') |
    a'4 r8 fis'8 |
    fis'8( e') e'( d') |
    cis'4\f ~ \tuplet 3/2 { cis'8( b a) } |
    gis4 ~ \tuplet 3/2 { gis8( a b) } |
    cis'4 ~ \tuplet 3/2 { cis'8( b a) } |
    gis4 ~ \tuplet 3/2 { gis8( a b) } |
    cis'8 r8 r4 |
    % 150
    cis'8\p r8 cis'8 r8 |
    d'4 r4 |
    <b d'>8 r8 <b d'>8 r8 |
    <cis' e'>4 r4 |
    <g' a'>8 r8 <g' a'>8 r8 |
  }
  \alternative {
    {
      <fis' a'>4 r4 |
    }
    {
      <fis' a'>4 r4 |
    }
  }
  \repeat volta 2 {
    fis'8\p\cresc r8 fis'8 r8 |
    g'4 r4 |
    g'8 r8 g'8 r8 |
    % 160
    <fis' a'>4\f r4 |
    c''4 r4 |
    fis'4 r4 |
    R2*3 |
    \barNumberCheck 166
    e'2\p |
    fis'4.(\trill e'16 fis') |
    g'4 r4 |
    R2 |
    % 170
    e'2 |
    fis'4.(\trill e'16 fis') |
    g'2 |
    e'4( a) ~ |
    a4( fis') |
    e'4 f'8( e') |
    e'2 |
    f'4 b ~ |
    % Keeps the slur off the sharp of bar 178
    b4-\tweak details.accidental-collision #1000 ( gis') |
    r8 fis16( cis' e'8) e'-. |
    % 180
    d'2 |
    e'2 |
    cis'4 r4 |
    \tuplet 3/2 { a'8(\f gis' b' } \tuplet 3/2 { a' g' fis') } |
    e'2 |
    \tuplet 3/2 { g'8( fis' a' } \tuplet 3/2 { g' fis' e') } |
    d'2 |
    f'4 d'4 ~ |
    d'4 d'4 ~ |
    d'8( b cis' d') |
    % 190
    cis'2 |
    dis'4( fis'4) ~ |
    % Keeps the slur off the sharp of bar 192
    fis'8-\tweak details.accidental-collision #1000 ( a' gis' fis') |
    % Keeps the slur off the sharp of bar 193
    eis'8 cis'16-\shape #'((0 . 0) (0 . 0.4) (0 . 0.4) (0 . 0)) ( gis' b'8) b'-. |
    b'8(\trill ais') ais'4-. |
    r8 b16( fis' a'8) a'-. |
    a'8(\trill gis') gis'4-. |
    r8 a16( e' g'8) g'-. |
    g'8(\trill fis') fis'4 |
    r4 d'4\p( |
    % 200
    b'4 g' |
    e'4 d') |
    c'2 ~ |
    % Keeps the slur off the natural of bar 204
    c'4 e'4-\shape #'((0 . 0) (0 . 1) (0 . 1) (0 . 0)) ( |
    c''4 a' |
    fis'4 ees' |
    c'4 a |
    fis4 d) |
    \violaIVC
    % 220
    \tuplet 3/2 { a8(\f g bes } \tuplet 3/2 { a g f) } |
    \tuplet 3/2 { e8( d f } e8) r8 |
    \tuplet 3/2 { g8( fis a } g8) r8 |
    R2 |
    \tuplet 3/2 { bes8( a c' } \tuplet 3/2 { bes a g) } |
    \tuplet 3/2 { f8( e g } f8) r8 |
    \tuplet 3/2 { a8( g bes } a8) r8 |
    R2 |
    \tuplet 3/2 { c'8( bes d' } \tuplet 3/2 { c' bes a) } |
    c'2 ~ |
    % 230
    c'2 ~ |
    c'2 ~ |
    c'2 ~ |
    c'4 r4 |
    e''8\p r8 e''8 r8 |
    e''4 r4 |
    g4\pp g |
    g2\fermata |
    R2*2 |
    \barNumberCheck 240
    d'2\p |
    \pitchedTrill e'4.(\startTrillSpan f' d'16\stopTrillSpan e') |
    f'4 r4 |
    R2 |
    d'2 |
    \pitchedTrill e'4.(\startTrillSpan f' d'16\stopTrillSpan e') |
    \tuplet 3/2 { f'8(\f e' g' } \tuplet 3/2 { f' e' d') } |
    c'4 d' |
    g4 r4 |
    e'4 fis'4 |
    % 250
    % Keeps the slur off the flat of bar 250
    \tuplet 3/2 { g'8-\tweak details.accidental-collision #1000 ( fis' a' } \tuplet 3/2 { g' f' ees') } |
    d'4 e'4 |
    a4 r4 |
    fis'4 gis' |
    \tuplet 3/2 { a'8( gis' b' } \tuplet 3/2 { a' g' fis') } |
    gis'4 ais' |
    \tuplet 3/2 { b'8( ais' cis'' } \tuplet 3/2 { b' a' gis') } |
    ais'4 bis' |
    cis''4 \tuplet 3/2 { cis8( dis eis) } |
    fis4 ~ \tuplet 3/2 { fis8( gis ais) } |
    % 260
    b4 a'4 ~ |
    \tuplet 3/2 { a'8( gis' b' } \tuplet 3/2 { a' gis' fis') } |
    e'4 g'4 ~ |
    g'4\p \tuplet 3/2 { fis'8( g' a') } |
    % Keeps the slur off the natural of bar 265
    b'2-\tweak details.accidental-collision #1000 ( |
    f'2) |
    fis'2 |
    fis'2\f |
    g'2( |
    f'2) |
    % 270
    fis'2 |
    fis'4\f ~ \tuplet 3/2 { fis'8( g' a') } |
    bes'4 g' ~ |
    \tuplet 3/2 { g'8( fis' a' } \tuplet 3/2 { g' f' ees') } |
    d'4 d'' ~ |
    d''4 d' |
    e'4 r4 |
    R2*3 |
    \barNumberCheck 280
    \tuplet 3/2 { r8 a'(\f g' } \tuplet 3/2 { fis')\p d'-. cis'-. } |
    \tuplet 3/2 { b8 a g } \tuplet 3/2 { fis e d } |
    cis4 r4 |
    R2 |
    \tuplet 3/2 { r8 a'(\f g' } \tuplet 3/2 { fis')\p d'-. cis'-. } |
    \tuplet 3/2 { b8 a g } \tuplet 3/2 { fis e d } |
    g2 ~ |
    g4 g'( |
    fis'4 g') |
    <d' d''>2\sf |
    % 290
    d''4.\p( b'8) |
    a'4( cis') |
    d'4 r4 |
    R2 |
    \tuplet 3/2 { g8\p g g } \tuplet 3/2 { g g g } |
    \tuplet 3/2 { g8 g g } \tuplet 3/2 { g g g } |
    \tuplet 3/2 { e8\f e e } \tuplet 3/2 { fis\p fis fis } |
    \tuplet 3/2 { fis8 fis' fis' } \tuplet 3/2 { fis' fis' fis' } |
    \tuplet 3/2 { g'8 g' g' } \tuplet 3/2 { g' g' g' } |
    \tuplet 3/2 { g'8 g' g' } \tuplet 3/2 { g' g' g' } |
    % 300
    \tuplet 3/2 { e'8\f e' e' } \tuplet 3/2 { fis'\p fis' fis' } |
    \tuplet 3/2 { fis'8 fis' fis' } \tuplet 3/2 { fis' fis' fis' } |
    fis'2 ~ |
    fis'2 |
    \tuplet 3/2 { f'8(\cresc e' f') } \tuplet 3/2 { f'( e' f') } |
    f'2( |
    fis'4)\f r4 |
    a'4 r4 |
    a'4 r4 |
    fis'4( e') |
    % 310
    d'4\p r4 |
    R2 |
    b'2\p |
    cis''4.\trill( b'16 cis'') |
    d''4 r8 b'8 |
    b'8( a') a'( g') |
    fis'4 r4 |
    R2 |
    b2 |
    cis'4.(\startTrillSpan b16\stopTrillSpan cis') |
    % 320
    d'4\cresc d |
    a4.( ais8) |
    b2 |
    cis'4.(\startTrillSpan b16\stopTrillSpan cis') |
    d'4.( dis'8\!) |
    e'8( b e' d') |
    cis'2(\f |
    d'4\p b) |
    a4 r4 |
    g4 r4 |
    % 330
    fis4\f ~ \tuplet 3/2 { fis8( e d) } |
    cis4 ~ \tuplet 3/2 { cis8( d e) } |
    fis4 \tuplet 3/2 { fis'8( e' d') } |
    cis'4 ~ \tuplet 3/2 { cis'8( d' e') } |
    fis'4 r4 |
  }
  \violaIVA
  \barNumberCheck 340
  \violaIVB
  \barNumberCheck 344
  a'2( |
  f'2 |
  g'2 |
  dis'2) |
  e'2\f ~ |
  e'4 b |
  % 350
  a2 ~ |
  a2 |
  c'2\p( |
  f'2 |
  bes2 |
  dis'2) |
  e'4\f r4 |
  R2 |
  \tuplet 3/2 { fis8( d fis } \tuplet 3/2 { a fis d) } |
  \tuplet 3/2 { a8( fis d } \tuplet 3/2 { a g e) } |
  % 360
  a2\p ~ |
  a2 ~ |
  a2 ~ |
  a2 |
  a4( b) |
  a2 |
  r4 fis'4\f |
  a'4 a |
  b4 b'8. cis''16 |
  d''4 d'8. e'16 |
  % 370
  fis'4-. r4 |
  gis'4-. r4 |
  a2\p |
  <g a>2 |
  <fis a>4 r4 |
  d'4 d' |
  a4 r4 |
  <a g'>4 <a g'> |
  <d' fis'>4 r4 |
  <fis a>4 <fis a> |
  % 380
  <g a>4 r4 |
  <e a>4 <e a> |
  <fis a>4 r4 |
  a4\f r4 |
  d4 r4 |
}
