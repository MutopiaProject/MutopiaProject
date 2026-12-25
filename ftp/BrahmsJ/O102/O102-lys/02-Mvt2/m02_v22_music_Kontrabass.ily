%  work         : Double Concerto Op102
%  typesetter   : Sébastien MANEN
%  date         : Thursday 20 April 2023, 19:50
%###############################################################################
%#                          M U S I C   S E C T I O N                          #
%###############################################################################
musicKontrabassMvtII = \relative c' {
  \clef bass
  \key d \major
  %	\transposition a
  % Bars 1 to 5
  \ni \mmrPos #-4 R2._\fermata
  \mmrPos #-4 R2._\fermata
  \mmrPos #-4 R2. \no
  g4(_\pocofmadolce g, d')
  R2.
  % Bars 6 to 10
  e4( e, a)
  R2.
  g'4(\p g, d')
  R2.
  e4( e, a)
  % Bars 11 to 15
  R2.
  b4(_\pocofmadolce b b)
  R2.
  c4(\< c\> cis)\!
  d(\p d\< d)
  % Bars 16 to 20
  g, g' a(~\!
  a8\> d) fis,4 a(~\!
  a8_\pdim d) fis,4 a4(~
  a d,8) r r4
  R2.
  % Bars 21 to 25
  b4(_\moltop b b)
  R2.
  c4(\< c\> cis)\!
  d( d d)\<
  cis d dis
  % Bars 26 to 30
  e fis c\!
  b\mf g a(~\dimD\>
  a8 d) fis,4 a4(~\!
  a8\pp d) fis,4 a4(~
  a d8) r r4 \bar "||" \key f \major \mark \default
  % Bars 31 to 35
  f,!4^\pizz^\tutti r r
  R2.*3


  f4 r r
  % Bars 36 to 40
  R2.
  r4 r g'(\p^\arco
  c,2) r4^\solo
  R2.*10
  % Bars 41 to 45

  % Bars 46 to 50



  \ni \mmrPos #4 R2.
  \mmrPos #4 R \mark \default
  % Bars 51 to 55
  << \mmrPos #-7 R2. {s4 \clef treble s s} >> \no
  r4 r \clef bass f, -\tweak X-offset #-7.3 -\tweak Y-offset #-5 _\pocof\>~
  f2\p r4
  R2.
  r4 r f4 -\tweak X-offset #-3.7 -\tweak Y-offset #-5 _\pf\>~
  % Bars 56 to 60
  f2\p r4
  R2.
  r4 r bes -\tweak X-offset #-3.7 -\tweak Y-offset #-3 _\pf\>~
  bes2\p r4
  R2.
  % Bars 61 to 65
  r4 r f4\p~
  \after 4 _\dimmarkup f2.~
  f2.
  des'4^\pizz^\tutti r r
  R2.*2
  % Bars 66 to 70
  \bar "||" \key d \major
  fis,4 r r
  R2.
  a'4\f d r
  r r d,_\mfcresc-\offset X-offset -1.5 ^\arco~
  % Bars 71 to 75
  d2^\solo d4(~
  d cis b
  a) r r
  R2.*5
  % Bars 76 to 80



  r4 a^\pizz\mf d
  g g, d'
  % Bars 81 to 85
  r a d
  e e, a
  R2.
  r4 r d\pp
  g, g' d
  % Bars 86 to 90
  R2.
  r4 r d
  e e, a
  R2.
  b4\mf b' r
  % Bars 91 to 95
  R2.
  c,4 c' cis,\p^\arco
  d2 d4\<
  cis d dis
  e fis c\!
  % Bars 96 to 100
  b\mf g a(~
  a8\> d) fis,4 a4(~\!
  a8 d) fis,4\pp a(~
  a d8) r r4 \mark \default
  R2.*3
  % Bars 101 to 105


  r4 r d(\p
  e f ees
  d c_\dimmarkup b
  % Bars 106 to 110
  d c bes
  a2) aes4(
  g2.)~
  g
  a2\p\< a4(
  % Bars 111 to 115
  g) fis( f)\!
  e8[\f^\pizz e'] a, a' r4
  R2.
  a,4\p d r
  r d r
  % Bars 116 to 118
  d r r
  d r r
  d r r\fermata \bar "|."
}
