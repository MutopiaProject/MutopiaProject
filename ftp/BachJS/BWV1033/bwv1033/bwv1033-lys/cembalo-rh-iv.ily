\version "2.26.0"

cembaloRightIV = {
  \time 3/4
  \repeat volta 2 {
    e''8 c'' b' c'' f'' c'' | % 1
    g''8 c'' b' c'' a'' c'' | % 2
    g''8 c'' f'' e'' d'' f'' | % 3
    e''8 d'' c'' b' c'' g' | % 4
    e'8 g' c'' e'' a' c'' | % 5
    d''8 a' d' c'' b' a' | % 6
    b'8 d'' g'' b' c'' a' | % 7
    \appoggiatura a'8 g'2. | % 8
  }
  \repeat volta 2 {
    << { b'4. c''8 c''4 } \\ { r4 g'2 } >> | % 9
    << { d''8 e'' f''2 } \\ { g'4 r8 d'' b' g' } >> | % 10
    << { e''4 d'' c'' } \\ { g'4 f' e' } >> | % 11
    << { b'8 g' a' b' c'' d'' } \\ { d'8 s s2 } >> | % 12
    e''8 c'' b' c'' f'' c'' | % 13
    g''8 c'' a'' c'' f'' c'' | % 14
    g''8 c'' e'' d'' c'' b' | % 15
    << { c''2. } \\ { r8 g' e'2 } >> | % 16
  }
}
