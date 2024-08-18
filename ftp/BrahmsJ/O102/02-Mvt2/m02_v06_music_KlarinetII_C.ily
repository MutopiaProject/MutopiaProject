%  work         : Double Concerto Op102
%  typesetter   : Sébastien MANEN
%  date         : Thursday 20 April 2023, 19:50
%###############################################################################
%#                          M U S I C   S E C T I O N                          #
%###############################################################################
musicKlarinetIIMvtII = \relative c''' {
  \clef treble
  \key f \major
  \transposition a
  % Bars 1 to 5
  R2.\fermata
  << {g4 c,2} {\hairpinShorten #'(-0.9 . 0.9) s8-\offset X-offset #-1 \p\< s s \hairpinShorten #'(-0.5 . 0) s\> s s\!} >>
  R2.*5
  % Bars 6 to 10


  d8[(\p\< bes)\!] bes([\> g)]\! a4
  R2.
  a8[(\< f)]\! f[(\> d)]\! c4
  % Bars 11 to 15
  R2.*19
  % Bars 16 to 20

  % Bars 21 to 25

  % Bars 26 to 30




  r4 r aes'(~ \bar "||" \key aes \major \mark \default
  % Bars 31 to 35
  aes bes c
  bes aes) des
  bes c des
  c2 ees,4(
  \voiceOne aes) g\< f\!
  % Bars 36 to 40
  ees\> d\! ees_(_~
  ees e f
  \voiceTwo aes g) r4
  R2.
  R
  % Bars 41 to 45
  R
  R
  bes4.\p\< bes8( c) bes~\!
  bes bes4\>  bes8( aes) aes~
  aes8\! r r4 r
  % Bars 46 to 50
  R2.*4



  r4 r aes(~ \mark \default
  % Bars 51 to 55
  aes bes c
  bes aes) r
  r r des
  bes c des
  c2 r4
  % Bars 56 to 60
  R2.*3


  r4 r aes(
  des a bes~
  % Bars 61 to 65
  bes aes!) r
  R2.*5
  % Bars 66 to 70
  \bar "||" \key f \major
  R2.
  r4 r a(~
  a g a
  g f) r
  % Bars 71 to 75
  R2.*2

  bes4. r8 r4
  R2.*9
  % Bars 76 to 80

  % Bars 81 to 85


  R2.
  R
  R
  % Bars 86 to 90
  R
  R
  R2.*12
  % Bars 91 to 95

  % Bars 96 to 100



  \mark \default
  f4(\pp g a
  % Bars 101 to 105
  g f) d(
  e! f g
  f e) r
  R2.
  R
  % Bars 106 to 110
  R
  R2.*4



  % Bars 111 to 115
  R2.
  R
  R
  R
  R2.*3
  % Bars 116 to 118


  c'2.\p\fermata \bar "|."
}
