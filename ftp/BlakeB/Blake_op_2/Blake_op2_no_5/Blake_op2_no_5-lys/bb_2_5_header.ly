\version "2.16.0"
\header {
  title = "A Second Sett of Six Duetts for a Violin & Tenor"
  opus = "Op. 2 No. 5"
  composer = "Benjamin Blake"
  mutopiatitle = "A Second Sett of Six Duetts for a Violin & Tenor: No. 5"
  mutopiacomposer = "BlakeB"
  mutopiainstrument = "Violin, Viola"
  source = "London: J. Blundell, [1781]"
  date = "1781"
  style = "Baroque"
  license = "CC-BY-SA-4.0"
  mutopiamaintainer = "RichardsH"
  maintainerEmail = "ahr (at) eng.cam.ac.uk"

  publishDate = "2013-08-18"
  mutopiaId = "1859"
}

\paper {
  markup-system-spacing #'padding = #4
  top-margin = 12
  bottom-margin = 12
}

% Since Blake didn't use hairpins, force text dynamics
\layout {
  \context Voice {
  \override DynamicTextSpanner #'style = #'none
  \crescTextCresc
  \dimTextDecresc
  \dimTextDim
}
}
