\version "2.26.0"

% Bars 2 to 7, also bars 200 to 205 and 336 to 341
violinOneIVA = {
  \tuplet 3/2 { e''8( dis'' fis'' } e''8) r8 |
  \tuplet 3/2 { g''8( fis'' a'' } g''8) r8 |
  R2 |
  % Keeps the slur off the natural of bar 5
  \tuplet 3/2 { b''8-\tweak details.accidental-collision #1000 ( a'' c''' } \tuplet 3/2 { b'' a'' g'') } |
  \tuplet 3/2 { fis''8( e'' g'' } fis''8) r8 |
  \tuplet 3/2 { a''8( gis'' b'' } a''8) r8 |
}

% Bars 12 to 23, also bars 210 to 221
violinOneIVB = {
  \tuplet 3/2 { e''8( fis'' g'' } \tuplet 3/2 { a' b' cis'') } |
  \tuplet 3/2 { d''8( fis'' a'') } \tuplet 3/2 { a'' a'' a'' } |
  \tuplet 3/2 { g''8( b'' d''') } \tuplet 3/2 { d''' d''' d''' } |
  \tuplet 3/2 { d'''8( a'' fis'') } \tuplet 3/2 { fis'' fis'' fis'' } |
  \tuplet 3/2 { a''8( g'' e'') } \tuplet 3/2 { cis'' cis'' cis'' } |
  \tuplet 3/2 { d''8 cis'' b' } \tuplet 3/2 { a' b' cis'' } |
  \tuplet 3/2 { d''8 e'' fis'' } \tuplet 3/2 { g''( e'' cis'') } |
  \tuplet 3/2 { d''8 cis'' b' } \tuplet 3/2 { a' b' cis'' } |
  % 20
  \tuplet 3/2 { d''8 e'' fis'' } \tuplet 3/2 { g''( e'' cis'') } |
  \tuplet 3/2 { d''8\f fis'' e'' } \tuplet 3/2 { d'' cis'' b' } |
  a'4 d''4 ~ |
  d''4 cis''8. b'16 |
}

% Bars 48 to 51, also bars 316 to 319
violinOneIVC = {
  fis'4.( g'8 |
  a'8) b'-. cis''-. d''-. |
  % 50
  e''8( d'' cis'' b') |
  a'8( g') r4 |
}

% Bars 84 to 87, also bars 88 to 91
violinOneIVD = {
  \tuplet 3/2 { g''8( fis'' a'' } \tuplet 3/2 { g'' f'' e'') } |
  \tuplet 3/2 { d''8( cis'' e'' } d''8) r8 |
  \tuplet 3/2 { dis''8( cis'' e'' } dis''8) r8 |
  \tuplet 3/2 { e''8( dis'' fis'' } e''8) r8 |
}

% Bars 98 to 101, also bars 102 to 105
violinOneIVE = {
  \tuplet 3/2 { e''8 e'' e'' } \tuplet 3/2 { e'' e'' e'' } |
  \tuplet 3/2 { e''8 e'' e'' } \tuplet 3/2 { e'' e'' e'' } |
  % 100
  \tuplet 3/2 { e''8 e'' e'' } \tuplet 3/2 { e'' e'' e'' } |
  % Keeps the f off the tuplet number
  \tuplet 3/2 { e''8(-\tweak DynamicLineSpanner.outside-staff-horizontal-padding #0.3 \f e''') e''-. } \tuplet 3/2 { e''\p e'' e'' } |
}

% Bars 264 to 267, also bars 268 to 271
violinOneIVF = {
  \tuplet 3/2 { g''8( fis'' a'' } g''8) r8 |
  \tuplet 3/2 { gis''8( fis'' a'' } gis''8) r8 |
  \tuplet 3/2 { a''8( gis'' b'' } a''8) r8 |
  % Keeps the slur off the flat of bar 267
  \tuplet 3/2 { c'''8-\tweak details.accidental-collision #1000 (\f b'' d''' } \tuplet 3/2 { c''' bes'' a'') } |
}

% Bars 277 to 280, also bars 281 to 284
violinOneIVG = {
  \tuplet 3/2 { a''8 a'' a'' } \tuplet 3/2 { a'' a'' a'' } |
  \tuplet 3/2 { a''8 a'' a'' } \tuplet 3/2 { a'' a'' a'' } |
  \tuplet 3/2 { a''8 a'' a'' } \tuplet 3/2 { a'' a'' a'' } |
  % 280
  \tuplet 3/2 { a''8(\f a') a''-. } \tuplet 3/2 { a''\p a'' a'' } |
}

violinOneIV = {
  \clef treble
  \repeat volta 2 {
    % 1
    \tuplet 3/2 { a''8(\p gis'' b'' } \tuplet 3/2 { a'' g'' fis'') } |
    \violinOneIVA
    R2 |
    \tuplet 3/2 { c'''8( b'' d''' } \tuplet 3/2 { c''' b'' a'') } |
    % 10
    \tuplet 3/2 { g''8( fis'' a'' } \tuplet 3/2 { g'' b'' g'') } |
    \tuplet 3/2 { fis''8( e'' g'' } \tuplet 3/2 { fis'' a'' fis'') } |
    \violinOneIVB
    cis''4 d''8.\trill( cis''32 d'') |
    e''4 e'4 |
    e''2 ~ |
    e''4 d''8. cis''16 |
    d''8. e''16 e''8.\trill( d''32 e'') |
    fis''4 fis'4 |
    % 30
    fis''2 ~ |
    fis''4 e''8. dis''16 |
    e''8. fis''16 fis''8.\trill( e''32 fis'') |
    g''4 g'4 |
    g''2 ~ |
    \tuplet 3/2 { g''8 e'' cis'' } \tuplet 3/2 { a' cis'' e'' } |
    g''2 ~ |
    \tuplet 3/2 { g''8 e'' cis'' } \tuplet 3/2 { a' cis'' e'' } |
    g''2 ~ |
    \tuplet 3/2 { g''8 e'' cis'' } \tuplet 3/2 { a'\p cis'' e'' } |
    % 40
    \tuplet 3/2 { g''8( e'') g'' } \tuplet 3/2 { g''( e'') g'' } |
    g''4 r4 |
    % Keeps the pp off the bar line
    g'4-\tweak extra-spacing-width #'(-0.5 . 0) \pp g'4 |
    \grace { fis'32( g' a' } g'2)\fermata |
    fis'4.(\p g'8 |
    a'8) b'-. cis''-. d''-. |
    e''8( d'' cis'' b') |
    a'8( g') r4 |
    \violinOneIVC
    r8 fis'8( d''4) ~ |
    d''8 e'8( b'4) ~ |
    b'8-. cis'16( e' g'8) g'8 |
    g'8\trill( fis') fis'4 |
    % Slur clear of the flag
    r8 a'8-\tweak positions #'(3.4 . 2.6) ( d''4) ~ |
    d''8 e'8( b'4) ~ |
    b'8 cis'16( e' g'8-.) e'8-. |
    d'4 r4 |
    % 60
    r8 fis''8( d'''4) ~ |
    d'''8 e''8( b''4) ~ |
    b''8 cis''16( e'' g''8) g''8-. |
    g''8\trill( fis'') fis''4 |
    r8 a''8( d'''4) ~ |
    d'''8 e''8( b''4) ~ |
    % Keeps the slur off the natural of bar 66
    b''8 fis''16-\shape #'((0 . 0) (0 . 0.5) (0 . 1) (0 . 0.5)) ( a'' c'''8) a''8-. |
    a''8\trill( g'') g''4 ~ |
    % Keeps the slur off the natural of bar 68
    g''8\cresc fis''16-\shape #'((0 . 0) (0 . 0.5) (0 . 1) (0 . 0.5)) ( a'' c'''8) a''8-. |
    a''8\trill( g'') g''4 ~ |
    % 70
    % Keeps the slur off the natural of bar 70
    g''8\f fis''16-\shape #'((0 . 0) (0 . 0.5) (0 . 1) (0 . 0.5)) ( a'' c'''8) a''8-. |
    a''8\trill( gis'') gis''4 ~ |
    gis''4 a''4 |
    cis'''8( b'') a''( gis'') |
    \appoggiatura fis''8 e''4. d''8 |
    cis''4 r4 |
    \tuplet 3/2 { e''8(\p dis'' fis'' } \tuplet 3/2 { e'' d'' cis'') } |
    \tuplet 3/2 { b'8( ais' cis'' } b'8-.) r8 |
    \tuplet 3/2 { d''8( cis'' e'' } d''8-.) r8 |
    R2 |
    % 80
    \tuplet 3/2 { fis''8( e'' g'' } \tuplet 3/2 { fis'' e'' d'') } |
    \tuplet 3/2 { cis''8( b' d'') } cis''8-. r8 |
    \tuplet 3/2 { e''8( dis'' fis'' } e''8-.) r8 |
    R2 |
    \violinOneIVD
    \violinOneIVD
    \tuplet 3/2 { g''8(\f fis'' a'' } \tuplet 3/2 { g'' f'' e'') } |
    d''4( a''4) ~ |
    a''4 g''16( f''8.) |
    e''16( dis''8.) d''4 ~ |
    d''4 dis''4( |
    \tuplet 3/2 { e''8) e''\p e'' } \tuplet 3/2 { e'' e'' e'' } |
    \violinOneIVE
    \violinOneIVE
    \tuplet 3/2 { e''8 e'' e'' } \tuplet 3/2 { e'' e'' e'' } |
    fis''2 ~ |
    % Keeps the slur off the sharp of bar 108
    \tuplet 3/2 { fis''8-\tweak details.accidental-collision #1000 ( a'' gis'' } \tuplet 3/2 { a'' gis'' fis'') } |
    eis''4( fis''4) |
    % 110
    g''2\sf |
    eis''8(\p fis'' d'' b') |
    a'4( cis''8 b') |
    a'4 r4 |
    r4 \tuplet 3/2 { r8 gis'-. fis'-. } |
    \tuplet 3/2 { e'8-. b'-. a'-. } \tuplet 3/2 { gis'-. d''-. cis''-. } |
    \tuplet 3/2 { b'8 fis'' e'' } \tuplet 3/2 { d'' b'' a'' } |
    gis''4(\f a''8)\p r8 |
    r4 \tuplet 3/2 { r8 gis'\p fis' } |
    \tuplet 3/2 { e'8 b' a' } \tuplet 3/2 { gis' d'' cis'' } |
    % 120
    \tuplet 3/2 { b'8 fis'' e'' } \tuplet 3/2 { d'' b'' a'' } |
    gis''4(\f a''8)\p r8 |
    R2 |
    a''2\p ~ |
    \tuplet 3/2 { a''8( gis'' a'') } \tuplet 3/2 { a''( gis'' a'') } |
    a''2\cresc ~ |
    \tuplet 3/2 { a''8( gis'' a'') } \tuplet 3/2 { a''( gis'' a'') } |
    \tuplet 3/2 { e'''8(\f cis''' a'') } \tuplet 3/2 { a'' a'' a'' } |
    \tuplet 3/2 { cis'''8( a'' e'') } \tuplet 3/2 { e'' e'' e'' } |
    \tuplet 3/2 { a''8( e'' cis'') } \tuplet 3/2 { cis'' cis'' cis'' } |
    % 130
    e''4( gis'4) |
    \appoggiatura a'16 cis''4.(\p d''8 |
    e''8) fis''-. gis''-. a''-. |
    b''8( a'' gis'' fis'') |
    e''8( d'') r4 |
    cis''8( e'') d''-. b'-. |
    % Keeps the slur off the sharp of bar 136
    b'8( a') a'-\tweak details.accidental-collision #1000 ( gis') |
    \appoggiatura a'16 cis''4.( d''8 |
    e''8) fis''-. gis''-. a''-. |
    b''8( a'' gis'' fis'') |
    % 140
    e''8( d'') r4 |
    b''8( a'' gis'' fis'') |
    e''8( dis'' d'') r8 |
    cis''8( e'') d''-. b'-. |
    b'8( a') a'( gis') |
    a'4 r4 |
    \tuplet 3/2 { d''8( cis'' e'' } \tuplet 3/2 { d'' cis'' b') } |
    a'2 |
    \tuplet 3/2 { d''8( cis'' e'' } \tuplet 3/2 { d'' cis'' b') } |
    \tuplet 3/2 { a'8(\p gis' b' } \tuplet 3/2 { a' cis'' d'' } |
    % 150
    \tuplet 3/2 { e''8 dis'' fis'' } \tuplet 3/2 { e'' d'' cis'') } |
    \tuplet 3/2 { b'8( ais' cis'' } \tuplet 3/2 { b' d'' e'' } |
    \tuplet 3/2 { fis''8 e'' g'' } \tuplet 3/2 { fis'' e'' d'') } |
    \tuplet 3/2 { cis''8( b' d'' } \tuplet 3/2 { cis'' e'' fis'' } |
    \tuplet 3/2 { g''8 fis'' a'' } \tuplet 3/2 { g'' fis'' e'') } |
  }
  \alternative {
    {
      \tuplet 3/2 { d''8( cis'' e'' } d''8) r8 |
    }
    {
      \tuplet 3/2 { d''8( cis'' e'' } \tuplet 3/2 { d'' fis'' g'' } |
    }
  }
  \repeat volta 2 {
    \tuplet 3/2 { a''8\p\cresc gis'' b'' } \tuplet 3/2 { a'' g'' fis'') } |
    % Keeps the slur off the natural of bar 159
    \tuplet 3/2 { e''8-\shape #'((0 . 0) (0 . 0.4) (0 . 0.4) (0 . 0)) ( dis'' fis'' } \tuplet 3/2 { e'' g'' a'' } |
    \tuplet 3/2 { b''8 a'' c''' } \tuplet 3/2 { b'' a'' g'') } |
    % 160
    \tuplet 3/2 { fis''8(\f e'' g'' } fis''8) r8 |
    \tuplet 3/2 { a''8( gis'' b'' } a''8) r8 |
    \tuplet 3/2 { c'''8( b'' d''' } c'''8) r8 |
    R2 |
    b'4.(\p c''8 |
    d''8) e''-. fis''-. g''-. |
    a''8( g'' fis'' e'') |
    d''8( c'') r4 |
    b'4.( c''8 |
    d''8) e''-. fis''-. g''-. |
    % 170
    a''8( g'' fis'' e'') |
    d''8( c'') r4 |
    r8 b'8( g''4) ~ |
    g''8 a'( e''4) ~ |
    e''8 fis'16( a' c''8) c''-. |
    c''8(\trill b') b'4 |
    r8 e''8( a''4) ~ |
    % Keeps the slur off the natural of bar 177
    a''8 b'-\shape #'((0 . 0) (0 . 0.8) (0 . 1.6) (0 . 0.8)) ( f''4) ~ |
    f''8 gis'16( b' d''8) d''-. |
    d''8(\trill cis'') cis''4 |
    % 180
    b'2 ~ |
    b'2 |
    ais'2\f |
    fis'8 dis''16( fis'' a''8) a''-. |
    a''8(\trill gis'') gis''4 |
    e'8 cis''16( e'' g''8) g''-. |
    g''8(\trill fis'') fis''4 |
    d'8 b'16( d'' eis''8) eis''-. |
    fis''8 b'16( d'' fis''8) fis''-. |
    gis''2 |
    % 190
    fis''2 ~ |
    fis''2 |
    R2 |
    \tuplet 3/2 { b''8( ais'' cis''' } \tuplet 3/2 { b'' a'' gis'') } |
    fis''2 |
    \tuplet 3/2 { a''8( gis'' b'' } \tuplet 3/2 { a'' g'' fis'') } |
    e''2 |
    \tuplet 3/2 { g''8( fis'' a'' } \tuplet 3/2 { g'' fis'' e'') } |
    \tuplet 3/2 { d''8( cis'' e'' } \tuplet 3/2 { d'' fis'' g'' } |
    \tuplet 3/2 { a''8\p gis'' b'' } \tuplet 3/2 { a'' g'' fis'') } |
    % 200
    \violinOneIVA
    R2 |
    \tuplet 3/2 { c'''8( b'' d''' } \tuplet 3/2 { c''' b'' a'') } |
    \tuplet 3/2 { g''8( fis'' a'' } \tuplet 3/2 { g'' b'' g'' } |
    \tuplet 3/2 { fis''8 e'' g'' } \tuplet 3/2 { fis'' a'' fis'') } |
    % 210
    \violinOneIVB
    cis''8. d''16 d''8.(\trill cis''32 d'') |
    e''4 e' |
    e''2 ~ |
    e''4 d''8. cis''16 |
    d''8. e''16 \pitchedTrill e''8.(\startTrillSpan f'' d''32\stopTrillSpan e'') |
    f''4 f' |
    f''2 ~ |
    \tuplet 3/2 { f''8( e'' g'' } \tuplet 3/2 { f'' e'' d'') } |
    % 230
    c''4 f'' ~ |
    \tuplet 3/2 { f''8( e'' g'' } \tuplet 3/2 { f'' e'' d'') } |
    c''4 f'' ~ |
    \tuplet 3/2 { f''8( e'' g'' } \tuplet 3/2 { f'' e'' g'') } |
    \tuplet 3/2 { bes''8(\p g'') bes'' } \tuplet 3/2 { bes''( g'') bes'' } |
    bes''4 r4 |
    bes'4\pp bes' |
    \grace { a'32( bes' c'' } bes'2)\fermata |
    % Keeps the slur off the natural of bar 239
    a'4.-\tweak details.accidental-collision #1000 (\p bes'8 |
    c''8) d''-. e''-. f''-. |
    % 240
    g''8( f'' e'' d'') |
    % Keeps the slur off the flat of bar 241
    c''8-\tweak details.accidental-collision #1000 ( bes') r4 |
    % Keeps the slur off the natural of bar 243
    a'4.-\tweak details.accidental-collision #1000 ( bes'8 |
    c''8) d''-. e''-. f''-. |
    g''8( f'' e'' d'') |
    % Keeps the slur off the flat of bar 245
    c''8-\tweak details.accidental-collision #1000 ( bes') r4 |
    a'2\f ~ |
    a'4 b'4 |
    c''4 g' |
    c''2 ~ |
    % 250
    c''4 b' ~ |
    b'4 cis''4 |
    d''4 a' |
    d''2 |
    cis''4 dis'' |
    e''2 |
    dis''4 eis'' |
    fis''2 ~ |
    \tuplet 3/2 { fis''8( eis'' gis'' } \tuplet 3/2 { fis'' eis'' dis'') } |
    cis''4( e''4) ~ |
    % 260
    \tuplet 3/2 { e''8( dis'' fis'' } \tuplet 3/2 { e'' dis'' cis'') } |
    b'4 r4 |
    R2 |
    \tuplet 3/2 { c'''8(\p b'' d''' } \tuplet 3/2 { c''' b'' a'') } |
    \violinOneIVF
    \violinOneIVF
    g''4( d''') ~ |
    d'''4 c'''16( bes''8.) |
    a''16( gis''8.) g''4 ~ |
    g''4 gis''( |
    \tuplet 3/2 { a''8) a''\p a'' } \tuplet 3/2 { a'' a'' a'' } |
    \violinOneIVG
    \violinOneIVG
    \tuplet 3/2 { a''8 a'' a'' } \tuplet 3/2 { a'' a'' a'' } |
    b''2 ~ |
    \tuplet 3/2 { b''8( d''' cis''' } \tuplet 3/2 { d''' cis''' b'') } |
    ais''4( b'') |
    c'''2\sf |
    % 290
    ais''8\p( b'' g'' e'') |
    d''4( fis''8 e'') |
    d''4 r4 |
    r4 \tuplet 3/2 { r8 cis'-. b-. } |
    \tuplet 3/2 { a8-. e'-. d'-. } \tuplet 3/2 { cis'-. g'-. fis'-. } |
    \tuplet 3/2 { e'8-. b'-. a'-. } \tuplet 3/2 { g'-. e''-. d''-. } |
    cis''4(\f d''8)\p r8 |
    r4 \tuplet 3/2 { r8 cis''-.\p b'-. } |
    \tuplet 3/2 { a'8-. e''-. d''-. } \tuplet 3/2 { cis''-. g''-. fis''-. } |
    \tuplet 3/2 { e''8-. b''-. a''-. } \tuplet 3/2 { g''-. e'''-. d'''-. } |
    % 300
    cis'''4(\f d'''8)\p r8 |
    R2 |
    d'''2\p ~ |
    \tuplet 3/2 { d'''8(\cresc cis''' d''') } \tuplet 3/2 { d'''( cis''' d''') } |
    d'''2 ~ |
    \tuplet 3/2 { d'''8( cis''' d''') } \tuplet 3/2 { d'''( cis''' d''') } |
    \tuplet 3/2 { a'''8(\f fis''' d''') } \tuplet 3/2 { d'''-. d'''-. d'''-. } |
    \tuplet 3/2 { fis'''8( d''' a'') } \tuplet 3/2 { a''-. a''-. a''-. } |
    \tuplet 3/2 { d'''8( a'' fis'') } \tuplet 3/2 { fis''-. fis''-. fis''-. } |
    a''4( cis'') |
    % 310
    \appoggiatura d''16 fis''4.(\p g''8 |
    a''8) b''-. cis'''-. d'''-. |
    e'''8( d''' cis''' b'') |
    a''8( g'') r4 |
    fis''8( a'') g''-. e''-. |
    e''8( d'') d''( cis'') |
    \violinOneIVC
    % 320
    e''8(\cresc d'' cis'' b') |
    a'8( g') r4 |
    e''8( d'' cis'' b') |
    a'8( g') r4 |
    e''8( d'' cis'' b'\!) |
    a'8( g') g'-. g'-. |
    g'2\f ~ |
    g'8.(\p fis'16) b'8.( g'16) |
    fis'4 r4 |
    e'4 r4 |
    % 330
    d'4\f r4 |
    \tuplet 3/2 { g'8(\f fis' a' } \tuplet 3/2 { g' fis' e') } |
    d'2 |
    \tuplet 3/2 { g''8( fis'' a'' } \tuplet 3/2 { g'' fis'' e'') } |
    \tuplet 3/2 { d''8(\p cis'' e'' } \tuplet 3/2 { d'' fis'' g'' } |
  }
  \tuplet 3/2 { a''8 gis'' b'' } \tuplet 3/2 { a'' g'' fis'') } |
  \violinOneIVA
  R2*2 |
  \barNumberCheck 344
  c'''2( |
  b''2 |
  bes''2 |
  a''2) |
  \tuplet 3/2 { b'8(\f e'' dis'' } \tuplet 3/2 { fis'' e'' g'') } |
  \tuplet 3/2 { fis''8( a'' g'' } \tuplet 3/2 { b'' g'' e'') } |
  % 350
  d''2 ~ |
  d''4( cis'') |
  \tuplet 3/2 { dis''8(\p cis'' e'' } dis''8) r8 |
  \tuplet 3/2 { b''8( ais'' cis''' } b''8) r8 |
  \tuplet 3/2 { cis''8( b' d'' } cis''8) r8 |
  \tuplet 3/2 { a''8( gis'' b'' } a''8) r8 |
  R2*4 |
  \barNumberCheck 360
  \tuplet 3/2 { d'''8(\p cis''' e''' } \tuplet 3/2 { d''' cis''' b'' } |
  \tuplet 3/2 { a''8 gis'' b'' } \tuplet 3/2 { a'' g'' fis'') } |
  \tuplet 3/2 { e''8( dis'' fis'' } \tuplet 3/2 { e'' d'' cis'' } |
  \tuplet 3/2 { b'8 ais' cis'' } \tuplet 3/2 { b' a' g') } |
  \tuplet 3/2 { fis'8( e' fis' } \tuplet 3/2 { g' b' g') } |
  fis'4( e') |
  d'4\f d'' |
  e''4 ~ e''8. fis''16-. |
  g''8.( \tuplet 3/2 { a''32 g'' fis'' } g''8.) a''16-. |
  b''8.( \tuplet 3/2 { cis'''32 b'' ais'' } b''8.) cis'''16-. |
  % 370
  d'''4-. r4 |
  b''4-. r4 |
  % Keeps the slur off the sharp of bar 372
  \tuplet 3/2 { a'8-\tweak details.accidental-collision #1000 (\p gis' b' } \tuplet 3/2 { a' g' fis' } |
  \tuplet 3/2 { g'8 fis' a' } \tuplet 3/2 { g' fis' e') } |
  \tuplet 3/2 { d'8 fis' a' } \tuplet 3/2 { d'' fis'' g'' } |
  \tuplet 3/2 { a''8( gis'' b'' } \tuplet 3/2 { a'' g'' fis'') } |
  \tuplet 3/2 { e''8( dis'' fis'' } \tuplet 3/2 { e'' g'' fis'' } |
  \tuplet 3/2 { g''8 fis'' a'' } \tuplet 3/2 { g'' fis'' e'') } |
  d''2 |
  d'''2 ~ |
  % 380
  d'''4( cis'''8. b''16) |
  cis'''4.(\trill b''16 cis''') |
  d'''4 r4 |
  <e' cis'' a''>4\f r4 |
  <d' a' fis''>4 r4 |
}
