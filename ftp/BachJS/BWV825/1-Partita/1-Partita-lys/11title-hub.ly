% title-hub11.ly
% This is the file to add the header to the first movement of Partita #1.
% Engraved by LilyPond, edited by Carl M. Bolstad on 4/18/2004.
% Updated to version 2.4.1 from 2.2.5 on 1/29/2005.

\version "2.7.40"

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
  lastupdated = "2004-08-30"
  opus = "BWV 825"
  publishDate = "2006-08-21"
  mutopiaId = "474"
}


% Now just pull in the files for the first movement by reference:

% First movement, the Praeludium:

\include "11hub.ly"
