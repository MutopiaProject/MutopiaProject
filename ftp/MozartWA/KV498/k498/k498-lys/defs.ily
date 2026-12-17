\version "2.16.0"

\header {
  title = "Trio in E-flat Major"
  subtitle = "(Kegelstatt Trio)"
  subsubtitle = "for Clarinet, Viola and Piano"
  composer = "W.A. Mozart (1756-1791)"
  opus = "KV.498"

  mutopiatitle = "Trio in E-flat Major KV. 498"
  mutopiacomposer = "MozartWA"
  mutopiaopus = "KV 498"
  mutopiainstrument = "Clarinet (or Violin), Viola and Piano (also Piano solo)"
  date = "1786"
  source = "Breitkopf und Haertel (1879)"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Maurizio Tomasi"
  maintainerEmail = "zio_tom78@hotmail.com"
  moreInfo = "<p>A violin transposition of the clarinet part is included.</p>"

  publishDate = "2014-03-28"
  mutopiaId = "250"
}

% Some useful macros

tupletNum = \revert TupletNumber #'stencil

noTupletNum = \override TupletNumber
#'stencil = ##f

tupletBracket = \override TupletBracket
#'bracket-visibility = ##t

noTupletBracket = \override TupletBracket
#'bracket-visibility = ##f

smallNatural=\markup {\tiny \natural}

markingsI =  {
  \tempo "Andante."
}

markingsII =  {
  \tempo "Menuetto."
  | s2.*41
  \tempo "Trio."
}

markingsIII =  {
  \tempo "Rondo. Allegretto."
}
