\version "2.8.0"

\header{
  title="Die Kunst der Fuge"
  subtitle="Contrapunctus XVIII a 4"
  opus="BWV 1080"
  composer="Johann Sebastian BACH (1685 - 1750)"

  mutopiatitle = "Die Kunst der Fuge, Contrapunctus XVIII a 4 (rectus, inversus)"
  mutopiacomposer = "BachJS"
  mutopiainstrument = "String Ensemble"
  date = "?-1750"
  source = "Breitkopf & Härtel, 1885"
  style = "Baroque"
  license = "CC0-1.0"
  mutopiamaintainer = "GossartA"
  maintainerEmail = "arnaud.gossart@tiscali.fr"
  maintainerWeb = "http://arnaud.gossart.chez-alice.fr/"
  lastupdated = "2006-05-08"

  publishDate = "2006-05-08"
  mutopiaId = "764"
}


#(set-global-staff-size 16)
%#(set-default-paper-size "a4")
%#(set-default-paper-size "letter")

\paper{
  ragged-bottom=##t
}

% File with voices definitions %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\include "contrapunctusXVIII.ly"

% Score %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\score{
  <<
    \keepWithTag #'rectus \music
    \keepWithTag #'inversus \music
  >>
  \layout{}
}
