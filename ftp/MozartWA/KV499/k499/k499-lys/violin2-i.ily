\version "2.26.0"

% Bars 1 to 15, also bars 142 to 156
violinTwoIA = {
  d''8) r8 d''4( fis'8) r8 fis'4( |
  a'2.) fis'8.( d'16) |
  a4 a a a |
  a1~ |
  a1~ |
  a2. g'8.( e'16) |
  cis'4 cis' cis' cis' |
  cis'2. cis''8.( g'16) |
  e'4 e' e' e' |
  % 10
  d'2 r4 a4~ |
  a4 d'2( cis'4) |
  cis'2( d'4) r4 |
  r4 d''8.( b'16) g'4 g'8.( e'16) |
  cis'4 fis'8.( d'16) b4 b'8.( g'16) |
  % Keeps the slur off the sharp of bar 15
  fis'4 b'8.-\tweak details.accidental-collision #1000 ( gis'16) a'4 a |
}

violinTwoI = {
  \clef treble
  \repeat volta 2 {
    fis''4(\p |
    % 1
    \violinTwoIA
    d'4 fis'8. a'16 d''4 r4 |
    R1*3 |
    \barNumberCheck 20
    r4 b'4 a' a |
    d'4 r4 r2 |
    r4 a'4 fis' r4 |
    r4 a'4(\f b' e'') |
    d''2 cis'' |
    b'2 r4 fis'4(\p |
    g'2) r4 cis''4 |
    cis''2( b'4) r4 |
    gis'1~\f |
    % Keeps the slur off the sharp of bar 29
    gis'8 b'-\tweak details.accidental-collision #1000 ( a' gis') gis'2~ |
    % 30
    gis'8\p a'( b' bis' cis''4 b') |
    gis'4( a') r4 e'4\f |
    fis'4.( gis'8 a' gis' a' fis') |
    e'4( cis') r4 e'4 |
    fis'8( gis' a' gis' a' gis' a' fis') |
    e'4( cis') r8 cis''8(\p b' a') |
    gis'8-. gis'-. gis'4 r8 cis''8(\f b' a') |
    gis'8-. gis'-. gis'4 r8 c''8(\p b' a') |
    gis'4 gis' gis'\cresc gis' |
    a'1\f |
    % 40
    gis'8(\fp e' gis' e') b( e' gis' e') |
    b8( e' gis' e' dis' fis' a' fis') |
    e'8( gis' b' gis') dis'( fis' a' fis') |
    b8( e' gis' e' dis' fis' a' fis') |
    e'8( gis' b' gis' e' gis' b' gis') |
    d'8( e' gis' e' d' e' gis' e') |
    b8( d' e' d') gis( b d' b) |
    gis8( b d' b gis b d' b) |
    a8( cis' e' cis' b e' gis' e') |
    cis'8( e' a' e' d' e' gis' e') |
    % 50
    % Keeps the sharp off the stem before it
    cis'8( e' a' e' d'\cresc e' \tweak Accidental.extra-spacing-width #'(-0.8 . 0) gis' e') |
    e'8( a' cis'' a' fis' a' d'' a') |
    d''4(\f cis'') r2 |
    R1 |
    r4 d'4(\p bes' a') |
    gis'2( a'~) |
    a'2( gis') |
    a'8( fis' cis' b) a( cis' fis' cis') |
    b8( cis' gis' cis') b( cis' eis' cis') |
    fis'8( cis' a cis' a cis' fis' cis') |
    % 60
    gis8( b cis' b) gis( b gis b) |
    a8( cis' fis' cis' a cis' fis' cis') |
    fis'8( cis' a cis' a cis' fis' cis') |
    a8( cis' e' cis' a cis' e' cis') |
    gis8( b d' b d' b e' d') |
    c'8( f' a' f') a( c' f' c') |
    bes8( c' g' c') g( c' e' c') |
    a8( c' f' c' a c' f' c') |
    g8( c' g' c' g e' g' e') |
    f'8( a' f' c' a c' f' c') |
    % 70
    dis'8( c' dis' c') a( c' dis' c') |
    a8( cis' e' cis' a cis' e' cis') |
    gis8( b d' b d' b e' d') |
    cis'4 r4 r4 fis'4( |
    % Keeps the continued slur off the key signature
    a'4 gis') r4 a'4-\shape #'(() ((0.8 . 0) (0.4 . 0) (0 . 0) (0 . 0))) ( |
    % Keeps the slur off the sharp of bar 75
    b'2 a'4) \grace b'16 a'8-\tweak details.accidental-collision #1000 ( gis'16 a') |
    gis'4 \grace a'16 g'8( fis'16 g') fis'4 \grace g'16 f'8( e'16 f') |
    e'2 e'8( d') d'( b) |
    cis'4 r4 r4 \grace cis''16 b'8( a'16 b') |
    gis'4( cis''8) r8 r4 \grace e''16 d''8( cis''16 d'') |
    % 80
    b'4( e''2) dis''4( |
    d''4 cis'' c'' b')~ |
    % Keeps the slur off the sharp of bar 82
    b'4( cis''4~) cis''8-\tweak details.accidental-collision #1000 ( b' a' gis') |
    a'8 a' a' a' a' a' a' a' |
    a'8\cresc a' a' a' a' a' a' a' |
    a'8\f a' a' a' a' a'( d'' cis'') |
    b'8\p b' b' b' b'-. b'( cis'' d'') |
    cis''8 a' a' a' a' a' a' a' |
    a'8\cresc a' a' a' a' a' a' a' |
    a'8\f a' a' a' a' a'( d'' cis'') |
    % 90
    b'8\p b' b' b' b'-. b'( cis'' d'') |
    cis''8(\f fis''4 e''8 d'' cis'' b' a') |
    gis'8\p gis' a' a' b'( d'' cis'' b') |
    a'8(\f fis''4 e''8 d'' cis'' b' a') |
    gis'8\p gis' a' a' b'( d'' cis'' b') |
    a'8( cis') cis'-. cis'-. d' d' d' d' |
    cis'8 cis' cis' cis' d' d' d' d' |
    % Keeps the pp off the bar line
    cis'8-.-\tweak extra-spacing-width #'(-0.5 . 0) \pp e''-. d''-. e''-. cis''-. e''-. d''-. e''-. |
    cis''4 r4 r4
  }
  r4 |
  c''8-. e''-. d''-. e''-. c''-. e''-. d''-. e''-. |
  % 100
  c''4 r4 r2 |
  \repeat volta 2 {
    e''8-.\f g''-. f''-. g''-. e''-. g''-. f''-. g''-. |
    e''8-. g''-. f''-. g''-. e''-. g''-. f''-. e''-. |
    f''8-. a''-. g''-. a''-. f''-. a''-. g''-. a''-. |
    f''8-. a''-. g''-. a''-. f''-. a''-. g''-. f''-. |
    g''8-. bes''-. a''-. bes''-. g''-. bes''-. a''-. bes''-. |
    g''8-. bes''-. a''-. bes''-. g''-. bes''-. a''-. g''-. |
    a''8-. a''-. g''-. a''-. f''-. a''-. g''-. a''-. |
    f''8-. a''-. g''-. a''-. f''-. a''-. g''-. f''-. |
    g''4 r4 r2 |
    % 110
    r2 r4 f''4( |
    d''8) r8 d''4( f'8) r8 f'4( |
    a'2.) f'8.( d'16) |
    a4 a a a |
    a1~ |
    a8\p f'-. e'-. f'-. d'-. f'-. e'-. f'-. |
    d'8-. f'-. e'-. f'-. d'-. f'-. e'-. d'-. |
    ees'8 ees' d' ees' c' ees' d' ees' |
    c'8 ees' d' ees' c' ees' d' c' |
    d'8 f' ees' f' d' f' ees' f' |
    % 120
    d'8 f' ees' f' d' f' ees' d' |
    c'8 ees' d' ees' c' ees' d' ees' |
    c'8 c'' bes' c'' a' c'' bes' a' |
    bes'8 bes' a' bes' g' bes' a' bes' |
    g'8 d' c' d' bes d' c' bes |
    aes8 f' ees' f' d' aes' g' aes' |
    f'8 aes' g' aes' f'\cresc aes' g' f' |
    g'8 bes' aes' bes' g' bes' aes' g' |
    f'8\f f'' ees'' f'' d'' f'' ees'' d'' |
    ees''8 g'' f'' g'' ees'' g'' f'' ees'' |
    % 130
    d''2(\dim-"calando" gis' |
    f'2 d') |
    gis1~\p |
    gis1 |
    a8-. cis'-. b-. cis'-. a-. cis'-. b-. cis'-. |
    a8 e' d' e' cis' e' d' e' |
    cis'8 g' fis' g' e' g' fis' g' |
    e'8 e'' d'' e'' cis'' g'' fis'' g'' |
    e''8 r8\cresc e''4( g''8) r8 g''4( |
    % Keeps the span bar off calando
    cis'''8) r8 cis'''4(\f e'''8) r8-\markup \with-dimensions-from "calando" \whiteout \pad-markup #0.3 "calando" e'''4( |
    % 140
    cis'''8) r8 cis'''4( g''8) r8 g''4( |
    e''8) r8 e''4(\p fis''8) r8 fis''4( |
    \violinTwoIA
    % Keeps the continued slur off the key signature
    d'4 fis'8. a'16 d''4 g''4-\shape #'(() ((0.8 . 0) (0.4 . 0) (0 . 0) (0 . 0))) ( |
    b'8) r8 b'4( e''8) r8 e''4( |
    a'4 d''2) c''8.( a'16) |
    % 160
    g'4 g' g' a'8.( b'16) |
    g'4 e'' d'' d' |
    g'4 g'8( a' b' c'' a' b') |
    g'4 r4 r2 |
    r4 d''4 b' a'8.( b'16) |
    g'4 r4 r4 fis''4\f |
    e''2 fis'' |
    e''2 r4 b'4(\p |
    c''2) r4 fis''4 |
    fis''2( e''4) r4 |
    % 170
    <e' cis''>1~\f |
    <e' cis''>8 e''( d'' cis'') cis''2~ |
    % Keeps the slur off the natural of bar 172
    cis''8\p d''-\tweak details.accidental-collision #1000 ( e'' eis'' fis''4 e'') |
    cis''4( d'') r4 a'4\f |
    b'4.( cis''8 d'' cis'' d'' b') |
    a'4( fis') r4 a'4 |
    b'8( cis'' d'' cis'' d'' cis'' d'' b') |
    a'4( fis') r8 fis'8(\p e' d') |
    cis'8-. cis'-. cis'4 r8 fis''8(\f e'' d'') |
    cis''8-. cis''-. cis''4 r8 f'8(\p e' d') |
    % 180
    cis'4 cis' cis'\cresc cis' |
    d'1\f |
    cis'8(\fp e' cis' e' a' e' cis' e') |
    a8( cis' e' cis' gis b d' b) |
    a8( cis' e' a') gis'( b' d'' b') |
    e'8( a' cis'' a') gis'( b' d'' b') |
    a'8( cis'' e'' cis'' a' cis'' e'' cis'') |
    g'8( a' cis'' a' g' a' cis'' a') |
    e'8( g' a' g') cis'( e' g' e') |
    g8( cis' e' cis' a cis' e' cis') |
    % 190
    a8( d' fis' d' cis' e' g' e') |
    d'8( fis' a' fis' g' a' cis'' a') |
    fis'8( a' d'' a' g'\cresc a' cis'' a') |
    a'8( d'' fis'' d'' b' d'' g'' d'') |
    g''4(\f fis'') r2 |
    r2 r4 g'4(\p |
    ees''2. d''4) |
    cis''2( d''~) |
    d''2( cis'') |
    d''8( b' fis' e') d'( fis' d' b) |
    % 200
    % Keeps the slur off the sharp of bar 200
    cis'8-\tweak details.accidental-collision #1000 ( e' cis' b ais cis' e' cis') |
    b8( d' fis' d' fis' d' b d') |
    cis'8( e' fis' e' fis' e' cis' e') |
    d'8( fis' b' fis' d' fis' b' fis') |
    b'8( fis' d' fis' d' fis' d' b) |
    d'8( fis' d' a d' fis' a' fis') |
    g'8( e' a e' g' e' a' g') |
    f'8( bes' d'' bes') d'( f' bes' f') |
    ees'8( f' c'' f') c'( f' a' f') |
    f'8( bes' f' ees' d' f' bes' f') |
    % 210
    c'8( f' c'' f' c' a' c'' a') |
    bes'8( d'' bes' f' d' f' bes' f') |
    % Keeps the slur off the natural of bar 212
    gis'8-\tweak details.accidental-collision #1000 ( f' gis' f' d' f' gis' f') |
    d'8( fis' d' a d' fis' a' fis') |
    cis'8( e' g' e' g' e' a' g') |
    fis'4 r4 r4 b'4( |
    d''4 cis'') r4 d''4( |
    e''2 d''4) \grace e''16 d''8( cis''16 d'') |
    cis''4 \grace d''16 c''8( b'16 c'') b'4 \grace c''16 bes'8( a'16 bes') |
    a'2 a'8( g') g'( e') |
    % 220
    fis'4 r4 r4 \grace fis'16 e'8( d'16 e') |
    cis'4( fis'8) r8 r4 \grace a'16 g'8( fis'16 g') |
    e'4( a'2) gis'4( |
    g'4 fis' f' e') |
    cis''4( d'' fis''8 e'' d'' cis'') |
    d''8 d'' d'' d'' d'' d'' d'' d'' |
    d''8\cresc d'' d'' d'' d'' d'' d'' d'' |
    d''8\f d'' d'' d'' d'' d''( g'' fis'') |
    e''8\p e'' e'' e'' e''-. e''( fis'' g'') |
    fis''8 d'' d'' d'' d''\cresc d'' d'' d'' |
    % 230
    d''8 d'' d'' d'' d'' d'' d'' d'' |
    d''8\f d'' d'' d'' d'' d''( g'' fis'') |
    e''8\p e'' e'' e'' e''-. e''( fis'' g'') |
    fis''8(\f b''4 a''8 g'' fis'' e'' d'') |
    cis''8\p cis'' d'' d'' e''( g'' fis'' e'') |
    d''8(\f b'4 a'8 g' fis' e' d') |
    cis'8\p cis' d' d' e' fis' g' g' |
    fis'8 fis' fis' fis' e' e' e'( g') |
    fis'8 fis' fis' fis' e' e' e'( g') |
    % Keeps the pp off the bar line
    fis'8-.-\tweak extra-spacing-width #'(-0.5 . 0) \pp a'-. g'-. a'-. fis'-. a'-. g'-. a'-. |
    % 240
    fis'4 r4 r2 |
  }
  \alternative {
    {
      d''8-. f''-. e''-. f''-. d''-. f''-. e''-. f''-. |
      d''4 r4 r2 |
    }
    {
      d''8 fis'' e'' fis'' d'' fis'' e'' fis'' |
      d''4 r4 r2 |
    }
  }
  d''8 r8 fis''8 r8 g''8 r8 fis''8 r8 |
  g''4 r4 r2 |
  bes'8 d'' c'' d'' bes' d'' c'' d'' |
  bes'8 d'' c'' d'' bes' d'' c'' d'' |
  cis''8 e'' d'' e'' cis'' e'' d'' e'' |
  % 250
  cis''8 g'' fis'' g'' e'' g'' fis'' e'' |
  f''2. d''4~ |
  d''4 b'2 f'4 |
  fis'8 a' g' a' fis' a' g' fis' |
  g'8 g' fis' g' e' g' fis' e' |
  d'8( cis' d' cis' d' cis' d' cis') |
  d'8( cis' d' cis' d' cis' d' cis') |
  d'8( e' fis' e' fis' e' fis' e') |
  fis'8( e' fis' e' fis' e' fis' e') |
  fis'8 a'4 a' a' a'8~ |
  % 260
  a'8 a'4 a' a' a'8 |
  a'1~\cresc |
  a'1~\f |
  a'4 r4 r4 cis'4(\p |
  d'4) r4 r4 e'4( |
  fis'8) a'-. g'-. a'-. fis'-. a'-. g'-. a'-. |
  fis'8-. fis''-. e''-. fis''-. d''-. fis''-. e''-. fis''-. |
  % Keeps the pp off the bar line
  d''8-.-\tweak extra-spacing-width #'(-0.5 . 0) \pp a''-. g''-. a''-. fis''-. a''-. g''-. a''-. |
  fis''4 r4 r2 |
}
