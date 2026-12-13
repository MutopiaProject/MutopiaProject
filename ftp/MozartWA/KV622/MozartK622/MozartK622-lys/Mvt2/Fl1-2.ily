%% Mozart Cto Clarinette -II- - Flûte 1

\relative c''{
  \clef treble





  \Btime \Bkey \BstringTempo \tag #'midi {\BmidiTempo}
  R2.*8
  %
  %
  %
  %
  %
  %
  %
  a'2.\f\tutti ~ |
  a |
  a4.( d8 fis, a) |
  a( g) fis4 r |
  e2( fis4) |
  e4( a8) cis( b fis') |
  a,2 \grace cis32 b8.( a16) |
  a4 r r |
  R2.*8
  %
  %
  %
  %
  %
  %
  %
  R2.\tutti  |
  b4.(\f a8 g fis) |
  e4 r r |
  cis'4.( b8 a gis) |
  fis4 r r |
  r g!4.( fis8) |
  e16( b' g e) d4 \grace fis32 e8.( d16) |
  d4 r r |
  R2.*20
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  <<
    \tag #'partie <<
      {
        \set fontSize = #-4 \transpose c c \relative c''
        {\afterGrace b2._(\trill {a32[^"Clar." b])} \unset fontSize}
      } \\ {R2._"(21)"}
    >>
    \tag #'score {R2.}
  >> |
  \mark #12 a'2.\f ~ |																%%%% L
  a8 r r4 r |
  d2.\f ~ |
  d8 r r4 r |
  cis2.\f ~ |
  cis4 r r^\markup {\center-column {(Cad.) \musicglyph #"scripts.ufermata"}}
  R2.*16
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  R2.\tutti |
  b4.(\f a8 g fis) |
  e4 r r |
  cis'4.( b8 a gis) |
  fis4 r r |
  r d( dis) |
  e16( b' g e) d4 \grace fis32 e8.( d16) |
  \mark #13 d4 r r\solo |															%%%% M
  R2.*13
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  %
  d'2.\pp ~ |
  d4 r r \bar "|."
}
