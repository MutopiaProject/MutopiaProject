\version "2.18.2"

\paper {
  top-margin = 8\mm                              %-minimum top-margin: 8mm
  top-markup-spacing.basic-distance = #5         %-dist. from bottom of top margin to the first markup/title
  markup-system-spacing.basic-distance = #6      %-dist. from header/title to first system
  top-system-spacing.basic-distance = #12        %-dist. from top margin to system in pages with no titles
  last-bottom-spacing.basic-distance = #11       %-pads music from copyright block

  %% --- Set these to false after all editing is finished
  ragged-bottom = ##f
  ragged-last-bottom = ##f

  %% --- Control system/score spacing
  system-system-spacing =
  #'((basic-distance . 18)
     (minimum-distance . 18)
     (padding . 1)
     (stretchability . 12))
  score-system-spacing =
  #'((basic-distance . 12)
     (minimum-distance . 6)
     (padding . 1)
     (stretchability . 12))
}

\header {
  title = "Prélude II."
  composer = "Claude Debussy (1862-1918)"
  opus = "CD 125; L.117"
  piece = \markup \italic \huge "Voiles"
  date = "1910"
  style = "Romantic"
  source = "Durand, 1910"

  maintainer = "Knute Snortum"
  maintainerEmail = "knute (at) snortum (dot) net"
  license = "CC-BY-SA-4.0"

  mutopiatitle = "Prélude 2: Voiles"
  mutopiaopus = "CD 125; L.117"
  mutopiacomposer = "DebussyC"
  mutopiainstrument = "Piano"

  publishDate = "2015-01-16"
  mutopiaId = "1997"
}
