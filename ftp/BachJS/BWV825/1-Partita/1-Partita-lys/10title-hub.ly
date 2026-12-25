% This is the file to bring together all 6 movements of Partita #1.
% With heading, so they stand by themselves.
% Engraved by LilyPond, edited by Carl M. Bolstad on 9/05/2004.
% Updated to version 2.4.2 on 2/21/2005.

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
  lastupdated = "2005-02-21"
  opus = "BWV 825"
  publishDate = "2006-08-21"
  mutopiaId = "474"
}


% Now just pull in the first movement's hub file:

\include "10hub.ly"
