\version "2.7.40"
% This is the file to add the header to the third movement of Partita #1.
% Engraved by LilyPond, edited by Carl M. Bolstad on 10/3/2004.


\header {
  title = "Partita I"
  subtitle = "Clavierubung part I"
  composer = "J. S. Bach"
  mutopiatitle = "Six Partitas (Clavierubung part I): No. 1"
  mutopiacomposer = "BachJS"
  mutopiaopus = "BWV 825"
  mutopiainstrument = "Harpsichord, Piano, Clavichord"
  date = "1731"
  source = "Bach-Gesellschaft"
  style = "Baroque"
  license = "CC0-1.0"
  mutopiamaintainer = "BolstadCM"
  maintainerEmail = "ordinaryguy AT  zipcon. DOT net"
  maintainerWeb = " "
  lastupdated = "2004-10-03"
  opus = "BWV 825"
  publishDate = "2006-08-21"
  mutopiaId = "474"
}


% Now just pull in the files for the third movement by reference:

% Third movement, the Allemande:

\include "13hub.ly"
