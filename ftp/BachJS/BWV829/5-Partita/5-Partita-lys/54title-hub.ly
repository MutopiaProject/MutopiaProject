% This is the file to bring together just the fourth movement of Partita #5.
% Engraved by LilyPond, edited by Carl M. Bolstad on 4/18/2004.

\version "2.7.40"

\header {
  title = "Partita V"
  subtitle = "Clavierubung part I"
  composer = "J. S. Bach"
  mutopiatitle = "Six Partitas (Clavierubung part I): No. 5"
  mutopiacomposer = "BachJS"
  mutopiaopus = "BWV 829"
  mutopiainstrument = "Harpsichord, Piano, Clavichord"
  date = "1731"
  source = "Bach-Gesellschaft"
  style = "Baroque"
  license = "CC0-1.0"
  mutopiamaintainer = "BolstadCM"
  maintainerEmail = "ordinaryguy AT  zipcon. DOT net"
  maintainerWeb = " "
  lastupdated = "2004-04-25"
  opus = "BWV 829"
  publishDate = "2006-08-21"
  mutopiaId = "421"
}


% Now just pull in the file for the fourth movement by reference:

% Fourth movement, the Sarabande:

\include "54hub.ly"
