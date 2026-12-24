% This is the file to bring together all 6 movements of Partita #2.
% and print them with headers, so they stand on their own.
% Engraved by LilyPond, edited by Carl M. Bolstad on 8/7/2006.

\version "2.8.4"

\header {
  title = "Partita II"
  subtitle = "Clavierubung part I"
  composer = "J. S. Bach"
  mutopiatitle = "Six Partitas (Clavierubung part I): No. 2"
  mutopiacomposer = "BachJS"
  mutopiaopus = "BWV 826"
  mutopiainstrument = "Harpsichord, Piano, Clavichord"
  date = "1731"
  source = "Bach-Gesellschaft"
  style = "Baroque"
  license = "CC0-1.0"
  mutopiamaintainer = "BolstadCM"
  maintainerEmail = "ordinaryguy AT  zipcon. DOT net"
  maintainerWeb = " "
  lastupdated = "2006-08-07"
  opus = "BWV 826"
  publishDate = "2006-08-21"
  mutopiaId = "602"
}


% Now just pull in the files for the different movements by reference:

\include "21hub.ly"
\include "22hub.ly"
%\include "3/hub.ly"
%\include "4/hub.ly"
%\include "5/hub.ly"
%\include "6/hub.ly"
