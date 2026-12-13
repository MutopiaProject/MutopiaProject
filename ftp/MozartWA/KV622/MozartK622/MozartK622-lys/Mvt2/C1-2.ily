%% Mozart Cto Clarinette -II- - Cor 1

\relative c''{
  \clef treble





  \Btime \BstringTempo \tag #'midi {\BmidiTempo}
  R2.*8
  %
  %
  %
  %
  %
  %
  %
  g4(\f\tutti c4. e8) |
  e( d) c4 r |
  g4.( c8 e g) |
  g( f) e4 r |
  d2( e4) |
  d2( e4) |
  d2. ~ |
  d4 r r |
  R2.*8
  %
  %
  %
  %
  %
  %
  %
  c2.\f\tutti ~ |
  c4 r r |
  R2.*2
  %
  g'4.( f8 e f) |
  e( c d4 c) |
  r e d |
  c r r |
  R2.*12\solo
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
  g2.\p ~
  g ~
  g ~
  g
  R2.*5
  %
  %
  %
  %
  \mark #12 g2.\f ~ |																%%%% L
  g8 r r4 r |
  d'2.\f ~ |
  d8 r r4 r |
  g,2.\f ~ |
  g4 r r^\markup {\center-column {(Cad.) \musicglyph #"scripts.ufermata"}}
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
      {R2.^"(16)"} \\ {
        \set fontSize = #-4 \transpose c c \relative c'
        {d8_"V.II" b'( a g fis e) \unset fontSize}
      }
    >>
    \tag #'score {R2.}
  >> |
  c2\f\tutti r4 |
  R2.\un
  d2 r4 |
  R2.\un
  g2. |
  c,2 g4 |
  r e' d |
  \mark #13 c r r\solo |															%%%% M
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
  c2.\pp ~ |
  c4 r r \bar "|."
}
