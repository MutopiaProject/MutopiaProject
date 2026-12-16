\version "2.26.0"

% Bars 1 to 12, also bars 142 to 153
violaIA = {
  d'8) r8 d'4( fis8) r8 fis4( |
  a2.) fis8.( d16) |
  a4 a a a |
  a2. cis8.( e16) |
  g4 g g g |
  g2. cis8.( e16) |
  g4 g g g |
  g2. e8.( g16) |
  cis'4 cis' cis' cis' |
  % 10
  d'4( b) r4 e4( |
  fis4 g a) << { a4 } \\ { g4 } >> |
  << { a2~ a4 } \\ { g2( fis4) } >> r4 |
}

violaI = {
  \clef alto
  \repeat volta 2 {
    fis'4(\p |
    % 1
    \violaIA
    R1*3 |
    \barNumberCheck 16
    r2 r4 d''4( |
    fis'8) r8 fis'4( b'8) r8 b'4( |
    e'4 a'2) g'8.( e'16) |
    d'4 d' d' e'8.( fis'16) |
    % 20
    d'4 r4 r2 |
    r4 d'8( e' fis' g' e' fis') |
    d'4 r4 r4 e'8.( fis'16) |
    d'4 fis'(\f e') e' |
    fis'2 fis' |
    fis'2 r4 d'4(\p |
    e'2) r4 fis'4~ |
    % Keeps the slur off the sharp of bar 27
    fis'4-\tweak details.accidental-collision #1000 ( ais') b' r4 |
    b1~\f |
    b4 e e' e' |
    % 30
    e'1~\p |
    e'2. cis'4\f |
    d'4.( e'8 fis' e' fis' d') |
    cis'4( a) r4 cis'4 |
    d'8( e' fis' e' fis' e' fis' d') |
    cis'4( a) e'2~\p |
    e'8 e'-. e'-. e'-. e'2~\f |
    % Keeps the slur off the natural of bar 38
    e'8 e'-. e'-. e'-. e'2-\tweak details.accidental-collision #1000 (\p |
    f'4) f' f'\cresc f' |
    fis'1\f |
    % 40
    b4 r4 r2 |
    r4 e'4(\p fis'8) r8 dis'4( |
    b'4) r4 r2 |
    r4 e'4( fis'8) r8 dis'4( |
    b'2)( gis') |
    % Keeps the slur off the sharp of bar 45
    b2-\tweak details.accidental-collision #1000 ( gis) |
    e1~ |
    e1~ |
    e1~ |
    e1~ |
    % 50
    \after 2 \cresc e1~ |
    e4 e'2 d'8( fis') |
    b'4(\f a') r2 |
    r4 a4(\p fis'2) |
    f'1 |
    e'2 a4( e') |
    fis'2( e'4 d') |
    cis'4 r4 r2 |
    R1*3 |
    \barNumberCheck 61
    r2 r4 cis''4( |
    a'8) r8 a'4( cis'8) r8 cis'4( |
    e'2.) cis'8.( a16) |
    e4 e e( gis) |
    a4 d''16( c''8.) c''2~ |
    % Keeps the slur off the natural of bar 66
    c''4 b'16-\tweak details.accidental-collision #1000 ( c''8.) c''2~ |
    c''4 d''16( c''8.) c''2~ |
    % Keeps the slur off the natural of bar 68
    c''4 b'16-\tweak details.accidental-collision #1000 ( c''8.) c''2~ |
    c''4 d''16( c''8.) c''4 c''4( |
    % 70
    a'8) r8 a'4( c'8) r8 c'4( |
    e'2.) cis'8.( a16) |
    e4 e e( gis) |
    a4 r4 r4 b4( |
    % Keeps the slur off the natural of bar 75
    fis'4 e') r4 d'4-\tweak details.accidental-collision #1000 ( |
    f'4 e'2) c'4( |
    b4 bes a gis8 a) |
    b4( a) fis'4( e') |
    e'4 \grace d'16 cis'8( b16 cis') a4( d'8) r8 |
    r4 \grace fis'16 e'8( d'16 e') cis'4( fis'8) r8 |
    % 80
    % Keeps the slur off the flat of bar 81
    r4 \grace a'16 gis'8( fis'16 gis') e'4 c''4-\tweak details.accidental-collision #1000 ( |
    b'4 bes' a' gis')~ |
    gis'4 a'( fis' e') |
    <cis' e'>8 q q q q q q q |
    <cis' e'>8\cresc q q q q q q q |
    <b fis'>8\f q q q q q a' a' |
    a'8\p a' gis' gis' gis'-. gis'( a' b') |
    a'8 <cis' e'> q q q q q q |
    <cis' e'>8\cresc q q q q q q q |
    <b fis'>8\f q q q q q a' a' |
    % 90
    a'8\p a' gis' gis' gis'-. gis'( a' b') |
    a'4.(\f gis'8 fis' e' d' cis') |
    b8\p b cis' cis' d'( fis' e' d') |
    cis'8(\f a'4 gis'8 fis' e' d' cis') |
    b8\p b cis' cis' d'( fis' e' d') |
    cis'8( a) a-. a-. b b b b |
    a8 a a a b b b b |
    % Keeps the pp off the bar line
    a8-\tweak extra-spacing-width #'(-0.5 . 0) \pp r8 gis'8 r8 a'8 r8 gis'8 r8 |
    a'4 r4 r4
  }
  r4 |
  e'8 r8 gis'8 r8 a'8 r8 gis'8 r8 |
  % 100
  a'4 r4 r2 |
  \repeat volta 2 {
    g'8-.\f bes'-. a'-. bes'-. g'-. bes'-. a'-. bes'-. |
    g'8-. bes'-. a'-. bes'-. g'-. bes'-. a'-. g'-. |
    a'8-. c''-. bes'-. c''-. a'-. c''-. bes'-. c''-. |
    a'8-. c''-. bes'-. c''-. a'-. c''-. bes'-. a'-. |
    bes'4 r4 r2 |
    % Keeps the slur off the natural of bar 107
    r2 r4 a'4-\tweak details.accidental-collision #1000 ( |
    f'8) r8 f'4( a8) r8 a4( |
    % Keeps the slur off the natural of bar 108
    c'2.) a8.-\tweak details.accidental-collision #1000 ( f16) |
    cis4 cis cis cis |
    % 110
    cis2( a) |
    d4 r4 r2 |
    R1 |
    r8 g'8-. f'-. g'-. e'-. g'-. f'-. g'-. |
    e'8-. g'-. f'-. g'-. e'-. g'-. f'-. e'-. |
    f'8-.\p a-. g-. a-. f-. a-. g-. a-. |
    f8-. a-. g-. a-. f-. a-. g-. f-. |
    c'8 c' bes c' a c' bes c' |
    a8 c' bes c' a c' bes a |
    bes8 d' c' d' bes d' c' d' |
    % 120
    bes8 d' c' d' bes d' c' bes |
    a8 c' bes c' a c' bes c' |
    a8 ees' d' ees' c' a' g' fis' |
    g'8 d' c' d' bes d' c' d' |
    bes8 bes a bes g bes a g |
    f8 aes g aes f f' ees' f' |
    d'8 f' ees' f' d'\cresc f' ees' d' |
    ees'8 g' f' g' ees' g' f' ees' |
    d'8\f aes' g' aes' f' aes' g' f' |
    g'8 bes' aes' bes' g' bes' aes' g' |
    % 130
    aes'2(\dim-"calando" f' |
    d'2 aes) |
    f1~\p |
    f4( d cis d) |
    e4 r4 r2 |
    R1 |
    r2 r4 a4( |
    cis'8) r8 cis'4( e'8) r8 e'4( |
    a'8 gis'\cresc a' gis' a' gis' a' gis' |
    % Keeps the span bar off calando
    a'8 gis' a'\f gis' a' gis'-\markup \with-dimensions-from "calando" \whiteout \pad-markup #0.3 "calando" a' gis' |
    % 140
    a'8) r8 g''4( e''8) r8 e''4( |
    cis''8) r8 cis''4(\p d''8) r8 fis'4( |
    \violaIA
    R1*4 |
    \barNumberCheck 158
    r4 g'8.( e'16) c'4 c'8.( a16) |
    fis4 b8.( g16) e4 e'8.( c'16) |
    % 160
    b4 e'8.( cis'16) d'4 d |
    g4 r4 r2 |
    r4 e'4 d' d |
    g4-. g8( a b c' a b) |
    g4 r4 r4 d'4 |
    b4 a8.( b16) g4 b'4\f |
    b'2 b' |
    b'2 r4 e'4(\p |
    a'2) r4 b'4~ |
    % Keeps the slur off the sharp of bar 169
    b'4-\tweak details.accidental-collision #1000 ( dis'' e'') r4 |
    % 170
    a1~\f |
    a4 a a' a' |
    a'1~\p |
    a'2. fis'4\f |
    g'4.( a'8 b' a' b' g') |
    fis'4( d') r4 fis'4 |
    g'8( a' b' a' b' a' b' g') |
    fis'4( d') a2~\p |
    a8 a( a') a' a'2~\f |
    a'8 a'( a) a a2(\p |
    % 180
    bes4) bes bes\cresc bes |
    b1\f |
    e4 r4 r2 |
    r4 a4(\p b8) r8 gis4( |
    e'4) r4 r2 |
    r4 a'4( b'8) r8 gis'4( |
    e''2)( cis'') |
    e'2( cis') |
    a1 |
    cis2( e) |
    % 190
    d8( fis a2.)~ |
    a1~ |
    \after 2 \cresc a1 |
    a4 a'2 g'8( b') |
    e''4(\f d'') r2 |
    % Keeps the slur off the flat of bar 196
    r4 d'4(\p b'2)-\tweak details.accidental-collision #1000 ( |
    bes'1) |
    a'2( d'4)( a') |
    b'2( a'4 g') |
    fis'4 r4 r2 |
    % 200
    fis'1-"dolce" |
    d'2( b) |
    fis2.( \grace a8 g8 fis8) |
    fis2. fis'4( |
    d'8) r8 d'4( fis8) r8 fis4( |
    a2.) fis8.( d16) |
    cis4 cis cis( e) |
    d4 r4 r2 |
    % Keeps the slur off the flat of bar 208
    r2 r4 f'16-\tweak details.accidental-collision #1000 ( ees'8.) |
    d'2. cis''16( d''8.) |
    % 210
    ees''2. f''16( ees''8.) |
    d''2. f''4( |
    d''8) r8 d''4( f'8) r8 f'4( |
    a'2.) fis'8.( d'16) |
    a4-. a-. a( cis') |
    d'4 r4 r4 e'4( |
    % Keeps the slur off the flat of bar 217
    b'4 a') r4 g'4-\tweak details.accidental-collision #1000 ( |
    bes'4 a'2) f'4( |
    e'4 ees' d' cis'8 d') |
    e'4( d') b'4( a') |
    % 220
    a'4 \grace g'16 fis'8( e'16 fis') d'4( g'8) r8 |
    r4 \grace b'16 a'8( g'16 a') fis'4( b'8) r8 |
    r4 \grace d'16 cis'8( b16 cis') a4 f'4( |
    e'4 dis' d' cis') |
    e'4( fis'8 a') b'4( a'8 g') |
    fis'8 <fis' a'> q q q q q q |
    <fis' a'>8\cresc q q q q q q q |
    <e' b'>8\f q q q q q d'' d'' |
    d''8\p d'' cis'' cis'' cis''-. cis''( d'' e'') |
    d''8 <fis' a'> q q q\cresc q q q |
    % 230
    <fis' a'>8 q q q q q q q |
    <e' b'>8\f q q q q q d'' d'' |
    d''8\p d'' cis'' cis'' cis''-. cis''( d'' e'') |
    d''4.(\f cis''8 b' a' g' fis') |
    e'8\p e' fis' fis' g'( b' a' g') |
    fis'8(\f d'4 cis'8 b a g fis) |
    e8\p e fis fis g a b cis' |
    d'8 d' d' d' cis' cis' cis' cis' |
    d'8 d' d' d' cis' cis' cis' cis' |
    % Keeps the pp off the bar line
    d'8-\tweak extra-spacing-width #'(-0.5 . 0) \pp r8 cis''8 r8 d''8 r8 cis''8 r8 |
    % 240
    d''4 r4 r2 |
  }
  \alternative {
    {
      a'8 r8 cis''8 r8 d''8 r8 cis''8 r8 |
      d''4 r4 r2 |
    }
    {
      fis'8 r8 ais'8 r8 b'8 r8 ais'8 r8 |
      b'4 r4 r2 |
    }
  }
  b'8-. d''-. c''-. d''-. b'-. d''-. c''-. d''-. |
  b'4 r4 r2 |
  R1*2 |
  \barNumberCheck 249
  a'8-. cis''-. b'-. cis''-. a'-. cis''-. b'-. cis''-. |
  % 250
  a'8-. e''-. d''-. e''-. cis''-. e''-. d''-. cis''-. |
  d''8 d' cis' d' b d' cis' d' |
  b8 d' cis' d' b d' cis' b |
  d'8 fis' e' fis' d' fis' e' d' |
  e'8 e' d' e' cis' b a g |
  fis4 r4 r2 |
  R1 |
  d8( cis d cis d cis d cis) |
  d8( cis d cis d cis d cis) |
  d8( e fis e fis e fis e) |
  % 260
  fis8( e fis e fis e fis e) |
  fis1~\cresc |
  fis1~\f |
  fis4 r4 r4 g4(\p |
  fis4) r4 r4 cis'4( |
  d'4) r4 r2 |
  r4 a'8 r8 d''8 r8 a'8 r8 |
  % Keeps the pp off the bar line
  d''8-\tweak extra-spacing-width #'(-0.5 . 0) \pp r8 cis''8 r8 d''8 r8 cis''8 r8 |
  d''4 r4 r2 |
}
