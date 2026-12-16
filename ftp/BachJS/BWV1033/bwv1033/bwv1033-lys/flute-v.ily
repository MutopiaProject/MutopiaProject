\version "2.26.0"

fluteV = {
  \time 3/4
  \tempo "Menuetto II"
  \repeat volta 2 {
    e''8 f'' e'' d'' c'' b' | % 1
    a'8 b' b'4.\trill a'16 b' | % 2
    c''8 d'' b' c'' d'' b' | % 3
    c''8 b' a' b' c'' d'' | % 4
    e''8 d'' f''( e'') d''( c'') | % 5
    g''8 f'' a''( g'') f''( e'') | % 6
    d''8 c'' e'' d'' c'' b' | % 7
  }
  \alternative {
    { c''2. | } % 8
    { c''2. | } % 9
  }
  \repeat volta 2 {
    g'8( c'' d'' e'' d'' c'') | % 10
    d''8 b' a' g' a' b' | % 11
    c''8( e'' d'' c'' b' a') | % 12
    b'8 a' c'' b' a' g' | % 13
    e''8( g'' e'' dis'' e'' g'') | % 14
    c'''8 b'' a'' gis'' a'' c''' | % 15
    b''8 e'' a'' g'' fis'' g'' | % 16
    e''2.~ | % 17
    e''8 g'' e'' cis'' a' cis'' | % 18
    d''8 f'' d'' c'' a' c'' | % 19
    d''8 f'' d'' b' g' b' | % 20
    c''8 e'' c'' b' g' b' | % 21
    c''8 e'' c'' a' f' a' | % 22
    b'8 c'' d'' f'' e'' d'' | % 23
    c''8 b' d'' c'' b' a' | % 24
    gis'8 a' b' c'' d'' b' | % 25
    c''4 a''2 | % 26
    b'4 gis''8 a'' b''4 | % 27
    e''8 a' c'' b' a' gis' | % 28
    a'2. | % 29
  }
  \jump "Menuetto I da capo"
}
