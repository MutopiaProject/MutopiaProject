\version "2.26.0"

% First part of the Menuetto from bar 1
violinOneMenuettoA = {
  % 1
  gis''8( a'' b'' a'') a''4 |
  \grace { gis''16( a'' b'' } a''4.) g''8 fis''4 |
  b''4( e'') e''-. |
  e''2 g''8( e'') |
  d''8( cis'' b' a') b''( a'') |
  gis''8( a'' b'' a'' g'' fis'') |
  dis''8( e'' fis'' e'' g'' e'') |
  d''4 r4
}

% Second part of the Menuetto
violinOneMenuettoB = {
  fis''8( eis'' |
  % 9
  g''8 fis'') fis''4( cis''') |
  % 10
  e'''4( d''') e''8( dis'' |
  fis''8 e'') e''4 b''( |
  d'''4 cis''') e''8\p e'''~ |
  e'''8 fis''4 d''' e''8~ |
  e''8 cis'''4 d'' b''8 |
  cis''8(\f a'') b'( fis'') e''( gis') |
  b'4( a') r4 |
  a''4(\p fis'' dis'') |
  g''4( e'' cis'') |
  f''4( d'' gis') |
  % 20
  a'8(\f cis'' d'' e'' fis'' g'') |
  gis''8( a'' b'' a'') a''4 |
  \grace { gis''16( a'' b'' } a''4.) b''8 c'''4 |
  d'''4( g'') g'' |
  g''2 e'''8( d''') |
  d'''8( cis''' b'' a'' gis'' a'') |
  b''8( a'' g'' fis'' e'' d'') |
  cis''8( b') dis''( e'' g'' e'') |
  d''4 r4
}

violinOneII = {
  \clef treble
  % Menuetto
  \repeat volta 2 {
    a''4\f |
    \violinOneMenuettoA
  }
  \repeat volta 2 {
    \violinOneMenuettoB
  }
  % Trio
  \repeat volta 2 {
    a''4\sf~ |
    % 29
    \tuplet 3/2 { a''8\p( bes'') a''-. } \tuplet 3/2 { g''8 f'' e'' } \tuplet 3/2 { d''8( cis'') e''-. } |
    % 30
    d''4-. d''-. e''8.(\trill d''32 e'' |
    f''4) f''-. g''8.(\trill f''32 g'' |
    a''4) r4 a''4\sf~ |
    \tuplet 3/2 { a''8\p( bes'') a''-. } \tuplet 3/2 { g''8 f'' e'' } \tuplet 3/2 { d''8( cis'') e''-. } |
    d''4-. d''-. e''8.(\trill d''32 e'' |
    f''4) f''-. cis''8.(\trill b'32 cis'' |
    d''4) r4
  }
  \repeat volta 2 {
    r4 |
    % 37
    r4 r4 c'''4\sf~( |
    \tuplet 3/2 { c'''8\p d''') c'''-. } \tuplet 3/2 { bes''8 a'' g'' } \tuplet 3/2 { f''8( e'') g''-. } |
    f''4 r4 bes''4\sf~( |
    % 40
    \tuplet 3/2 { bes''8\p c''') bes''-. } \tuplet 3/2 { a''8 g'' f'' } \tuplet 3/2 { e''8( d'') f''-. } |
    \tuplet 3/2 { a''8( bes'') a''-. } \tuplet 3/2 { g''8 f'' e'' } \tuplet 3/2 { d''8( cis'') e''-. } |
    % Keeps the f of bar 43 off the tuplet number
    \tuplet 3/2 { g''8-\tweak DynamicLineSpanner.outside-staff-horizontal-padding #0.3 \cresc( a'') g''-. } \tuplet 3/2 { f''8 e'' d'' } \tuplet 3/2 { c''8 bes' a' } |
    \tuplet 3/2 { c''8\f( d'') c''-. } \tuplet 3/2 { bes'8 a' g' } \tuplet 3/2 { f'8 e' d' } |
    a'4 r4 a''4\f~( |
    \tuplet 3/2 { a''8\p bes'') a''-. } \tuplet 3/2 { g''8 f'' e'' } \tuplet 3/2 { d''8( cis'') e''-. } |
    d''4-. d''-. e''8.(\trill d''32 e'' |
    f''4) f''-. g''8.(\trill f''32 g'' |
    a''4) r4 a''4\sf~( |
    \tuplet 3/2 { a''8\p bes'') a''-. } \tuplet 3/2 { g''8 f'' e'' } \tuplet 3/2 { d''8( cis'') e''-. } |
    % 50
    d''4-.\cresc d''-. e''8.(\trill d''32 e'' |
    f''4)\f f''-. cis''8.(\trill b'32 cis'' |
  }
  \alternative {
    {
      % 52
      d''4) r4
    }
    {
      % 52 second ending
      d''4\p d'' e''8.(\trill d''32 e'' |
    }
  }
  f''4) f''-. cis''8.(\trill b'32 cis'' |
  d''4) r4 r4 |
  r4 r4 a''4\f |
  % Return to the Menuetto from the segno, for the MIDI score
  \tag #'midi {
    \violinOneMenuettoA
    \violinOneMenuettoB
  }
}
