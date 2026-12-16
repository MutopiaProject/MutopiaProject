\version "2.26.0"

fluteIII = {
  \time 4/4
  \tempo "Adagio"
  e''4 a''2 gis''8 a''16 b'' | % 1
  e''16 a'' gis'' a'' \appoggiatura e''8 d''8.\trill c''32 d'' c''8 a' f''4~ | % 2
  f''16 g'32( a' b' c'' d''16) e''8 c'' a' f''16 d'' c''8\trill b'16 c'' | % 3
  c''4 c'''2 b''8 c'''16 d''' | % 4
  % Trill clear of the flag of the appoggiatura
  g''16 c''' b'' c''' \appoggiatura g''8 f''8.-\tweak outside-staff-priority #50 \trill e''32 f'' e''4~ e''16 fis'' g'' a'' | % 5
  d''4~ d''16 g'' fis'' g'' c''2~ | % 6
  c''8 b'16 a' b' d'' e'' f'' g''( e'' cis'' d'') d''4~ | % 7
  d''32 cis'' d'' cis'' d''16 e'' cis''8. d''16 d''4 d'''~ | % 8
  d'''16 e''32 fis'' gis'' a'' b''16 c'''4~ c'''16 d'' c'' d'' b''4~ | % 9
  b''16 d''32 c'' b' c'' e''16 a''2 gis''8 a''16 b'' | % 10
  e''16 a'' gis'' a'' \appoggiatura e''8 d''8.\trill c''32 d'' c''8 a' f''4~ | % 11
  f''16 g'32 a' b' c'' d''16 e''4~ e''16 gis'' a'' f'' \appoggiatura e''8 d''4~ | % 12
  d''16 gis'' a'' b'' c'' e'' a'' dis' e' d''32( c'' b' c'' a''16) b'8. a'16 | % 13
  a'1\fermata | % 14
  \fine
}
