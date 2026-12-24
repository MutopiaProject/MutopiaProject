\version "2.10.3"

\include "cello.ly"
\include "pianoone.ly"
\include "pianotwo.ly"

\header {
  title = "Variations - Opus 66"
  subtitle = "for piano and violoncello"
  composer = "Ludwig van Beethoven"
  mutopiacomposer = "BeethovenLv"
  mutopiainstrument = "Cello and Piano"
  mutopiaopus = "Op. 66"
  date = "1798"
  source = "Breitkopf and Hartel"
  style = "Classical"
  license = "CC0-1.0"
  mutopiamaintainer = "SamelisS"
  lastupdated = "2007-07-22"
  version = "2.10.3"
  publishDate = "2007-07-24"
  mutopiaId = "1008"
}

\score {

  <<

    \context Staff = "one" {
      \cello
    }

    \context PianoStaff <<

      \context Staff = "two" {
        \pianoone
      }

      \context Staff = "three" {
        \pianotwo
      }
    >>

  >>

  \layout { }

  \midi { }

}

\paper {
  %after-title-space = 2\cm
  %left-margin = 2.0\cm
  %paper-width = 22\cm
}
