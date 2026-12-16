\version "2.26.0"

% Bars 1 to 19, also bars 142 to 160
violinOneIA = {
  d''8) r8 d''4( fis'8) r8 fis'4( |
  a'2.) fis'8.( d'16) |
  a4 a a a |
  a2. g'8.( e'16) |
  cis'4 cis' cis' cis' |
  cis'2. b'8.( g'16) |
  e'4 e' e' e' |
  e'2. e''8.( cis''16) |
  g'4 g' g' g' |
  % 10
  fis'4( b') r4 cis'4( |
  d'4 g' fis' e') |
  e'2( fis'4) d'''4( |
  fis''8) r8 fis''4( b''8) r8 b''4( |
  e''4 a''2) g''8.( e''16) |
  d''4 d'' d'' e''8.( fis''16) |
  d''4 r4 r2 |
  R1*3 |
}

violinOneI = {
  \clef treble
  \repeat volta 2 {
    fis''4(\p |
    % 1
    \violinOneIA
    \barNumberCheck 20
    r4 d''8( e'' fis'' g'' e'' fis'') |
    d''4 r4 r2 |
    r4 e''8.( fis''16) d''4 r4 |
    % Keeps the slur off the sharp of bar 23
    r4 fis''4-\tweak details.accidental-collision #1000 (\f gis'' ais'') |
    b''2 fis'' |
    d''4.\trill( cis''16 d'') b'2~ |
    b'4( ais'\p g'' fis'') |
    e''2( d''4) r4 |
    d''2\f \grace cis''16( d''4) \grace cis''16( d''4) |
    e''8( d'' cis'' b') b'2~ |
    % 30
    b'8\p cis''( d'' dis'' e''4 d'') |
    bis'4( cis'') r4 e''4\f |
    fis''4.( gis''8 a'' gis'' a'' fis'') |
    e''4( cis'') r4 e''4 |
    fis''8( gis'' a'' gis'' a'' gis'' a'' fis'') |
    e''4( cis'') r8 e''8(\p d'' cis'') |
    b'8-. b'-. b'4 r8 e''8(\f d'' cis'') |
    b'8-. b'-. b'4 r8 e''8(\p d'' c'') |
    b'4 b' b'\cresc b' |
    b'2.(\f \grace d''8 c''8 b') |
    % 40
    % Keeps the slur off the sharp of bar 41
    b'4 r4 r4 b''4-\tweak details.accidental-collision #1000 (\p |
    gis''8) r8 gis''4( b'8) r8 b'4( |
    e''4) r4 r4 b''4( |
    gis''8) r8 gis''4( b'8) r8 b'4( |
    e''2.) d''8.( b'16) |
    gis'8 r8 gis'4( b'8) r8 b'4( |
    e'2.)( \grace gis'8 fis'8 e') |
    e'4 e' d' d' |
    cis'4 r4 r4 \tuplet 3/2 { e'8( fis' gis') } |
    a'4 a' b' b' |
    % 50
    \tuplet 3/2 4 { cis''8( d'' cis'') a' b' cis'' d''(\cresc e'' d'') b' cis'' d'' } |
    e''4 r4 fis''4 r4 |
    gis''4(\f a'') r4 a'4(\p |
    d''1)~ |
    d''1~ |
    d''4( e'' d''8 cis'' b' a') |
    \afterGrace b'1\startTrillSpan { a'16(\stopTrillSpan b') } |
    a'4 r4 r2 |
    cis''1-"dolce" |
    a'2( fis') |
    % 60
    cis'2.( \grace e'8 d'8 cis'8) |
    cis'2. cis'''4( |
    a''8) r8 a''4( cis''8) r8 cis''4( |
    e''2.) cis''8.( a'16) |
    e'4 e' e'( gis') |
    a'4 r4 r2 |
    r2 r4 c'''16( bes''8.) |
    a''2. gis''16( a''8.) |
    bes''2. c'''16( bes''8.) |
    a''2. c'''4( |
    % 70
    a''8) r8 a''4( c''8) r8 c''4( |
    e''2.) cis''8.( a'16) |
    e'4 e' e'( gis') |
    % Keeps the slur off the sharp of bar 73
    a'4 \grace b'16 a'8-\tweak details.accidental-collision #1000 ( gis'16 a') fis'4( b'8) r8 |
    r4 \grace d''16 cis''8( b'16 cis'') a'4( d''8) r8 |
    r4 \grace fis''16 e''8( d''16 e'' cis''4 fis'') |
    b'4( e'' a' d''~) |
    % Keeps the slur off the sharp of bar 77
    d''4( cis'') cis''8( b') b'-\tweak details.accidental-collision #1000 ( gis') |
    a'4 r4 r4 \grace e''16 d''8( cis''16 d'') |
    b'4( e''8) r8 r4 \grace g''16 fis''8( e''16 fis'') |
    % 80
    % Keeps the slur off the sharp of bar 80
    d''4-\shape #'((0 . 0) (0 . 0.5) (0 . 1) (0 . 0.5)) ( gis''2) \grace b''16 a''8( gis''16 a'') |
    gis''4 \grace a''16 g''8( fis''16 g'') fis''4 \grace g''16 f''8( e''16 f'') |
    e''2~ e''8( d'' cis'' b') |
    a'4 cis'''16( e''8.) e''2~ |
    e''4\cresc cis'''16( e''8.) e''4-. e''-. |
    fis''4-.\f d'''16( fis''8.) fis''2~ |
    % Keeps the slur off the sharp of bar 86
    fis''8(\p e'') e''-. e''-. e''4^\turnSharp fis''8-\tweak details.accidental-collision #1000 ( gis'') |
    a''4 cis'''16( e''8.) e''2~ |
    e''4\cresc cis'''16( e''8.) e''4-. e''-. |
    fis''4-.\f d'''16( fis''8.) fis''2~ |
    % 90
    % Keeps the slur off the sharp of bar 90
    fis''8(\p e'') e''-. e''-. e''4^\turnSharp fis''8-\tweak details.accidental-collision #1000 ( gis'') |
    a''4\f d'''16( fis''8.) fis''2~ |
    % Keeps the slur off the sharp of bar 92
    fis''8(\p e'') e''-. e''-. e''4^\turnSharp fis''8-\tweak details.accidental-collision #1000 ( gis'') |
    a''4\f d'''16( fis''8.) fis''2~ |
    % Keeps the slur off the sharp of bar 94
    fis''8(\p e'') e''-. e''-. e''4^\turnSharp fis''8-\tweak details.accidental-collision #1000 ( gis'') |
    % Keeps the slur off the sharp of bar 95
    a''8( e'') e''-. e''-. e''4^\turnSharp fis''8-\tweak details.accidental-collision #1000 ( gis'') |
    % Keeps the slur off the sharp of bar 96
    a''8( e'') e''-. e''-. e''4^\turnSharp fis''8-\tweak details.accidental-collision #1000 ( gis'') |
    % Keeps the pp off the bar line
    a''8-.-\tweak extra-spacing-width #'(-0.5 . 0) \pp cis'''-. b''-. cis'''-. a''-. cis'''-. b''-. cis'''-. |
    a''4 r4 r4
  }
  r4 |
  a''8-. c'''-. b''-. c'''-. a''-. c'''-. b''-. c'''-. |
  % 100
  a''4 r4 r2 |
  \repeat volta 2 {
    c'''4\f c''' c''' c''' |
    c'''1~ |
    c'''1~ |
    c'''1~ |
    c'''8-. g'''-. f'''-. g'''-. e'''-. g'''-. f'''-. g'''-. |
    e'''8-. g'''-. f'''-. g'''-. e'''-. g'''-. f'''-. e'''-. |
    f'''8-. c'''-. bes''-. c'''-. a''-. c'''-. bes''-. c'''-. |
    a''8-. c'''-. bes''-. c'''-. a''-. c'''-. bes''-. a''-. |
    bes''8-. bes''-. a''-. bes''-. g''-. bes''-. a''-. bes''-. |
    % 110
    g''8-. bes''-. a''-. bes''-. g''-. bes''-. a''-. g''-. |
    a''8 a'' g'' a'' f'' a'' g'' a'' |
    f''8 a'' g'' a'' f'' a'' g'' f'' |
    g''4 r4 r2 |
    r2 r4 f'''4(\p |
    d'''8) r8 d'''4( f''8) r8 f''4( |
    a''2.) f''8.( d''16) |
    a'4 a' a' a' |
    % Keeps the slur off the flat of bar 119
    a'2. d'''4-\tweak details.accidental-collision #1000 ( |
    % Keeps the slur off the natural of bar 120
    bes''8) r8 bes''4( d''8) r8 d''4-\tweak details.accidental-collision #1000 ( |
    % 120
    f''2.) d''8.( bes'16) |
    fis'4 fis' fis' fis' |
    fis'2. bes''4( |
    g''8) r8 g''4( bes'8) r8 bes'4( |
    d''2.) bes'8.( g'16) |
    d'4 d' d' d' |
    d'2 bes'2~\cresc |
    bes'4 g''8.(\f ees''16) bes'2~ |
    bes'4 aes''8.( f''16) bes'2~ |
    bes'4 bes''8.( g''16) bes'2~ |
    % 130
    bes'4\dim-"calando" aes''8.( f''16 d''4) f''8. d''16 |
    aes'4 d''8.( aes'16 f'4) aes'8.( f'16 |
    d'4)\p d' d' d' |
    d'4( f' e' d') |
    cis'8-. e'-. d'-. e'-. cis'-. e'-. d'-. e'-. |
    cis'8 g' fis' g' e' g' fis' g' |
    e'8 b' a' b' g' e'' d'' e'' |
    cis''8 g'' fis'' g'' e'' b'' a'' b'' |
    g''8 r8\cresc g''4( cis'''8) r8 cis'''4( |
    % Keeps the span bar off calando
    e'''8) r8 e'''4(\f g'''8) r8-\markup \with-dimensions-from "calando" \whiteout \pad-markup #0.3 "calando" g'''4( |
    % 140
    e'''8) r8 e'''4( cis'''8) r8 cis'''4( |
    a''8) r8 a''4(\p fis''8) r8 fis''4( |
    \violinOneIA
    \barNumberCheck 161
    % Keeps the slur off the natural of bar 161
    r4 g''8-\tweak details.accidental-collision #1000 ( a'' b'' c''' a'' b'') |
    g''4 r4 r2 |
    R1 |
    r4 a''8.( b''16) g''4 r4 |
    r2 r4 dis'''4\f |
    e'''2 b'' |
    g''4.\trill( fis''16 g'') e''2~ |
    % Keeps the slur off the natural of bar 168
    e''4-\shape #'((0 . 0) (0 . 0.4) (0 . 0.4) (0 . 0)) (\p dis'' c''' b'') |
    a''2( g''4) r4 |
    % 170
    g''2\f \grace fis''16 g''4 \grace fis''16 g''4 |
    a''8( g'' fis'' e'') e''2~ |
    % Keeps the slur off the natural of bar 172
    e''8\p fis''-\tweak details.accidental-collision #1000 ( g'' gis'' a''4 g'') |
    eis''4( fis'') r4 a''4\f |
    b''4.( cis'''8 d''' cis''' d''' b'') |
    a''4( fis'') r4 a''4 |
    b''8( cis''' d''' cis''' d''' cis''' d''' b'') |
    a''4( fis'') r8 a'8(\p g' fis') |
    e'8-. e'-. e'4 r8 a''8(\f g'' fis'') |
    % Keeps the slur off the natural of bar 179
    e''8-. e''-. e''4 r8 a'8-\tweak details.accidental-collision #1000 (\p g' f') |
    % 180
    e'4 e' e'\cresc e' |
    e'2.(\f \grace g'8 f'8 e') |
    e'4 r4 r4 e''4(\p |
    cis''8) r8 cis''4( e'8) r8 e'4( |
    a'4) r4 r4 e'''4( |
    cis'''8) r8 cis'''4( e''8) r8 e''4( |
    a''2.) g''8.( e''16) |
    cis''8 r8 cis''4( e''8) r8 e''4( |
    a'2.)( \grace cis''8 b'8 a') |
    a'4 a' g' g' |
    % 190
    fis'4 r4 r4 \tuplet 3/2 { a'8( b' cis'') } |
    d''4 d'' e'' e'' |
    \tuplet 3/2 4 { fis''8( g'' fis'') d'' e'' fis'' g''(\cresc a'' g'') e'' fis'' g'' } |
    a''4 r4 b''4 r4 |
    cis'''4(\f d''') r4 d''4(\p |
    g''1)~ |
    g''1~ |
    g''4( a'' g''8 fis'' e'' d'') |
    \afterGrace e''1\startTrillSpan { d''16(\stopTrillSpan e'') } |
    d''4 r4 r2 |
    % 200
    R1*3 |
    \barNumberCheck 203
    r2 r4 fis''4( |
    d''8) r8 d''4( fis'8) r8 fis'4( |
    a'2.) fis'8.( d'16) |
    a4 a a( cis') |
    d'4 g''16( f''8.) f''2~ |
    % Keeps the slur off the natural of bar 208
    f''4-. e''16-\tweak details.accidental-collision #1000 ( f''8.) f''2~ |
    f''4-. g'''16( f'''8.) f'''2~ |
    % 210
    % Keeps the slur off the natural of bar 210
    f'''4 e'''16-\tweak details.accidental-collision #1000 ( f'''8.) f'''2~ |
    f'''4 g'''16( f'''8.) f'''4 f'''4( |
    d'''8) r8 d'''4( f''8) r8 f''4( |
    a''2.) fis''8.( d''16) |
    a'4-. a'-. a'( cis'') |
    d''4 \grace e''16 d''8( cis''16 d'') b'4( e''8) r8 |
    r4 \grace g''16 fis''8( e''16 fis'') d''4( g''8) r8 |
    r4 \grace b''16 a''8( g''16 a'' fis''4 b'' |
    e''4 a'' d'' g''~) |
    g''4( fis'') fis''8( e'') e''( cis'') |
    % 220
    d''4 r4 r4 \grace a''16 g''8( fis''16 g'') |
    e''4( a''8) r8 r4 \grace c'''16 b''8( a''16 b'') |
    g''4( cis'''2) \grace e'''16 d'''8( cis'''16 d''') |
    cis'''4 \grace d'''16 c'''8( b''16 c''') b''4 \grace c'''16 bes''8( a''16 bes'') |
    a''2~ a''8( g'' fis'' e'') |
    d''4-. d'''16( a''8.) a''2~ |
    a''4\cresc d'''16( a''8.) a''4-. a''-. |
    b''4-.\f d'''16( b''8.) b''2~ |
    b''8\p a''-. a''-. a''-. a''4^\turnSharp b''8( cis''') |
    d'''4 d'''16( a''8.) a''2~\cresc |
    % 230
    a''4 d'''16( a''8.) a''4-. a''-. |
    b''4-.\f d'''16( b''8.) b''2~ |
    b''8\p a''-. a''-. a''-. a''4^\turnSharp b''8( cis''') |
    d'''4\f d'''16( b''8.) b''2~ |
    b''8\p a''-. a''-. a''-. a''4^\turnSharp b''8( cis''') |
    d'''4\f d'''16( b''8.) b''2~ |
    b''8\p a''-. a''-. a''-. a''4^\turnSharp g''8( e'') |
    d''8( fis'' a'') a'' a''4^\turnSharp g''8( e'') |
    d''8( fis'' a'') a'' a''4^\turnSharp g''8( e'') |
    % Keeps the pp off the bar line
    d''8-.-\tweak extra-spacing-width #'(-0.5 . 0) \pp fis''-. e''-. fis''-. d''-. fis''-. e''-. fis''-. |
    % 240
    d''4 r4 r2 |
  }
  \alternative {
    {
      f''8-. a''-. g''-. a''-. f''-. a''-. g''-. a''-. |
      f''4 r4 r2 |
    }
    {
      b''8 d''' cis''' d''' b'' d''' cis''' d''' |
      b''4 r4 r2 |
    }
  }
  g''8 b'' a'' b'' g'' b'' a'' b'' |
  g''8 b'' a'' b'' g'' b'' a'' b'' |
  g''8 bes'' a'' bes'' g'' bes'' a'' bes'' |
  g''8 bes'' a'' bes'' g'' bes'' a'' bes'' |
  g''1 |
  % 250
  a1 |
  gis2. f'''4( |
  d'''8) r8 d'''4( f''8) r8 f''4( |
  a''2.) fis''8.( d''16) |
  a'4 a' a'( cis'') |
  d''4 r4 r4 a'''4( |
  fis'''8) r8 fis'''4( a''8) r8 a''4( |
  d'''8) r8 r4 r4 fis'''4( |
  d'''8) r8 d'''4( fis''8) r8 fis''4( |
  a''4) r4 r4 d'''4( |
  % 260
  a''8) r8 a''4( d''8) r8 d''4( |
  fis''8-.)\cresc fis''( a'-.) a'( d''-.) d''( fis'-.) fis'( |
  a'8-.)\f a'( d'-.) d'( fis'-.) fis'( a-.) a( |
  d'8-.)\p fis'-. e'-. fis'-. d'-. fis'-. e'-. fis'-. |
  d'8-. a'-. g'-. a'-. fis'-. a'-. g'-. a'-. |
  fis'8-. fis''-. e''-. fis''-. d''-. fis''-. e''-. fis''-. |
  d''8-. a''-. g''-. a''-. fis''-. a''-. g''-. a''-. |
  % Keeps the pp off the bar line
  fis''8-.-\tweak extra-spacing-width #'(-0.5 . 0) \pp fis'''-. e'''-. fis'''-. d'''-. fis'''-. e'''-. fis'''-. |
  d'''4 r4 r2 |
}
