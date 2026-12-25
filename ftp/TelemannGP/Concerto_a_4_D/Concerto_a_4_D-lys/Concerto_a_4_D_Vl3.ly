\version "2.18.2"
\language "deutsch"
\include "Concerto_a_4_D.ly"

\paper {
  ragged-last-bottom = ##f
  ragged-right = ##f
}

\header {
  title = "Concerto à 4 Violini Concertati"
  subtitle = "Violin III"
  composer = "Georg Philipp Telemann"
  mutopiatitle = "Concerto in D major for four violins"
  mutopiacomposer = "TelemannGP"
  mutopiaopus = "TWV 40:202"
  mutopiainstrument = "Violin"
  source = "Manuscript"
  style = "Baroque"
  license = "CC-BY-SA-4.0"
  mutopiamaintainer = "MetzgerU"
  maintainerEmail = "urs@ursmetzger.de"

  publishDate = "2016-05-18"
  mutopiaId = "2118"
}

\score {
  \header {
    opus = "TWV 40:202"
    piece = \markup { \bold \huge "Adagio" }
  }
  \adagioViolinIII
  \layout {
    indent = 6
  }
}

\score {
  \header {
    piece = \markup { \bold \huge "Allegro" }
  }
  \allegroViolinIII
  \layout {
    indent = 6
  }
}

\pageBreak

\score {
  \header {
    piece = \markup { \bold \huge "Grave" }
  }
  \graveViolinIII
  \layout {
    indent = 6
  }
}

\score {
  \header {
    piece = \markup { \bold \huge "Allegro" }
  }
  \allegroIIViolinIII
  \layout {
    indent = 6
  }
}
