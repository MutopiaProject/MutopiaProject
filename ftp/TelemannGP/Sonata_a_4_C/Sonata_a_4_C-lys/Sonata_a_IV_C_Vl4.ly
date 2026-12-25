\version "2.18.2"
\language "deutsch"
\include "Sonata_a_IV_C.ly"

\paper {
  ragged-last-bottom = ##f
}

\header {
  title = "Sonata â IV. Violini"
  subtitle = "Violin IV"
  composer = "Georg Philipp Telemann"
  mutopiatitle = "Sonata in C major for four violins"
  mutopiacomposer = "TelemannGP"
  mutopiaopus = "TWV 40:203"
  mutopiainstrument = "Violin"
  source = "Manuscript"
  style = "Baroque"
  license = "CC-BY-SA-4.0"
  mutopiamaintainer = "MetzgerU"
  maintainerEmail = "urs@ursmetzger.de"

  publishDate = "2016-04-22"
  mutopiaId = "2115"
}

\score {
  \header {
    opus = "TWV 40:203"
    piece = \markup { \bold \huge "Grave" }
  }
  \graveAViolinIV
  \layout {
    indent = 0.6 \cm
  }
}

\score {
  \header {
    piece = \markup { \bold \huge "Allegro" }
  }
  \allegroAViolinIV
  \layout {
    indent = 0.6 \cm
  }
}

\pageBreak

\score {
  \header {
    piece = \markup { \bold \huge "Largo e Staccato" }
  }
  \largoAViolinIV
  \layout {
    indent = 0.6 \cm
  }
}

\score {
  \header {
    piece = \markup { \bold \huge "Allegro" }
  }
  \allegroIIAViolinIV
  \layout {
    indent = 0.6 \cm
  }
}
