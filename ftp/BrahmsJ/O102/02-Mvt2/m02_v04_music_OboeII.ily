%  work         : Double Concerto Op102
%  typesetter   : Sébastien MANEN
%  date         : Thursday 20 April 2023, 19:50
%###############################################################################
%#                          M U S I C   S E C T I O N                          #
%###############################################################################
musicOboeIIMvtII = \relative c'' {
  \clef treble
  \key d \major
  %	\transposition a
  % Bars 1 to 5
  \ni \mmrPos #4 R2.\fermata
  \mmrPos #4 R2.\fermata \no
  R2.*27^\solo
  % Bars 6 to 10

  % Bars 11 to 15

  % Bars 16 to 20

  % Bars 21 to 25

  % Bars 26 to 30




  \ni \mmrPos #-4 R2.^\tutti \bar "||" \markWhiteout \mark \default \key f \major
  % Bars 31 to 35
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  % Bars 36 to 40
  r4 r c(_\pdolce
  a g f
  d e) r^\solo
  R2.*11
  % Bars 41 to 45

  % Bars 46 to 50




  \ni \mmrPos #-4 R2. \markWhiteout \mark \default
  % Bars 51 to 55
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  % Bars 56 to 60
  r4 r a(
  bes\< a g\!
  f\> e)\! r
  R2.*5

  % Bars 61 to 65



  R2.*2^\tutti

  % Bars 66 to 70
  \ni \mmrPos #4 R2. \bar "||" \key d \major
  \mmrPos #4 R2. \no
  \voiceOne r4 r \oneVoice a(~_\mfcresc
  a e' fis
  e d) g(~
  % Bars 71 to 75
  g^\solo cis, d)
  e2( d4)
  cis4.\f\> r8\! r4
  R2.*26
  % Bars 76 to 80

  % Bars 81 to 85

  % Bars 86 to 90

  % Bars 91 to 95

  % Bars 96 to 100



  \mark \default
  R2.*11
  % Bars 101 to 105

  % Bars 106 to 110

  % Bars 111 to 115
  \ni \mmrPos #-2 R2.
  \mmrPos #-2 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  \mmrPos #-4 R
  % Bars 116 to 118
  \mmrPos #-4 R
  \mmrPos #-4 R \no
  d2.\fermata\p \bar "|."
}
