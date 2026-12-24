\version "2.26.0"

violinOneIII = {
  \clef treble
  % 1
  d''4(\p b'8) r16. b'32( d''8. b'16) |
  c''8.( d''64 c'' b' c'' e''8) r16. e'32( c''8. a'16) |
  g'4 ~ g'8.( fis'16) e''8.(\cresc d''16) |
  c''4 ~ c''8.( b'16) ais'16(\f b' c'' b') |
  % Keeps the slur off the natural of bar 5
  b'8.-\shape #'((0 . 0) (0 . 0.65) (0 . 1.3) (0 . 0.65)) ( f''16) f''4 r16 f''16(\p a'' f'') |
  dis''4( e''4) ~ e''16 e''(\f g'' e'') |
  d''4 ~ d''16 e''32( d'' c'' b' a' g') e''32( fis'' g'' fis'' a'' g'' fis'' e'' |
  d''16)\p b''-.( a''-. g''-. fis''-. f''-. e''-. dis''-.) e''32( fis'' g'' fis'' a'' g'' fis'' e'') |
  d''4\cresc ~ d''16( cis'' c'' b') a'16\f( c''32 b' d'' c'' e'' d'') |
  % 10
  d''8\sfp ~ d''32( b' c'' a' g'8) r8 r4 |
  g''4(\p g''8-.) g''4 g''8 ~ |
  g''8( e'''4) d'''32( c'''16.) b''32( a''16.) c'''32( a''16.) |
  d'''8.( b''32 g'' d''8-.) d''8\cresc ~ d''16 ees''-.( e''-. f''-.) |
  fis''8.\trill( e''32 fis'' g''8) g''8(\f a'' b'') |
  d''4\p ~ d''16( cis'' fis'' e'' d'' cis'' g'' fis'') |
  e''4 ~ e''16( d'' g'' fis'' e'' d'' a'' g'') |
  fis''4 ~ fis''16(\cresc e'' a'' g'' fis'' e'' b'' a'') |
  g''4 ~ g''16( fis'' b'' a'' g'' fis'' cis''' b'') |
  a''4\f ~ a''16( gis'' cis''' b'' a'' gis'' d''' cis''') |
  % 20
  b''16( a'') a''-.\p a''-. gis''( a'') a''-. a''-. b''( a'') a''-. a''-. |
  % Keeps the slur off the sharp of bar 21
  a''32-\shape #'((0 . 0) (0 . 1) (0 . 1) (0 . 0)) ( cis''' e''' cis''' a''16) a''-. a''4 ~ a''8. a''16 |
  b''16(\sfp a'') a''-. a''-. gis''( a'') a''-. a''-. b''( a'') a''-. a''-. |
  % Keeps the slur off the sharp of bar 23
  a''32-\shape #'((0 . 0) (0 . 1) (0 . 1) (0 . 0)) ( cis''' e''' cis''' a''16) a''-. a''4 ~ a''8. a''16 |
  a''16( d''') d'''-. d'''-. d'''( fis'') fis''-.\cresc fis''-. fis''( b'') b''-. b''-. |
  b''16( e'') e''-. e''-. e''(\f g'') g''-. g''-. g''( fis'') fis''-. fis''-. |
  fis''16(\p e'') e''-. e''-. e''( d'') d''-. d''-. d''( cis'') cis''-. cis''-. |
  d''4 ~ \after 8 \cresc d''8. cis''16 ~ cis''32( b' d'' cis'' e'' d'' cis'' b') |
  a'4\f g'8.\trill( fis'32 g') fis'4 ~ |
  fis'16( e') e'8 ~ e'32 g'(\p b' ais' b' g' e'' dis'') e''( b' g'' fis'' g'' e'' b'' ais'') |
  % 30
  \slashedGrace c'''8 b''32( ais'' b'' c''' d''' b'' a'' fis'') \slashedGrace a''8 g''32(\cresc fis'' g'' a'' b'' g'' fis'' dis'') fis''( e'' g'' fis'' e'' d'' cis'' b') |
  b'32(\fp a' g' fis' g' a' b' cis'') d'' \slashedGrace e''8 d''64( cis'' d''32) e''-. fis'' \slashedGrace g''8 fis''64( e'' fis''32) g''-. a''16 b'' cis''' d''' |
  a''32(\cresc g'' fis'' g'' a'' b'' cis''' d''') \afterGrace e''2\f\startTrillSpan { d''32(\stopTrillSpan e''32) } |
  d''4 r4 <g' d'' b''>8\f r16 b''16 |
  c'''4( b''8) r16 b'16\p a''( g'' fis'' e'') |
  % Keeps the slur off the sharp of bar 35
  d''4 ~ d''32-\shape #'((0 . 0) (0 . 0.4) (0 . 0.4) (0 . 0)) ( cis'' e'' dis'' fis'' e'' g'' fis'' a'' g'' b'' ais'' cis''' b'' a'' g'') |
  e''8-.( eis''-. fis''-.) r8 <g' d'' b''>8\f r16 b''16 |
  d'''8.( c'''16 \tuplet 3/2 { b''16) b'(\p c'' } \tuplet 3/2 { cis''16 d'' dis'' } e''32 f'' fis'' g'' gis'' a'' ais'' b'') |
  d''4 ~ d''32( cis'' e'' dis'' fis'' e'' g'' fis'' a'' g'' b'' g'' fis'' e'' d'' cis'') |
  e''4( d''8) b'8(\cresc a' <a g'>) |
  % 40
  <d' fis'>4\p r4 r4 |
  d''4(\p b'8) r16. b'32( d''8. b'16) |
  e''8.(\fp fis''64 e'' d'' e'' g''8) r8 r4 |
  a'4( fis'8) r16. fis'32( a'8. fis'16) |
  b'16( b'') b''-. b''-. b''( ais'') ais''-. ais''-. ais''(\cresc e'') e''-. e''-. |
  % Keeps the slur off the natural of bar 45
  dis''16( a'') a''-. a''-. a''(\f gis'') gis''-. gis''-. gis''-\tweak details.accidental-collision #1000 ( g'') g''-. g''-. |
  g''16(\p fis'') fis''-. fis''-. fis''( e'') e''-. e''-. e''( dis'') dis''-. dis''-. |
  e''4 ~ e''8( dis''8\cresc) \after 8 \turn b'8.( cis''16 |
  d''8 cis''8) c''4(\f b'4) |
  % Keeps the slur off the natural of bar 49
  b'16(\p a') a'-. a'-. a'( g') g'-. g'-. g'-\tweak details.accidental-collision #1000 (\mf f') f'-. f'-. |
  % 50
  f'8(\p e'8) ~ \after 8 \turn e'8. fis'16 g'8 g'8 |
  g'8( fis'8) ~ \after 8 \turn fis'8. g'16 a'8 a'8 |
  % Turn clear of the beam
  a'8( g'8) ~ \after 8 -\tweak outside-staff-priority #50 \turn g'8.\cresc a'16 b'8 b'8 |
  b'8( a'4\f) a'8( b' c'') |
  d''4(\p b'8) r16. b'32( d''16. b'32 d''16. b'32) |
  c''8.( d''64 c'' b' c'' e''8) r16. e'32 d''16.( c''32) b'16.( a'32) |
  g'4 ~ g'8.(\cresc fis'16) e''8.( d''16) |
  c''4( ~ c''8. b'16) ais'16(\f b' c'' b') |
  % Keeps the slur off the natural of bar 58
  b'8.-\shape #'((0 . 0) (0 . 0.5) (0 . 1) (0 . 0.5)) ( f''16) f''4 r16 f''16(\p a'' f'') |
  dis''4( e''4) ~ e''16 e''(\f g'' e'') |
  % 60
  d''4\f ~ d''16 e''32( d'' c'' b' a' g') e''32( fis'' g'' fis'' a'' g'' fis'' e'' |
  d''16)\p b''-.( a''-. g''-. fis''-. f''-. e''-. dis''-.) e''32( fis'' g'' fis'' a'' g'' fis'' e'') |
  d''4 ~ d''16(\cresc cis'' c'' b') a'16(\f c''32 b' d'' c'' e'' d'') |
  d''8\sfp ~ d''32( b' c'' a' g'8) r8 r4 |
  c''4\p ~ c''8 c''4 c''8 ~ |
  c''8 a''8 ~ a''16( cis'' d'' cis'' d'' e'' f'' fis'') |
  g''8.( e''32 c''32) g'8 g'8 ~ g'16\cresc aes'-.( a'-. bes'-.) |
  b'8.\trill( a'32 b' c''8) c''8(\f d'' e'') |
  g'4\p ~ g'16( fis' b' a' g' fis' c'' b') |
  a'4 ~ a'16( g' c'' b' a' g' d'' c'') |
  % 70
  b'4 ~ b'16(\cresc a' d'' c'' b' a' e'' d'') |
  c''4 ~ c''16( b' e'' d'' c'' b' fis'' e'') |
  d''4\f ~ d''16( cis'' fis'' e'' d'' cis'' g'' fis'') |
  e''16( d'') d''-.\p d''-. cis''( d'') d''-. d''-. e''( d'') d''-. d''-. |
  d''32( fis'' a'' fis'' d''16) d''-. d''4 ~ d''8. d'''16 |
  e'''16(\sfp d''') d'''-. d'''-. cis'''( d''') d'''-. d'''-. e'''( d''') d'''-. d'''-. |
  d'''32( fis''' a''' fis''' d'''16) d'''-. d'''4 ~ d'''8. d'''16 |
  d'''16( g''') g'''-. g'''-. g'''( b'') b''-. b''-. b''(\cresc e''') e'''-. e'''-. |
  e'''16( a'') a''-. a''-. a''(\f c''') c'''-. c'''-. c'''( b'') b''-. b''-. |
  b''16(\p a'') a''-. a''-. a''( g'') g''-. g''-. g''( fis'') fis''-. fis''-. |
  % 80
  g''4\cresc ~ g''8( fis''8) ~ fis''32 e''( g'' fis'' a'' g'' fis'' e'') |
  d''4\f c''8.\trill( b'32 c'') b'4 ~ |
  b'16( a') a'8 ~ a'32\p b'( a' gis' a' b' c'' b' c'' d'' e'' d'' f'' e'' d'' c'') |
  c''16(\f b') b'8 ~ b'32\p c''( b' a' b' c'' d'' cis'' d'' e'' f'' e'' g'' f'' e'' d'') |
  d''16(\f c'') c''8 ~ c''32\p d''( c'' b' c'' d'' e'' dis'' e'' fis'' g'' fis'' g'' a'' bes'' a'') |
  bes''4\f ~ bes''32\p a''( bes'' a'' bes'' fis'' g'' a'' bes'' a'' bes'' a'' bes'' fis'' g'' a'') |
  b''8 ~ b''32(\cresc g'' fis'' c''') b''8 ~ b''32( g'' fis'' c''') b''32(\f g'' fis'' c''' b'' g'' fis'' c''') |
  b''16-.( b''-.\p c'''-. cis'''-.) d'''-.( fis''-. g''-. ais''-.) b''16-. e''32( dis'') fis''( e'') g''( fis'') |
  a''32( g'') g'( fis') a'(\cresc g') a'( gis') \afterGrace a'2\f\startTrillSpan { g'32(\stopTrillSpan a'32) } |
  g'4 r4 <c' g' e''>8\f r16 e''16 |
  % 90
  f''4( e''8) r16 e'16\p d''( c'' b' a') |
  g'4 ~ g'32 fis'( a' gis' b' a' c'' b' d'' c'' e'' dis'' fis'' e'' d'' c'') |
  a'8-.( ais'-. b'-.) r8 <c' g' e''>8\f r16 e''16 |
  g''8.( f''16 e''8) r8 e''8\p r16 e''16 |
  g''8.( fis''16) f''8\cresc f''4 f''8 ~ |
  % Keeps the slur off the natural of bar 95
  f''16-\shape #'((0 . 0) (0 . 1.25) (0 . 2.5) (0 . 1.25)) (\f f''') f'''-. f'''-. f'''( b'') b''-. b''-. d'''( f'') f''-. f''-. |
  dis''4(\p e''4) ~ e''32( fis'' e'' dis'' e'' g'' fis'' a'') |
  g''4 ~ g''32(\cresc a'' g'' fis'' g'' bes'' a'' c''') bes''8\f r16 bes''16 |
  b''16( g'''\p) g'''-. g'''-. g'''( b'') b''( d''') d'''( g'') g''( b'') |
  b''16(\cresc d'') d''( g'') g''( b') b'( d'') d''-.\f g'-. b'-. cis'-. |
  % 100
  d'4 ~ d'32 g'\p a' b' c'' d'' e'' fis'' g'' a'' b'' c''' d''' e''' fis''' g''' |
  \afterGrace a''2.\cresc\startTrillSpan { g''32(\stopTrillSpan a''32) } |
  g''4\f r4 a'16(\p c''32 b' d'' c'' e'' d'') |
  d''8( ~ d''32 b' c'' a' g'8) r8 b32( a c' b d' c' e' d') |
  d'8( ~ d'32 b c' a g8) r8 r4 |
  % Keeps the pp off the bar line
  d'''8(-\tweak extra-spacing-width #'(-0.5 . 0) \pp ~ d'''32 b'' c''' a'' g''8) r8 r4 |
}
