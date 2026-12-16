\version "2.26.0"

% Bars 1 to 5, also bars 335 to 339
violinTwoIVA = {
  R2 |
  g'4\p r4 |
  b'4 r4 |
  R2*2 |
}

% Bars 6 to 9, also bars 340 to 343
violinTwoIVB = {
  a'4 r4 |
  c''4 r4 |
  R2*2 |
}

% Bars 10 to 21, also bars 208 to 219
violinTwoIVC = {
  b'2( |
  a'2 |
  g'2 |
  fis'2) |
  b'2( |
  a'2 |
  g'2) |
  fis'4 r4 |
  r4 \tuplet 3/2 { cis'8( e' g') } |
  fis'4 r4 |
  % 20
  r4 \tuplet 3/2 { cis'8( e' g') } |
  fis'4 r4 |
}

% Bars 48 to 51, also bars 316 to 319
violinTwoIVD = {
  d'4.( e'8 |
  fis'8) g'-. a'-. b'-. |
  % 50
  cis''8( b' a' g') |
  fis'8( e') r4 |
}

violinTwoIV = {
  \clef treble
  \repeat volta 2 {
    % 1
    \violinTwoIVA
    \barNumberCheck 6
    \violinTwoIVB
    \barNumberCheck 10
    \violinTwoIVC
    \tuplet 3/2 { fis'8(\f e' g' } \tuplet 3/2 { fis' e' d') } |
    \tuplet 3/2 { g'8( fis' a' } g'8) r8 |
    % Keeps the slur off the sharp of bar 24
    \tuplet 3/2 { e'8-\tweak details.accidental-collision #1000 ( dis' fis' } e'8) r8 |
    \tuplet 3/2 { cis'8( b d' } cis'8) r8 |
    \tuplet 3/2 { g'8( fis' a' } \tuplet 3/2 { g' fis' e') } |
    \tuplet 3/2 { a'8( g' b' } a'8) r8 |
    \tuplet 3/2 { fis'8( e' g' } fis'8) r8 |
    \tuplet 3/2 { d'8( cis' e' } d'8) r8 |
    % 30
    \tuplet 3/2 { a'8( gis' b' } \tuplet 3/2 { a' g' fis') } |
    \tuplet 3/2 { b'8( a' c'' } b'8) r8 |
    \tuplet 3/2 { g'8( fis' a' } g'8) r8 |
    % Keeps the slur off the sharp of bar 33
    \tuplet 3/2 { e'8-\tweak details.accidental-collision #1000 ( dis' fis' } e'8) r8 |
    \tuplet 3/2 { b'8( ais' cis'' } \tuplet 3/2 { b' e'' d'') } |
    cis''2 |
    \tuplet 3/2 { b'8( ais' cis'' } \tuplet 3/2 { b' e'' d'') } |
    cis''2 |
    \tuplet 3/2 { b'8( ais' cis'' } \tuplet 3/2 { b' e'' d'') } |
    cis''4 r4 |
    % 40
    e''8\p r8 e''8 r8 |
    e''4 r4 |
    % Keeps the pp off the bar line
    cis'4-\tweak extra-spacing-width #'(-0.5 . 0) \pp cis'4 |
    cis'2\fermata |
    d'4.(\p e'8 |
    fis'8) g'-. a'-. b'-. |
    cis''8( b' a' g') |
    fis'8( e') r4 |
    \violinTwoIVD
    fis'2( |
    e'4 d'4) |
    cis'4. cis'8 |
    cis'8( d') d'4 |
    d'2 ~ |
    d'2 |
    cis'4. cis'8 |
    d'4 r4 |
    % 60
    d''2 ~ |
    d''2 |
    cis''4. cis''8 |
    cis''8( d'') d''4 |
    d''2 ~ |
    d''2 ~ |
    d''2 ~ |
    d''8 g'16( b' d''8) d''8-. |
    d''2\cresc ~ |
    d''8 g'16( b' d''8) d''8-. |
    % 70
    d''2\f ~ |
    d''8 d'' d'' d'' |
    d''8 d'' d'' d'' |
    d''8 d'' d'' d'' |
    b'8 b' gis' gis' |
    a'4 r4 |
    cis'2(\p |
    d'4) r4 |
    gis'4 r4 |
    \tuplet 3/2 { fis''8( e'' g'' } fis''8) r8 |
    % 80
    b2( |
    e'4) r4 |
    g'4 r4 |
    \tuplet 3/2 { g''8( fis'' a'' } g''8) r8 |
    e'4 ~ \tuplet 3/2 { e'8( f' g') } |
    a'2( |
    fis'2 |
    g'2) |
    bes'4 ~ \tuplet 3/2 { bes'8( a' g') } |
    f'2( |
    % 90
    fis'2 |
    g'2) |
    e'4\f ~ \tuplet 3/2 { e'8( f' g') } |
    \tuplet 3/2 { a'8( g' bes' } \tuplet 3/2 { a' f' e') } |
    d'4( a'4) |
    \tuplet 3/2 { c''8( b' c'') } \tuplet 3/2 { c''( b' c'') } |
    \tuplet 3/2 { c''8( b' c'') } \tuplet 3/2 { c''( b' a') } |
    gis'4 r4 |
    R2 |
    \tuplet 3/2 { d''8\p d'' d'' } \tuplet 3/2 { d'' d'' d'' } |
    % 100
    \tuplet 3/2 { d''8 d'' d'' } \tuplet 3/2 { d'' d'' d'' } |
    \tuplet 3/2 { b'8\f b' b' } \tuplet 3/2 { cis''\p cis'' cis'' } |
    \tuplet 3/2 { cis''8 cis'' cis'' } \tuplet 3/2 { cis'' cis'' cis'' } |
    \tuplet 3/2 { d''8 d'' d'' } \tuplet 3/2 { d'' d'' d'' } |
    \tuplet 3/2 { d''8 d'' d'' } \tuplet 3/2 { d'' d'' d'' } |
    \tuplet 3/2 { b'8\f b' b' } \tuplet 3/2 { cis''\p cis'' cis'' } |
    \tuplet 3/2 { cis''8 cis'' cis'' } \tuplet 3/2 { cis'' cis'' cis'' } |
    \tuplet 3/2 { cis''8( bis' cis'') } \tuplet 3/2 { cis''( bis' cis'') } |
    bis'2 |
    b'4( a'4) |
    % 110
    <a' e''>2\sf |
    cis''8(\p d'' fis' d') |
    cis'4( e'8 d') |
    cis'4 r4 |
    R2 |
    \tuplet 3/2 { d'8\p d' d' } \tuplet 3/2 { d' d' d' } |
    \tuplet 3/2 { d'8 d' d' } \tuplet 3/2 { d' d' d' } |
    \tuplet 3/2 { b8\f b b } \tuplet 3/2 { cis'\p cis' cis' } |
    \tuplet 3/2 { cis'8 cis' cis' } \tuplet 3/2 { cis' cis' cis' } |
    \tuplet 3/2 { d'8 d' d' } \tuplet 3/2 { d' d' d' } |
    % 120
    \tuplet 3/2 { d'8 d' d' } \tuplet 3/2 { d' d' d' } |
    \tuplet 3/2 { b8\f b b } \tuplet 3/2 { cis'\p cis' cis' } |
    \tuplet 3/2 { cis'8 cis' cis' } \tuplet 3/2 { cis' cis' cis' } |
    % Keeps the slur off the sharp of bar 123
    \tuplet 3/2 { cis'8-\tweak details.accidental-collision #1000 ( bis cis') } \tuplet 3/2 { cis'( bis cis') } |
    cis'2 |
    \tuplet 3/2 { c'8(\cresc b c') } \tuplet 3/2 { c'( b c') } |
    c'2 |
    cis'4\f r4 |
    e''4 r4 |
    cis''4 r4 |
    % 130
    e'4( d'4) |
    \appoggiatura cis'16 a'4.(\p b'8 |
    cis''8) d''-. e''-. fis''-. |
    gis''8( fis'' e'' d'') |
    cis''8( b') r4 |
    e'8( cis') fis'-. d'-. |
    d'8( cis') cis'( b) |
    \appoggiatura cis'16 a'4.( b'8 |
    cis''8) d''-. e''-. fis''-. |
    gis''8( fis'' e'' d'') |
    % 140
    cis''8( b') r4 |
    gis''8( fis'' e'' d'') |
    cis''8( bis' b') r8 |
    e'8( cis') fis'-. d'-. |
    d'8( cis') cis'( b) |
    \tuplet 3/2 { a'8(\f gis' b' } \tuplet 3/2 { a' gis' fis') } |
    e'2 |
    \tuplet 3/2 { a'8( gis' b' } \tuplet 3/2 { a' gis' fis') } |
    e'2 ~ |
    e'8 r8 r4 |
    % 150
    a'8\p r8 a'8 r8 |
    gis'4 r4 |
    gis'8 r8 gis'8 r8 |
    g'4 r4 |
    <e' cis''>8 r8 <e' cis''>8 r8 |
  }
  \alternative {
    {
      <d' d''>4 r4 |
    }
    {
      <d' d''>4 r4 |
    }
  }
  \repeat volta 2 {
    d''8\p\cresc r8 d''8 r8 |
    cis''4 r4 |
    <e' cis''>8 r8 <e' cis''>8 r8 |
    % 160
    <d' c''>4\f r4 |
    fis''4 r4 |
    a''4 r4 |
    R2 |
    g'4.(\p a'8 |
    b'8) c''-. d''-. e''-. |
    fis''8( e'' d'' c'') |
    b'8( a') r4 |
    g'4.( a'8 |
    b'8) c''-. d''-. e''-. |
    % 170
    fis''8( e'' d'' c'') |
    b'8( a') r4 |
    d'4( b' |
    a'4 g') |
    fis'4( a') ~ |
    a'8( gis') gis'4 |
    a'2 ~ |
    a'2 |
    gis'4( b') ~ |
    % Keeps the slur off the sharp of bar 179
    b'8-\tweak details.accidental-collision #1000 ( ais') ais'4 |
    % 180
    r8 fis''8( b''4) ~ |
    b''8 cis''( g''4) ~ |
    g''8 ais'16( cis'' e''8) e''-. |
    e''8(\trill dis'') dis''4 |
    b8 gis'16( b' d''8) d''-. |
    d''8(\trill cis'') cis''4 |
    a8 fis'16( a' c''8) c''-. |
    c''8(\trill b') b'4 ~ |
    b'4 b'4 ~ |
    b'8( d'' cis'' b') |
    % 190
    ais'8 cis'16( fis' ais'8) ais'-. |
    b'8 dis'16( fis' b'8) b'-. |
    bis'2( |
    cis''4) r4 |
    \tuplet 3/2 { e''8( dis'' fis'' } \tuplet 3/2 { e'' d'' cis'') } |
    b'2 |
    \tuplet 3/2 { d''8( cis'' e'' } \tuplet 3/2 { d'' cis'' b') } |
    a'2 ~ |
    a'4 r4 |
    R2*2 |
    \barNumberCheck 201
    \tuplet 3/2 { b'8(\p a' c'' } \tuplet 3/2 { b' g' fis') } |
    % Keeps the slur off the sharp of bar 202
    \tuplet 3/2 { e'8-\tweak details.accidental-collision #1000 ( dis' fis' } e'8) r8 |
    \tuplet 3/2 { g'8( fis' a' } g'8) r8 |
    R2 |
    \tuplet 3/2 { c''8( b' d'' } \tuplet 3/2 { c'' a' g') } |
    \tuplet 3/2 { fis'8( e' g' } fis'8) r8 |
    % Keeps the slur off the sharp of bar 207
    \tuplet 3/2 { a'8-\tweak details.accidental-collision #1000 ( gis' b' } a'8) r8 |
    \violinTwoIVC
    % 220
    \tuplet 3/2 { f'8(\f e' g' } \tuplet 3/2 { f' e' d') } |
    \tuplet 3/2 { g'8( fis' a' } g'8) r8 |
    \tuplet 3/2 { e'8( d' f' } e'8) r8 |
    \tuplet 3/2 { cis'8( b d' } cis'8-.) r8 |
    \tuplet 3/2 { g'8( fis' a' } \tuplet 3/2 { g' f' e') } |
    \tuplet 3/2 { a'8( g' bes' } a'8) r8 |
    \tuplet 3/2 { f'8( e' g' } f'8) r8 |
    \tuplet 3/2 { d'8( cis' e' } d'8) r8 |
    \tuplet 3/2 { a'8( g' bes' } \tuplet 3/2 { a' g' f') } |
    bes'2 ~ |
    % 230
    \tuplet 3/2 { bes'8( g' bes' } \tuplet 3/2 { a' g' f') } |
    bes'2 ~ |
    \tuplet 3/2 { bes'8( g' bes' } \tuplet 3/2 { a' g' f') } |
    bes'4 r4 |
    g''8\p r8 g''8 r8 |
    g''4 r4 |
    e'4\pp e' |
    e'2\fermata |
    f'4.(\p g'8 |
    a'8) bes'-. c''-. d''-. |
    % 240
    e''8( d'' c'' bes') |
    a'8( g') r4 |
    f'4.( g'8 |
    a'8) bes'-. c''-. d''-. |
    e''8( d'' c'' bes') |
    a'8( g') r4 |
    R2 |
    f'2\f ~ |
    \tuplet 3/2 { f'8( e' g' } \tuplet 3/2 { f' e' d') } |
    c'2( |
    % 250
    d'4) r4 |
    g'2 ~ |
    \tuplet 3/2 { g'8( fis' a' } \tuplet 3/2 { g' f' e') } |
    d'2( |
    e'4) r4 |
    \tuplet 3/2 { e'8( dis' fis' } \tuplet 3/2 { e' d' cis') } |
    b4 r4 |
    \tuplet 3/2 { fis'8( eis' gis' } \tuplet 3/2 { fis' e' dis') } |
    cis'4 b' ~ |
    \tuplet 3/2 { b'8( ais' cis'' } \tuplet 3/2 { b' ais' gis') } |
    % 260
    fis'4 r4 |
    r4 d''4 ~ |
    \tuplet 3/2 { d''8( cis'' e'' } \tuplet 3/2 { d'' cis'' b') } |
    a'4\p ~ \tuplet 3/2 { a'8( b' c'') } |
    % Keeps the slur off the natural of bar 266
    d''2-\tweak details.accidental-collision #1000 ( |
    b'2 |
    c''2) |
    ees''4\f ~ \tuplet 3/2 { ees''8( d'' c'') } |
    % Keeps the slur off the natural of bar 270
    bes'2-\tweak details.accidental-collision #1000 ( |
    b'2 |
    % 270
    c''2) |
    a'4\f ~ \tuplet 3/2 { a'8( bes' c'') } |
    % Keeps the slur off the flat of bar 272
    \tuplet 3/2 { d''8-\tweak details.accidental-collision #1000 ( c'' ees'' } \tuplet 3/2 { d'' bes' a') } |
    g'4( d'') |
    \tuplet 3/2 { f''8( e'' f'') } \tuplet 3/2 { f''( e'' f'') } |
    \tuplet 3/2 { f''8( e'' f'') } \tuplet 3/2 { f''( e'' d'') } |
    cis''4 r4 |
    R2 |
    \tuplet 3/2 { g''8\p g'' g'' } \tuplet 3/2 { g'' g'' g'' } |
    \tuplet 3/2 { g''8 g'' g'' } \tuplet 3/2 { g'' g'' g'' } |
    % 280
    \tuplet 3/2 { e''8\f e'' e'' } \tuplet 3/2 { fis''\p fis'' fis'' } |
    \tuplet 3/2 { fis''8 fis'' fis'' } \tuplet 3/2 { fis'' fis'' fis'' } |
    \tuplet 3/2 { g''8 g'' g'' } \tuplet 3/2 { g'' g'' g'' } |
    \tuplet 3/2 { g''8 g'' g'' } \tuplet 3/2 { g'' g'' g'' } |
    \tuplet 3/2 { e''8\f e'' e'' } \tuplet 3/2 { fis''\p fis'' fis'' } |
    \tuplet 3/2 { fis''8 fis'' fis'' } \tuplet 3/2 { fis'' fis'' fis'' } |
    \tuplet 3/2 { fis''8( eis'' fis'') } \tuplet 3/2 { fis''( eis'' fis'') } |
    eis''2 |
    e''4( d'') |
    <a' a''>2\sf |
    % 290
    fis''8\p( g'' b' g') |
    fis'4( a'8 g') |
    \tuplet 3/2 { fis'8 a a } \tuplet 3/2 { a a a } |
    \tuplet 3/2 { a8 a a } \tuplet 3/2 { a a a } |
    \tuplet 3/2 { a8 a a } \tuplet 3/2 { a a a } |
    \tuplet 3/2 { a8 a a } \tuplet 3/2 { a a a } |
    \tuplet 3/2 { a8(\f a') a-. } \tuplet 3/2 { a\p a a } |
    \tuplet 3/2 { a8 a' a' } \tuplet 3/2 { a' a' a' } |
    \tuplet 3/2 { a'8 a' a' } \tuplet 3/2 { a' a' a' } |
    \tuplet 3/2 { a'8 a' a' } \tuplet 3/2 { a' a' a' } |
    % 300
    \tuplet 3/2 { a'8(\f a'') a'-. } \tuplet 3/2 { a'\p a' a' } |
    \tuplet 3/2 { a'8 a' a' } \tuplet 3/2 { a' a' a' } |
    % Keeps the slur off the sharp of bar 302
    \tuplet 3/2 { b'8-\shape #'((0 . 0) (0 . -1) (0 . -1) (0 . 0)) ( ais' b') } \tuplet 3/2 { b'( ais' b') } |
    b'2\cresc ~ |
    b'2 ~ |
    \tuplet 3/2 { b'8( ais' b') } \tuplet 3/2 { b'( ais' b') } |
    d''4\f r4 |
    d''4 r4 |
    fis''4 r4 |
    a'4( g') |
    % 310
    \appoggiatura fis'16 d''4.(\p e''8 |
    fis''8) g''-. a''-. b''-. |
    cis'''8( b'' a'' g'') |
    fis''8( e'') r4 |
    a'8( fis') b'-. g'-. |
    g'8( fis') fis'( e') |
    \violinTwoIVD
    % 320
    cis''8(\cresc b' a' g') |
    fis'8( e') r4 |
    cis''8( b' a' g') |
    fis'8( e') r4 |
    cis''8( b' a' g'\!) |
    fis'8( e') e'-. e'-. |
    e'2\f ~ |
    e'8.(\p d'16) g'8.( e'16) |
    d'4 r4 |
    cis'4 r4 |
    % 330
    \tuplet 3/2 { d'8(\f cis' e' } \tuplet 3/2 { d' cis' b) } |
    a2 |
    \tuplet 3/2 { d''8( cis'' e'' } \tuplet 3/2 { d'' cis'' b') } |
    a'2 ~ |
    a'4 r4 |
  }
  \violinTwoIVA
  \barNumberCheck 340
  \violinTwoIVB
  \barNumberCheck 344
  dis''2( |
  d''2 |
  cis''2 |
  c''2) |
  b'2\f ~ |
  b'4 \tuplet 3/2 { g'8( b' g') } |
  % 350
  \tuplet 3/2 { fis'8( d' fis' } \tuplet 3/2 { a' fis' d') } |
  \tuplet 3/2 { a'8( fis' d' } \tuplet 3/2 { a' g' e') } |
  % Keeps the slur off the natural of bar 355
  fis'2\p-\tweak details.accidental-collision #1000 ( |
  d''2 |
  e'2 |
  c''2) |
  \tuplet 3/2 { b8(\f e' dis' } \tuplet 3/2 { fis' e' g') } |
  \tuplet 3/2 { fis'8( a' g' } \tuplet 3/2 { b' g' e') } |
  d'2 ~ |
  d'4( cis') |
  % 360
  d'2\p ~ |
  d'2 |
  g'2 ~ |
  g'4( e') |
  \tuplet 3/2 { d'8( cis' d' } \tuplet 3/2 { e' g' e') } |
  d'4( cis') |
  d'4\f d'' ~ |
  d''4( cis''8.) dis''16-. |
  e''8.( \tuplet 3/2 { fis''32 e'' dis'' } e''8.) fis''16-. |
  g''8.( \tuplet 3/2 { a''32 g'' fis'' } g''8.) a''16-. |
  % 370
  a''4-. r4 |
  <d'' f''>4-. r4 |
  % Keeps the slur off the sharp of bar 372
  \tuplet 3/2 { fis'8-\tweak details.accidental-collision #1000 (\p eis' g' } \tuplet 3/2 { fis' e' d' } |
  \tuplet 3/2 { e'8 dis' fis' } \tuplet 3/2 { e' d' cis') } |
  d'4 r4 |
  <fis' d''>4 <fis' d''> |
  <g' cis''>4 r4 |
  <e' cis''>4 <e' cis''> |
  \tuplet 3/2 { d''8 a' fis' } \tuplet 3/2 { d' fis' g' } |
  \tuplet 3/2 { a'8( gis' b' } \tuplet 3/2 { a' g' fis') } |
  % 380
  % Keeps the slur off the sharp of bar 380
  \tuplet 3/2 { e'8-\tweak details.accidental-collision #1000 ( dis' fis' } \tuplet 3/2 { e' g' fis' } |
  \tuplet 3/2 { g'8 fis' a' } \tuplet 3/2 { g' fis' e') } |
  d'4 r4 |
  <a e' cis''>4\f r4 |
  <a fis' d''>4 r4 |
}
