\version "2.18.2"
\include "schumann-romanze-op28-2-notes.ly"

\header {
  title = "Romanzen"
  opus = "op. 28/2"
  composer = "R. Schumann (1810-1856)"
  enteredby="Rune Zedeler"
  mutopiamaintainer="ZedelerR"
  maintainerEmail="rune@zedeler.dk"
  mutopiatitle = "Romanzen"
  mutopiacomposer = "SchumannR"
  mutopiainstrument = "Piano"
  mutopiaopus = "Op. 28, No. 2"
  style = "Romantic"
  license = "CC0-1.0"
  source = "Ed. Peters"

  publishDate = "2014-11-20"
  mutopiaId = "314"
}

\paper {
  top-margin = 8\mm
  top-markup-spacing.basic-distance = #6
  % add space between composer/opus markup and first staff
  markup-system-spacing #'padding = #5
  % add a little space between composer and opus
  markup-markup-spacing #'padding = #1.2
  last-bottom-spacing.basic-distance = #12
  top-system-spacing.basic-distance = #12
  bottom-margin = 6\mm
}

% needs 15 to stay at 2 pages for letter
#(set-global-staff-size 15)
#(set-default-paper-size "letter")

\layout {
  \context {
    \Staff
    \RemoveEmptyStaves
    \mergeDifferentlyDottedOn
    \mergeDifferentlyHeadedOn
    \override Fingering #'staff-padding = #'()
    \override Fingering #'add-stem-support = ##t
  }
}

\score {
  \thePianoStaff
  \layout {}
  \midi {
    \tempo 8 = 100
  }
}
