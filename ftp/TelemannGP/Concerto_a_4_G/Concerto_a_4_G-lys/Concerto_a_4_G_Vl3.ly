\version "2.18.2"
\language "deutsch"
\include "Concerto_a_4_G.ly"

\paper {
  ragged-last-bottom = ##f
}

\header {
  title = "Concerto à 4 Violini Concertati"
  subtitle = "Violin III"
  composer = "Georg Philipp Telemann"
  mutopiatitle = "Concerto in G major for four violins"
  mutopiacomposer = "TelemannGP"
  mutopiaopus = "TWV 40:201"
  mutopiainstrument = "Violin"
  source = "Manuscript"
  style = "Baroque"
  license = "CC-BY-SA-4.0"
  mutopiamaintainer = "MetzgerU"
  maintainerEmail = "urs@ursmetzger.de"

  publishDate = "2018-01-10"
  mutopiaId = "2117"
}

\score {
  \header {
    opus = "TWV 40:201"
    piece = \markup { \bold \huge "Largo e staccato" }
  }
  \largoViolinIII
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
    piece = \markup { \bold \huge "Adagio" }
  }
  \adagioViolinIII
  \layout {
    indent = 6
  }
}

\score {
  \header {
    piece = \markup { \bold \huge "Vivace" }
  }
  \vivaceViolinIII
  \layout {
    indent = 6
  }
}
