%% Mozart Cto Clarinette -II- - Basson 2

\relative c{
  \clef bass





  \Btime \Bkey \BstringTempo \tag #'midi {\BmidiTempo}
  R2.*8
  %
  %
  %
  %
  %
  %
  %
  d2.\f\tutti |
  a4 d r |
  d2. |
  a4 d r |
  a'2. ~ |
  a2( fis4) |
  a2( gis4) |
  a4 r r |
  R2.*8
  %
  %
  %
  %
  %
  %
  %
  R2.\tutti |
  r4 c!(\f b8 a) |
  g4.( fis8 e d) |
  cis! r d'4( cis!8 b) |
  a4.( g8 fis e) |
  d4 cis( d) |
  g, a a |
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
        \set fontSize = #-4 \transpose c c \relative c'
        {\afterGrace b2._(\trill {a32[^"Clar." b])} \unset fontSize}
      } \\ {R2._"(21)"}
    >>
    \tag #'score {R2.}
  >> |
  \mark #12 cis'2.\f ~ |																%%%% L
  cis8 r r4 r |
  b2.\f ~ |
  b8 r r4 r |
  cis2.\f ~ |
  cis4 r r^\markup {\center-column {(Cad.) \musicglyph #"scripts.ufermata"}}
  R2.*15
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
        \set fontSize = #-4 \transpose c c \relative c'
        {d8^"V.II" b'( a g fis e) \unset fontSize}
      } \\ {R2._"(16)"}
    >>
    \tag #'score {R2.}
  >> |
  d4.(\f\tutti cis8 b a) |
  g r c4( b8 a) |
  g( b e d cis! b) |
  a r d4( cis8 b) |
  a( fis4) e'8( d cis) |
  b4( bes a) |
  g( a a,) |
  \mark #13 d r r\solo |															%%%% M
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
  fis2.\pp ~ |
  fis4 r r \bar "|."
}
