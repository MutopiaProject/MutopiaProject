\version "2.26.0"

fluteIV = {
  \time 3/4
  \tempo "Menuetto I"
  \repeat volta 2 {
    e''4.( f''8) f''8.(\trill e''32 f'') | % 1
    g''2 a''4 | % 2
    g''4 f''8 e'' f'' d'' | % 3
    e''8 f'' e'' d'' c''4 | % 4
    g'4 c'' e'' | % 5
    a'4 \appoggiatura b'8 c''2 | % 6
    b'4 d''8( b') c''( a') | % 7
    \appoggiatura a'8 g'2. | % 8
  }
  \repeat volta 2 {
    b'2 c''8.\trill b'32 c'' | % 9
    d''8 e'' f''2 | % 10
    e''8 f''16 e'' d''8 e''16 d'' c''8 d''16 c'' | % 11
    b'8 g' a' b' c'' d'' | % 12
    e''4. f''8 f''8.\trill e''32 f'' | % 13
    g''4 a'' f'' | % 14
    g''8 c'' e''( d'') c''( b') | % 15
    c''2. | % 16
  }
}
