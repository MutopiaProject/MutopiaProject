\version "2.26.0"      %Méhul - Symphonie 1 solm %Hautbois2 - 3ème mvt

\relative c''{
  \clef treble




  \Ctime \CAkey \CstringTempo
  \partial 4 r4
  R2. * 15


  r4 r \bar "||" r


  R2. * 23


  r4 r8 \bar "|." \CBkey  \break \CBstringTempo r8 r4				%%% Trio
  R2. * 5
  %
  %
  %
  %
  r4 e2\mf ~
  e4 r r
  R2. * 7
  %
  %
  %
  %
  %
  %
  r4 c\f a
  b4. \bar ":..:" r8 r4
  R2. * 22	%% +2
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
  %
  %
  <<
    \tag #'partie <<
      {
        \set fontSize = #-4 \transpose c c \relative c'''
        {r4 r8 g^"Oboe 1" fis e | d fis a r r4 | \unset fontSize}
      } \\ {R2.*2 }
    >>
    \tag #'score {R2.*2}
  >>
  fis4\ff r r
  fis r r
  fis\mf r r
  fis\p r r
  R2. * 4
  %
  %
  %
  b4\f r r
  b r r
  b d\ff a
  b r \bar ":|." \CAkey r
  R2. * 15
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
  r4 r \bar "||" r
  R2. * 23	%% +1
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
  %
  %
  %
  <<
    \tag #'partie <<
      {
        \set fontSize = #-4 \transpose c c \relative c''
        {r4 r <ees g>^"Clar." | <ees g>2 \unset fontSize}
      } \\ {R2. | r2 }
    >>
    \tag #'score {R2. | r2}
  >>
  g'4
  g2-> g4
  g2-> ees4
  ees2.-> ~
  ees ~
  ees ~
  ees ~
  ees2 ees4
  ees ees ees
  ees2 d4
  c bes a
  bes r r
  r r g'
  g2-> g4
  g2-> ees4
  ees2.-> ~
  ees ~
  ees ~
  ees ~
  ees2 ees4
  ees ees ees
  ees2 d4
  c bes a
  bes r r
  R2. * 2
  %
  r4 r\mf a(\>
  c bes)\! r
  R2. * 2
  %
  r4 r a(\>
  c bes)\! b(\>
  c bes!)\! r
  r r b(\>
  c bes!)\! r
  r r b(\p
  c\< b c
  b c)\! b\f
  c bes! a
  bes r r
  R2. * 3
  %
  %
  r4 d\f g
  d g d
  g d g
  d g d
  g r r
  R2. * 2
  %
  d4\ff g d
  g r r \bar "|."
}
