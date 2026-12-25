% Created on Mon Apr 07 19:35:14 CEST 2008
\version "2.11.43"

\header {
  title = "Sonata XI"
  composer = "G. F. Händel (1685-1758)"
  mutopiatitle = "Sonata XI, from Op. 1"
  mutopiacomposer = "HandelGF"
  mutopiaopus = "HWV 369"
  mutopiainstrument = "Recorder and Basso Continuo"
  source = "G. F. Händels Werke, für die Deutsche Händegesellschaft herausgegeben von Friedrich Chrysander, Bd.: 27, 1879"
  style = "Baroque"
  license = "CC-BY-SA-4.0"
  mutopiamaintainer = "SothmannB"
  maintainerEmail = "bjoern.sothmann@rub.de"
  maintainerWeb = "http://www.tp3.rub.de/~bjoerns"
  publishDate = "2008-04-21"
  mutopiaId = "1397"
}

\include "deutsch.ly"


\score {
  <<
    \include "1-Larghetto/Flauto.ly"
    \include "1-Larghetto/Basso.ly"
  >>

  \header {
    piece="Larghetto"
  }

  \midi {
  }

  \layout  {
  }
}

\score {
  <<
    \include "2-Allegro/Flauto.ly"
    \include "2-Allegro/Basso.ly"
  >>

  \header {
    piece="Allegro"
  }

  \midi {
  }

  \layout  {
  }
}

\score {
  <<
    \include "3-Siciliana/Flauto.ly"
    \include "3-Siciliana/Basso.ly"
  >>

  \header {
    piece="Siciliana"
  }

  \midi {
  }

  \layout  {
  }
}

\score {
  <<
    \include "4-Allegro/Flauto.ly"
    \include "4-Allegro/Basso.ly"
  >>

  \header {
    piece="Allegro"
  }

  \midi {
  }

  \layout  {
  }
}

\paper {
}
