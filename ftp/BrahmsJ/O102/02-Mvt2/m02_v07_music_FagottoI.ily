%  work         : Double Concerto Op102
%  typesetter   : Sébastien MANEN
%  date         : Thursday 20 April 2023, 19:50
%###############################################################################
%#                          M U S I C   S E C T I O N                          #
%###############################################################################
musicFagottoIMvtII = \relative c {
  \clef bass
  \key d \major
  %	\transposition a
  % Bars 1 to 5
  \ni \mmrPos #-2 R2._\fermata \no
  << {e4( a2)\fermata} {s8\p\< s s s\> s s\!} >>
  R2.*4^\solo
  % Bars 6 to 10

  a,8(_\pdolce d e a fis d)
  d'([\< b])\! b(\> g)\! a4
  a,8( d e fis d b)
  d'([\< b])\! b(\> d,)\! cis4
  % Bars 11 to 15
  R2.*6
  % Bars 16 to 20

  \ni \mmrPos #-6 R2.
  \mmrPos #-6 R \no
  r4 r8 fis(\p^\solo a b)
  c( a fis dis e g)
  % Bars 21 to 25
  a([\p fis]) g([ e]) fis( b)
  c( a fis dis e g)
  g'([ e]) e([ g,)] g( a)
  R2.*6
  % Bars 26 to 30




  r4 r a,4(_\pdolce^\tutti~ \mark \default \bar "||" \key f \major
  % Bars 31 to 35
  a bes c
  bes a) d(
  e f g
  f c) c\((
  f) g\< f\!
  % Bars 36 to 40
  e\> d\)\! e(
  d g g,
  c2) r4
  R2.*8
  % Bars 41 to 45

  % Bars 46 to 50

  \ni \clef treble \mmrPos #4 R2.
  \mmrPos #4 R
  \mmrPos #4 R \no
  \voiceOne r4 r \oneVoice \clef bass a'(~_\psempre \markWhiteout \mark \default
  % Bars 51 to 55
  a bes c
  bes a) r
  r r \clef tenor d(
  e f g
  f c) r
  % Bars 56 to 60
  r r \clef bass f,,(
  bes2.)~
  bes2 r4
  r r a'(
  bes a g
  % Bars 61 to 65
  c,2) r4
  R2.
  r4 r \clef tenor f'(~\pp
  f^\tutti ges aes
  ges f) r
  % Bars 66 to 70
  r r \clef bass cis\pp~ \bar "||" \key d \major
  cis2._\crescmarkup~
  cis2 a4(_\mfcresc~
  a g a
  g fis) b(~
  % Bars 71 to 75
  b^\solo cis d)
  e2( d4)
  \hairpinShorten #'(-0.3 . -0.5) cis4.\f\> r8\! r4
  R2.*5
  % Bars 76 to 80



  r4 r d8(\mf a)
  b( d) d( e) fis4
  % Bars 81 to 85
  r r b,8( d)
  fis([ e)] e( d) cis4
  a,8(\p d e\< a d e\!
  a\> fis d a fis a)\!
  d[( b]) d( e) fis4
  % Bars 86 to 90
  \shape #'((0 . -2)(0 . 1)(0 . 1)(0 . -0.5)) Slur a,,8( d e fis\< ais cis\!
  fis\> dis b fis d' fis\!)
  fis([ e]) e( d) cis4
  c2(\mf\> b4)\!
  a8( fis) g( e) fis( b)
  % Bars 91 to 95
  c2(\> b4)\!
  bes8( g) g( e') e( a,)
  R2.*4
  % Bars 96 to 100

  \ni \mmrPos #-6 R2.
  \mmrPos #-6 R
  \mmrPos #-4 R \mark \default \no
  fis4(\pp g a
  % Bars 101 to 105
  g fis) g(
  cis, d e
  d cis) d'(
  c2.)_\dimmarkup~
  c4 fis,8( a d, g)~
  % Bars 106 to 110
  g4. r8 r4
  R2.*5
  % Bars 111 to 115

  r4 e'(-\tweak X-offset #0 \fdimD\> g
  fis e cis)~
  cis\p( d) r
  R2.*3
  % Bars 116 to 118


  a2.\p\fermata \bar "|."
}
