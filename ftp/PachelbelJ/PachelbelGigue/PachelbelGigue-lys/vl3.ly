\version "2.18.2"
\include "deutsch.ly"

\header {
  title = "Gigue"
  composer = "Johann Pachelbel"
  subtitle = \markup \center-column { "Violino 3" \vspace #3 }

  license = "CC-BY-4.0"
  mutopiamaintainer = "MetzgerU"

  publishDate = "2018-02-08"
  mutopiaId = "2212"
}

\paper{
  left-margin = 14 \mm
  right-margin = 14 \mm
  top-margin = 14 \mm
  bottom-margin = 14 \mm
}

global = {
  \key d \major
}

\include "voices.ily"

\score {
  \violin_iii

  \layout{ indent = 8 \mm }
}
