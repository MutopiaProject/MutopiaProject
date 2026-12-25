% Created on Tue Jul 22 21:05:34 CEST 2008
\version "2.12.2"

\header {
  title = "Il Ratto di Proserpina"
  composer = "Ottavio Attilio Ariosti (1666-1729)"
  mutopiatitle = "Il Ratto di Proserpina, Cantata di Basso"
  mutopiacomposer = "AriostiOA"
  mutopiainstrument = "Voice (Bass), Basso Continuo"
  source = "18th century manuscript, Museo internazionale e biblioteca della musica di Bologna"
  style = "Baroque"
  license = "CC-BY-SA-4.0"
  mutopiamaintainer = "SothmannB"
  maintainerEmail = "bjoern.sothmann@rub.de"
  maintainerWeb = "http://www.tp3.rub.de/~bjoerns"
  publishDate = "2010-04-04"
  mutopiaId = "1758"
}

\include "deutsch.ly"

\score {
  <<
    \include "1-Rec/Basso.ly"
    \context Lyrics = "lmelodyBas" \lyricmode  { \lyricsto "melodyBas" \include "1-Rec/Lyrics.ly" }

    \include "1-Rec/BC.ly"
  >>

  \header{
    piece = "Recitativo"
  }

  \midi {
  }

  \layout  {
  }
}

\score {
  <<
    \include "2-Aria/Basso.ly"
    \context Lyrics = "lmelodyBas" \lyricmode  { \lyricsto "melodyBas" \include "2-Aria/Lyrics.ly" }

    \include "2-Aria/BC.ly"
  >>

  \header{
    piece = "Aria"
  }

  \midi {
  }

  \layout  {
  }
}

\score {
  <<
    \include "3-Rec/Basso.ly"
    \context Lyrics = "lmelodyBas" \lyricmode  { \lyricsto "melodyBas" \include "3-Rec/Lyrics.ly" }

    \include "3-Rec/BC.ly"
  >>

  \header{
    piece = "Recitativo"
  }

  \midi {
  }

  \layout  {
  }
}

\score {
  <<
    \include "4-Aria/Basso.ly"
    \context Lyrics = "lmelodyBas" \lyricmode  { \lyricsto "melodyBas" \include "4-Aria/Lyrics.ly" }

    \include "4-Aria/BC.ly"
  >>

  \header{
    piece = "Aria: Allegro"
  }

  \midi {
  }

  \layout  {
  }
}
