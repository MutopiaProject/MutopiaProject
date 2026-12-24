\version "2.11.43"

\header {
  title = "Tanti strali"
  composer = "G. F. Händel (1685-1758)"
  mutopiatitle = "Tanti strali, Duetto XII"
  mutopiacomposer = "HandelGF"
  mutopiaopus = "HWV 197"
  mutopiainstrument = "2 Voices (Soprano, Alto), Basso Continuo"
  date = "1710-12?"
  source = "G. F. Händels Werke, für die Deutsche Händegesellschaft herausgegeben von Friedrich Chrysander, Bd.: 32a, 1880"
  style = "Baroque"
  license = "CC-BY-SA-4.0"
  mutopiamaintainer = "SothmannB"
  maintainerEmail = "bjoern.sothmann@rub.de"
  maintainerWeb = "http://www.tp3.rub.de/~bjoerns"
  publishDate = "2008-04-21"
  mutopiaId = "1394"
}

\include "deutsch.ly"

\score {
  <<
    \include "Duetto-1/Soprano.ly"
    \context Lyrics = "lmelodySop" \lyricmode  { \lyricsto "melodySop" \include "Duetto-1/VerseS.ly" }

    \include "Duetto-1/Alto.ly"
    \context Lyrics = "lmelodyAlt" \lyricmode  { \lyricsto "melodyAlt" \include "Duetto-1/VerseA.ly" }

    \include "Duetto-1/Basso.ly"
  >>


  \midi {
  }

  \layout  {
  }
}

\score {
  <<
    \include "Duetto-2/Soprano.ly"
    \context Lyrics = "lmelodySop" \lyricmode  { \lyricsto "melodySop" \include "Duetto-2/VerseS.ly" }

    \include "Duetto-2/Alto.ly"
    \context Lyrics = "lmelodyAlt" \lyricmode  { \lyricsto "melodyAlt" \include "Duetto-2/VerseA.ly" }

    \include "Duetto-2/Basso.ly"
  >>

  \header{
    piece="Andante"
  }

  \midi {
  }

  \layout  {
  }
}

\score {
  <<
    \include "Duetto-3/Soprano.ly"
    \context Lyrics = "lmelodySop" \lyricmode  { \lyricsto "melodySop" \include "Duetto-3/VerseS.ly" }

    \include "Duetto-3/Alto.ly"
    \context Lyrics = "lmelodyAlt" \lyricmode  { \lyricsto "melodyAlt" \include "Duetto-3/VerseA.ly" }

    \include "Duetto-3/Basso.ly"
  >>

  \midi {
  }

  \layout  {
  }
}

\paper {
}
