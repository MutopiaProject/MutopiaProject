%  work         : Double Concerto Op102
%  typesetter   : Sébastien MANEN
%  date         : Thursday 20 April 2023, 19:50
%###############################################################################
%#                          M U S I C   S E C T I O N                          #
%###############################################################################
musicOboeIMvtII = \relative c''' {
  \clef treble
  \key d \major
  %	\transposition a
  % Bars 1 to 5
  R2.\fermata
  R2.\fermata
  R2.*28
  % Bars 6 to 10

  % Bars 11 to 15

  % Bars 16 to 20

  % Bars 21 to 25

  % Bars 26 to 30




  \bar "||" \mark \default \key f \major
  % Bars 31 to 35
  R2.*3


  \partCombineApart r4 r a4_\pdolce(~
  a\< g f\>
  % Bars 36 to 40
  e d )\! g(
  \oneVoice f e \voiceOne d
  b c) \partCombineAutomatic r
  R2.*12
  % Bars 41 to 45

  % Bars 46 to 50




  \mark \default
  % Bars 51 to 55
  R2.*5
  % Bars 56 to 60
  r4 r cis(
  d\< c! bes\!
  a\> g)\! r
  \partCombineSoloI r r \aIIXoffset -3 a'(
  bes a g
  % Bars 61 to 65
  e f) r \partCombineAutomatic
  R2.*5
  % Bars 66 to 70
  \bar "||" \key d \major
  R2.
  r4 r \stemOffset #-2 fis(~_\mfcresc
  \stemOffset #-2 fis g a
  g fis) b(~
  % Bars 71 to 75
  b e, fis)
  g2( fis4)
  g4.\f\> r8\! r4
  R2.*26
  % Bars 76 to 80

  % Bars 81 to 85

  % Bars 86 to 90

  % Bars 91 to 95

  % Bars 96 to 100



  \mark \default
  R2.*18
  % Bars 101 to 105

  % Bars 106 to 110

  % Bars 111 to 115

  % Bars 116 to 118


  \dynEO #'(0.7 . 1.5) fis2.\fermata\p \bar "|."
}
