\version "2.16.1"
\header {
  title = "6 Duetti a Due Viole"
  opus = "Duetto No.1. (BI 9)"
  composer = "Allessandro Rolla (1757 - 1841)"
  mutopiatitle = "6 Duetti a Due Viole: No. 1"
  mutopiacomposer = "RollaA"
  mutopiainstrument = "Viola"
  source = "Manuscripts downloaded from http://imslp.org/"
  style = "Baroque"
  license = "CC0-1.0"
  maintainer = "Huw Richards"
  maintainerEmail = "huw.richards@eng.cam.ac.uk"

  publishDate = "2013-12-01"
  mutopiaId = "1880"
  tagline = \markup { \override #'(box-padding . 1.0) \override #'(baseline-skip . 2.7) \box \center-column { \abs-fontsize #10 \line { Sheet music from \with-url #"http://www.MutopiaProject.org" \line { \concat { \abs-fontsize #8 www. \abs-fontsize #11 MutopiaProject \abs-fontsize #8 .org } \hspace #0.5 } • \hspace #0.5 \italic Free to download, with the \italic freedom to distribute, modify and perform. } \line { \abs-fontsize #10 \line { Typeset using \with-url #"http://www.LilyPond.org" \line { \concat { \abs-fontsize #8 www. \abs-fontsize #11 LilyPond \abs-fontsize #8 .org }} by \concat { \maintainer . } \hspace #0.5 Reference: \concat { \publishDate "/" \mutopiaId } } } \line { \abs-fontsize #8 \line { This sheet music has been placed in the public domain by the typesetter, for details \concat { see: \hspace #0.3 \with-url #"http://creativecommons.org/licenses/publicdomain" http://creativecommons.org/licenses/publicdomain } } } } }
}

\paper {
  % add space between composer/opus markup and first staff
  markup-system-spacing #'padding = #3
  % add a little space between composer and opus
  markup-markup-spacing #'padding = #1.2
  top-margin = #8
  bottom-margin = #10
}
