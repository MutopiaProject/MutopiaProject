\version "2.26.0"

% Bars 132 to 136, also bars 140 to 144
celloIVA = {
  a8 a a a |
  a8 a a a |
  a8 a a a |
  a4 d4 |
  e4 e4 |
}

% Bars 199 to 202, also bars 203 to 206
celloIVB = {
  d2 ~ |
  % 200
  d2 ~ |
  d2 ~ |
  d4 d,4 |
}

celloIV = {
  \clef bass
  \repeat volta 2 {
    % 1
    R2*21 |
    \barNumberCheck 22
    \tuplet 3/2 { a8(\f gis b } \tuplet 3/2 { a g fis) } |
    \tuplet 3/2 { e8( dis fis } e8) r8 |
    \tuplet 3/2 { g8( fis a } g8) r8 |
    R2 |
    % Keeps the slur off the natural of bar 26
    \tuplet 3/2 { b8-\tweak details.accidental-collision #1000 ( a c' } \tuplet 3/2 { b a g) } |
    \tuplet 3/2 { fis8( e g } fis8) r8 |
    \tuplet 3/2 { a8( gis b } a8) r8 |
    R2 |
    % 30
    \tuplet 3/2 { c'8( b d' } \tuplet 3/2 { c' b a) } |
    \tuplet 3/2 { g8( fis a } g8) r8 |
    % Keeps the slur off the natural of bar 32
    \tuplet 3/2 { b8-\tweak details.accidental-collision #1000 ( a c' } b8) r8 |
    R2 |
    \tuplet 3/2 { d'8( cis' e' } \tuplet 3/2 { d' cis' b) } |
    a2 |
    \tuplet 3/2 { d'8( cis' e' } \tuplet 3/2 { d' cis' b) } |
    a2 |
    % Keeps the slur off the flat of bar 38
    \tuplet 3/2 { d'8-\tweak details.accidental-collision #1000 ( cis' e' } \tuplet 3/2 { d' c' bes) } |
    a4 r4 |
    % 40
    a8\p r8 a8 r8 |
    a4 r4 |
    a,4\pp a,4 |
    a,2\fermata |
    d,8\p d d d |
    d8 d d d |
    d8 d d d |
    d8 d d d |
    d,8 d d d |
    d8 d d d |
    % 50
    d8 d d d |
    d8 d d d |
    d2 |
    g,2 |
    a,2 |
    b,2 |
    fis,2 |
    g,2 |
    a,2 |
    d8 d fis a |
    % 60
    d'2 |
    g2 |
    a2 |
    b2 |
    fis2 |
    g2 |
    a2 |
    b2 |
    c'2\cresc |
    b2 |
    % 70
    a2\f |
    b8 b b b |
    b8 b a a |
    gis8 gis b b |
    gis8 gis e e |
    a2\p ~ |
    a2 |
    a,2 ~ |
    a,2 ~ |
    a,2 ~ |
    % 80
    a,2 ~ |
    a,2 ~ |
    a,2 ~ |
    a,2 ~ |
    a,2 |
    a2 ~ |
    a2 ~ |
    a4 a,4 |
    a2 ~ |
    a2 ~ |
    % 90
    a2 ~ |
    a4 a,4 |
    % Keeps the slur off the natural of bar 92
    \tuplet 3/2 { bes8-\tweak details.accidental-collision #1000 (\f a c' } \tuplet 3/2 { bes a g) } |
    f2 |
    f,2 ~ |
    f,4 f4 |
    f4 f4 |
    e4 r4 |
    r4 \tuplet 3/2 { r8 gis,-.\p fis,-. } |
    \tuplet 3/2 { e,8-. b,-. a,-. } \tuplet 3/2 { gis,-. d-. cis-. } |
    % 100
    \tuplet 3/2 { b,8 fis e } \tuplet 3/2 { d b a } |
    gis4(\f a8)\p r8 |
    r4 \tuplet 3/2 { r8 gis,-. fis,-. } |
    \tuplet 3/2 { e,8-. b,-. a,-. } \tuplet 3/2 { gis,-. d-. cis-. } |
    \tuplet 3/2 { b,8 fis e } \tuplet 3/2 { d b a } |
    gis4(\f a8)\p r8 |
    R2*4 |
    \barNumberCheck 110
    cis2(\sf |
    d4)\p d4 |
    e4 e,4 |
    a,4 r4 |
    R2*3 |
    \barNumberCheck 117
    \tuplet 3/2 { r8 e'(\f d' } \tuplet 3/2 { cis')\p a-. gis-. } |
    \tuplet 3/2 { fis8-. e-. d-. } \tuplet 3/2 { cis-. b,-. a,-. } |
    gis,4 r4 |
    % 120
    R2 |
    \tuplet 3/2 { r8 e'(\f d' } \tuplet 3/2 { cis')\p a-. gis-. } |
    \tuplet 3/2 { fis8-. e-. d-. } \tuplet 3/2 { cis-. b,-. a,-. } |
    e2 ~ |
    e2 |
    dis2\cresc ~ |
    dis2 |
    e4\f r4 |
    e4 r4 |
    e4 r4 |
    % 130
    e,2 |
    a,8\p a a a |
    \celloIVA
    a,8 a a a |
    a8 a a a |
    a8 a a a |
    % 140
    \celloIVA
    a,2\f ~ |
    a,2 ~ |
    a,2 ~ |
    a,2 |
    a,8 r8 r4 |
    % 150
    a8\p r8 a8 r8 |
    a4 r4 |
    a8 r8 a8 r8 |
    a4 r4 |
    a8 r8 a8 r8 |
  }
  \alternative {
    {
      d'4 r4 |
    }
    {
      d'4 r4 |
    }
  }
  \repeat volta 2 {
    d'8\p\cresc r8 d'8 r8 |
    <a d'>4 r4 |
    d'8 r8 d'8 r8 |
    % 160
    d'4\f r4 |
    d'4 r4 |
    d'4 r4 |
    R2 |
    g,8\p g g g |
    g8 g g g |
    g8 g g g |
    g8 g g g |
    g,8 g g g |
    g8 g g g |
    % 170
    g8 g g g |
    g8 g g g |
    g2( |
    c2) |
    d4( dis |
    e4 d) |
    c2( |
    d2) |
    e4( eis |
    fis4) r4 |
    % 180
    R2*2 |
    \barNumberCheck 182
    \tuplet 3/2 { e8( dis fis } \tuplet 3/2 { e d cis) } |
    b,2 |
    \tuplet 3/2 { d8( cis e } \tuplet 3/2 { d cis b,) } |
    a,2 |
    \tuplet 3/2 { c8( b, d } \tuplet 3/2 { c b, a,) } |
    g,2( |
    fis,2 |
    eis,2 |
    % 190
    e,2 |
    dis,2 |
    d,2 |
    cis,4) r4 |
    r8 fis,16( cis e8-.) e-. |
    e8(\trill dis) dis4 |
    r8 e,16( b, d8-.) d-. |
    d8(\trill cis) cis4 |
    r4 d,4\p |
    \celloIVB
    \celloIVB
    d4 r4 |
    R2*12 |
    \barNumberCheck 220
    % Keeps the slur off the flat of bar 220
    \tuplet 3/2 { a8-\tweak details.accidental-collision #1000 (\f g bes } \tuplet 3/2 { a g f) } |
    % Keeps the slur off the natural of bar 221
    \tuplet 3/2 { e8-\tweak details.accidental-collision #1000 ( d f } e8) r8 |
    \tuplet 3/2 { g8( fis a } g8) r8 |
    R2 |
    % Keeps the slur off the natural of bar 224
    \tuplet 3/2 { bes8-\tweak details.accidental-collision #1000 ( a c' } \tuplet 3/2 { bes a g) } |
    \tuplet 3/2 { f8( e g } f8) r8 |
    % Keeps the slur off the flat of bar 226
    \tuplet 3/2 { a8-\tweak details.accidental-collision #1000 ( g bes } a8) r8 |
    R2 |
    % Keeps the slur off the flat of bar 228
    \tuplet 3/2 { c'8-\tweak details.accidental-collision #1000 ( bes d' } \tuplet 3/2 { c' bes a) } |
    g2 ~ |
    % 230
    \tuplet 3/2 { g8( e g } \tuplet 3/2 { f e d) } |
    c4 g ~ |
    \tuplet 3/2 { g8( e g } \tuplet 3/2 { f e d) } |
    c4 r4 |
    c'8\p r8 c'8 r8 |
    c'4 r4 |
    c4\pp c |
    c2\fermata |
    f,8\p f f f |
    f8 f f f |
    % 240
    f8 f f f |
    f8 f f f |
    f,8 f f f |
    f8 f f f |
    f8 f f f |
    f8 f f f |
    f2\f ~ |
    \tuplet 3/2 { f8( e g } \tuplet 3/2 { f e d) } |
    c2 ~ |
    \tuplet 3/2 { c8( b, d } \tuplet 3/2 { c bes, a,) } |
    % 250
    g,4 g ~ |
    \tuplet 3/2 { g8( fis a } \tuplet 3/2 { g f e) } |
    d2 ~ |
    \tuplet 3/2 { d8( cis e } \tuplet 3/2 { d c b,) } |
    a,4 b, |
    e,4 fis,4 |
    b,4 cis4 |
    fis,4 gis, |
    cis4 r4 |
    R2 |
    % 260
    b,4 ~ \tuplet 3/2 { b,8( cis dis) } |
    % Keeps the slur off the sharp of bar 261
    e4 ~ \tuplet 3/2 { e8-\tweak details.accidental-collision #1000 ( fis gis) } |
    a4 ~ \tuplet 3/2 { a8( b cis') } |
    d'2\p ~ |
    d'2 ~ |
    d'2 ~ |
    d'4 d |
    d'2\f ~ |
    d'2 ~ |
    d'2 ~ |
    % 270
    d'4 d |
    % Keeps the slur off the natural of bar 271
    \tuplet 3/2 { ees'8-\tweak details.accidental-collision #1000 (\f d' f' } \tuplet 3/2 { ees' d' c') } |
    bes2 |
    bes,2 ~ |
    bes,4 bes |
    bes4 bes |
    a4 r4 |
    r4 \tuplet 3/2 { r8 cis-.\p b,-. } |
    \tuplet 3/2 { a,8-. e-. d-. } \tuplet 3/2 { cis-. g-. fis-. } |
    \tuplet 3/2 { e8-. b-. a-. } \tuplet 3/2 { g-. e'-. d'-. } |
    % 280
    cis'4(\f d'8)\p r8 |
    r4 \tuplet 3/2 { r8 cis\p b, } |
    \tuplet 3/2 { a,8 e d } \tuplet 3/2 { cis g fis } |
    \tuplet 3/2 { e8 b a } \tuplet 3/2 { g e' d' } |
    cis'4(\f d'8)\p r8 |
    R2*4 |
    \barNumberCheck 289
    fis,2\sf( |
    % 290
    g,4)\p g |
    a4 a, |
    d4 r4 |
    R2*3 |
    \barNumberCheck 296
    \tuplet 3/2 { r8 a(\f g } \tuplet 3/2 { fis)\p d-. cis-. } |
    \tuplet 3/2 { b,8-. a,-. g,-. } \tuplet 3/2 { fis,-. e,-. d,-. } |
    cis,4 r4 |
    R2 |
    % 300
    \tuplet 3/2 { r8 a'(\f g' } \tuplet 3/2 { fis')\p d'-. cis'-. } |
    \tuplet 3/2 { b8-. a-. g-. } \tuplet 3/2 { fis e d } |
    g2 ~ |
    g2 |
    gis2\cresc ~ |
    gis2 |
    a4\f r4 |
    a4 r4 |
    a4 r4 |
    a,2 |
    % 310
    d8\p d' d' d' |
    d'8 d' d' d' |
    d'8 d' d' d' |
    d'8 d' d' d' |
    d'4 g( |
    a4) a, |
    d8 d d d |
    d8 d d d |
    g,8 g, g, g, |
    a,8 a, a, a, |
    % 320
    b,8\cresc b, b, b, |
    cis8 cis cis cis |
    d8 d d d |
    e8 e e e |
    fis8 fis fis fis\! |
    g8 g g g |
    a4(\f ais |
    b4\p g |
    a4) r4 |
    a,4 r4 |
    % 330
    d,2\f ~ |
    d,2 |
    d2 ~ |
    d2 |
    d'4 r4 |
  }
  R2*8 |
  \barNumberCheck 343
  \tuplet 3/2 { c'8(\p b d' } \tuplet 3/2 { c' a g) } |
  \tuplet 3/2 { fis8( e g } fis8) r8 |
  \tuplet 3/2 { gis8( fis a } gis8) r8 |
  \tuplet 3/2 { e8( dis fis } e8) r8 |
  \tuplet 3/2 { fis8( e g } fis8) r8 |
  g2\f ~ |
  g2 |
  % 350
  a4 a |
  a4 a |
  a2\p( |
  gis2 |
  g2 |
  fis2) |
  g4\f r4 |
  R2 |
  a,4 a, |
  a,4( g,) |
  % 360
  fis,2\p ~ |
  fis,2 |
  cis2 ~ |
  cis2 |
  d4 g, |
  a,2 |
  \tuplet 3/2 { d'8(\f cis' e' } \tuplet 3/2 { d' cis' b } |
  \tuplet 3/2 { a8 gis b } \tuplet 3/2 { a g fis) } |
  \tuplet 3/2 { e8( dis fis } \tuplet 3/2 { e d cis } |
  \tuplet 3/2 { b,8 ais, cis } \tuplet 3/2 { b, a, g,) } |
  % 370
  fis,4-. r4 |
  gis,4-. r4 |
  a,2\p ~ |
  a,2 |
  d4 r4 |
  R2*4 |
  \barNumberCheck 379
  d4 d |
  % 380
  a,4 r4 |
  a,4 a, |
  d4 r4 |
  a,4\f r4 |
  d,4 r4 |
}
