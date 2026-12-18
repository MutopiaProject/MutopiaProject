\version "2.18.2"

% #(set-default-paper-size "letter")

%#(set-global-staff-size 18)

\paper {
  top-margin = 8\mm                              %-minimum top-margin: 8mm
  top-markup-spacing.basic-distance = #5         %-dist. from bottom of top margin to the first markup/title
  markup-system-spacing.basic-distance = #6      %-dist. from header/title to first system
  top-system-spacing.basic-distance = #12        %-dist. from top margin to system in pages with no titles
  last-bottom-spacing.basic-distance = #11       %-pads music from copyright block
  system-system-spacing.basic-distance = #15
  ragged-bottom = ##f
  ragged-last-bottom = ##f
}

\header {
  title = "Prélude I."
  composer = "Claude Debussy (1862-1918)"
  opus = "CD 125; L.117"
  piece = \markup \italic \huge "Danseuses de Delphes"
  date = "1910"
  style = "Romantic"
  source = "Durand, 1910"

  maintainer = "Javier Ruiz-Alma"
  maintainerEmail = "javier (at) ruiz-alma.com"
  license = "CC-BY-SA-4.0"

  mutopiatitle = "Prélude 1: Danseuses de Delphes"
  mutopiaopus = "CD 125; L.117"
  mutopiacomposer = "DebussyC"
  mutopiainstrument = "Piano"

  publishDate = "2014-05-26"
  mutopiaId = "1956"
}
