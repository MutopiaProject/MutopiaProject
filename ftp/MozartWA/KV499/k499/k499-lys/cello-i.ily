\version "2.26.0"

% Bars 5 to 12, also bars 146 to 153
celloIA = {
  a,1~ |
  a,4 e8.( cis16) a,2~ |
  a,1~ |
  a,4 e8.( cis16) a,2~ |
  % Keeps the slur off the sharp of bar 9
  a,4 a,-\tweak details.accidental-collision #1000 ( ais,) ais,( |
  % 10
  b,4 g,) r4 g,4( |
  fis,4 b, a,) a, |
  d4 a, d, r4 |
}

% Bars 83 to 86, also bars 87 to 90
celloIB = {
  a2. cis16( e8.) |
  a2.\cresc a,16( cis8.) |
  d2.\f b16( d'8.) |
  e'2\p e |
}

celloI = {
  \clef bass
  \repeat volta 2 {
    fis'4(\p |
    % 1
    d'8) r8 d'4( fis8) r8 fis4( |
    a2.) fis8.( d16) |
    a,4 a, a, a, |
    a,1~ |
    \celloIA
    R1*4 |
    \barNumberCheck 17
    r4 d'8.( b16) g4 g8.( e16) |
    cis4 fis8.( d16) b,4 b8.( g16) |
    fis4 b8.( gis16) a4 a, |
    % 20
    d4 r4 r2 |
    r4 b4 a a, |
    d4 r4 r4 a4 |
    fis4 d2\f( cis4) |
    b,2 ais, |
    b,2 r4 d'4(\p |
    cis'2) r4 ais4( |
    b4) b,2\sf( cis8 d) |
    e4\f gis b gis |
    e4 r4 r2 |
    % 30
    R1 |
    r4 a,4(\f a) a-. |
    a1~ |
    a4 a,( a) a-. |
    a1~ |
    a4 a, r8 a8(\p b cis') |
    d'8-. d'-. d'4-. r8 a8(\f b cis') |
    % Keeps the slur off the natural of bar 37
    d'8-. d'-. d'4-. r8 a8-\tweak details.accidental-collision #1000 (\p b c') |
    d'4 d' d'\cresc d' |
    dis'2\f dis |
    % 40
    e4 r4 r2 |
    % Keeps the slur off the sharp of bar 42
    r2 r4 b4-\tweak details.accidental-collision #1000 (\p |
    gis8) r8 gis4( b,8) r8 b,4( |
    e4) r4 r4 b4( |
    gis8) r8 gis4( b,8) r8 b,4( |
    e2.) d8.( b,16) |
    gis,8 r8 gis,4( b,8) r8 b,4( |
    e,2.)( \grace gis,8 fis,8 e,) |
    e,4 e, d, d, |
    cis,4 r4 r4 \tuplet 3/2 { e,8( fis, gis,) } |
    % 50
    a,4 a, b,\cresc b, |
    \tuplet 3/2 4 { cis8( d cis) a, b, cis d( e d) b, cis d } |
    e4(\f fis) r2 |
    r2 r4 a,4(\p |
    d2.) b,4 |
    e4( cis fis cis) |
    d4( b, e e,) |
    % Keeps the slur off the sharp of bar 58
    fis,2 r4 fis,4-\tweak details.accidental-collision #1000 ( |
    eis,2) r4 cis,4( |
    % Keeps the slur off the sharp of bar 60
    fis,2) r8 fis,8-\tweak details.accidental-collision #1000 ( a, fis, |
    % 60
    eis,2) r8 cis,8( eis, cis,) |
    fis,1~ |
    fis,1 |
    e,1~ |
    e,1 |
    f,2 r4 f,4( |
    e,2) r4 c,4( |
    f,2) r8 f,8( a, f, |
    e,2) r8 c,8( e, c,) |
    f,1~ |
    % 70
    f,1 |
    e,1~ |
    e,1 |
    a,4 r4 r4 d4( |
    dis4 e) r4 fis4( |
    g4 gis a) dis( |
    e4 cis d b,) |
    gis,4( a,) d( e) |
    a,4 \grace b16 a8( gis16 a) fis4( b8) r8 |
    r4 \grace d'16 cis'8( b16 cis') a4( d'8) r8 |
    % 80
    r4 \grace fis'16 e'8( d'16 e' cis'4 fis') |
    b4( e' a d')~ |
    d'4 cis'( d' e') |
    \celloIB
    \celloIB
    fis4\f b,2(\sf cis8 d) |
    e2\p e, |
    fis,4\f b,2(\sf cis8 d) |
    e2\p e, |
    a,4 cis e e, |
    a,4 cis e e, |
    a,8\pp r8 e8 r8 a8 r8 e8 r8 |
    a,4 r4 r4
  }
  r4 |
  a,8 r8 e8 r8 a8 r8 e8 r8 |
  % 100
  a,4 r4 r2 |
  \repeat volta 2 {
    R1 |
    r2 r4 a4\f( |
    f8) r8 f4( a,8) r8 a,4( |
    % Keeps the slur off the natural of bar 104
    c2.) a,8.-\tweak details.accidental-collision #1000 ( f,16) |
    c,4 c, c, c, |
    c,1~ |
    c,4 r4 r2 |
    R1 |
    r8 g'8-. f'-. g'-. e'-. g'-. f'-. g'-. |
    % 110
    e'8-. g'-. f'-. g'-. e'-. g'-. f'-. e'-. |
    f'8 f' e' f' d' f' e' f' |
    d'8 f' e' f' d' f' e' d' |
    e'8 e' d' e' cis' e' d' e' |
    cis'8 e' d' e' cis' e' d' cis' |
    d'4\p r4 r2 |
    r2 r4 d,4(\p |
    f,8) r8 f,4( a,8) r8 a,4( |
    c2.) f8.( ees16 |
    d4) r4 r2 |
    % 120
    r2 r4 bes,4( |
    d8) r8 d4( fis8) r8 fis4( |
    % Keeps the slur off the flat of bar 123
    a2.) d'8.-\tweak details.accidental-collision #1000 ( c'16 |
    bes4) r4 r2 |
    r2 r4 g,4( |
    % Keeps the slur off the natural of bar 126
    bes,8) r8 bes,4( d8) r8 d4-\tweak details.accidental-collision #1000 ( |
    \after 2 \cresc f2.) d8.( bes,16 |
    % Keeps the slur off the flat of bar 128
    g2.) ees8.-\tweak details.accidental-collision #1000 (\f bes,16 |
    % Keeps the slur off the flat of bar 129
    aes2.) f8.-\tweak details.accidental-collision #1000 ( bes,16 |
    bes2.) g8.( ees16 |
    % 130
    bes,1)~\dim-"calando" |
    bes,1 |
    bes,4\p f8.( d16 bes,4) f8.( d16 |
    bes,1) |
    a,4 r4 r4 a,4( |
    cis8) r8 cis4( e8) r8 e4( |
    a2) r2 |
    R1*3 |
    \barNumberCheck 140
    a'8(\mf-"calando" gis' a' gis' a' gis' a' gis') |
    a'8(\p gis' a' gis' a' g' fis' e' |
    d'8) r8 d'4( fis8) r8 fis4( |
    a2.) fis8.( d16) |
    a,4 a, a, a, |
    a,4 e8.( cis16) a,2~ |
    \celloIA
    R1*9 |
    \barNumberCheck 163
    r4 e4 d d, |
    g,4 r4 r2 |
    r4 d4 b, b\f |
    g2 dis |
    e2 r4 g4(\p |
    fis2) r4 dis4( |
    e4) e,2\sf( fis,8 g,) |
    % 170
    a,4\f cis e cis |
    a,4 r4 r2 |
    R1 |
    r4 d4(\f d') d'-. |
    d'1~ |
    d'4 d( d') d'-. |
    d'1~ |
    d'4 d r8 d8(\p e fis) |
    g8-. g-. g4 r8 d'8(\f e' fis') |
    % Keeps the slur off the natural of bar 179
    g'8-. g'-. g'4 r8 d8-\tweak details.accidental-collision #1000 (\p e f) |
    % 180
    g4 g g\cresc g |
    gis2\f gis,( |
    a,4-.) r4 r2 |
    r2 r4 e4(\p |
    cis8) r8 cis4( e,8) r8 e,4( |
    a,4) r4 r4 e'4( |
    cis'8) r8 cis'4( e8) r8 e4( |
    a2.) g8.( e16) |
    cis8 r8 cis4( e8) r8 e4( |
    a,2.)( \grace cis8 b,8 a,) |
    % 190
    a,4 a, g, g, |
    fis,4 r4 r4 \tuplet 3/2 { a,8( b, cis) } |
    d4 d e\cresc e |
    \tuplet 3/2 4 { fis8( g fis) d e fis g( a g) e fis g } |
    a4(\f b) r2 |
    R1 |
    r4 bes,4(\p g e |
    a4 fis b fis) |
    g4 e a a, |
    % Keeps the slur off the sharp of bar 200
    b,2 r4 b,4-\tweak details.accidental-collision #1000 ( |
    % 200
    ais,2) r4 fis,4( |
    % Keeps the slur off the sharp of bar 202
    b,2) r8 b,8-\tweak details.accidental-collision #1000 ( d b, |
    ais,2) r8 fis,8( ais, fis,) |
    b,1~ |
    b,1 |
    a,1~ |
    a,1 |
    bes,2 r4 bes,4( |
    a,2) r4 f,4( |
    bes,2) r8 bes,8( d bes, |
    % 210
    a,2) r8 f,8( a, f,) |
    bes,1~ |
    bes,1 |
    a,1~ |
    a,1 |
    d4 r4 r4 g4( |
    gis4 a) r4 b4( |
    c'4 cis' d') gis( |
    a4 fis g e) |
    cis4( d) g( a) |
    % 220
    d4 \grace e16 d8( cis16 d) b,4( e8) r8 |
    r4 \grace g16 fis8( e16 fis) d4( g8) r8 |
    % Keeps the slur off the flat and the natural of bar 223
    r4 \grace b16 a8-\tweak details.accidental-collision #1000 ( g16 a fis4 b |
    bes4 a gis g)~ |
    g4 fis( g a) |
    d2. fis16( a8.) |
    d'2.\cresc d,16( fis,8.) |
    g,2.\f e16( g8.) |
    a2\p a,2 |
    \after 2 \cresc d2. fis16( a8.) |
    % 230
    d'2. d,16( fis,8.) |
    g,2.\f e16( g8.) |
    a2\p a,2 |
    b,4\f e2\sf fis8( g) |
    a2\p a,2 |
    b,4\f e,2\sf fis,8( g,) |
    a,1\p |
    d4 fis a a, |
    d4 fis a a, |
    d8\pp r8 a8 r8 d'8 r8 a8 r8 |
    % 240
    d4 r4 r2 |
  }
  \alternative {
    {
      d'8 r8 a8 r8 d'8 r8 a8 r8 |
      d'4 r4 r2 |
    }
    {
      b,8 r8 fis8 r8 b8 r8 fis8 r8 |
      b,4 r4 r2 |
    }
  }
  g8 r8 d'8 r8 g'8 r8 d'8 r8 |
  g4 r4 r2 |
  R1*4 |
  \barNumberCheck 251
  gis8-. b-. a-. b-. gis-. b-. a-. b-. |
  gis8-. b-. a-. b-. gis-. b-. a-. b-. |
  a1 |
  a,1 |
  d4 r4 r2 |
  R1*3 |
  \barNumberCheck 259
  d,8( cis, d, cis, d, cis, d, cis,) |
  % 260
  d,8( cis, d, cis, d, cis, d, cis,) |
  d,1~\cresc |
  d,1~\f |
  d,4 r4 r4 a,4(\p |
  d,4) r4 r4 a4( |
  d4) r4 r2 |
  R1 |
  r4 a8\pp r8 d'8 r8 a8 r8 |
  d'4 r4 r2 |
}
