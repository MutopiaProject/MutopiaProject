\version "2.10.3"

\include "flauto.ly"
\include "oboi.ly"
\include "fagotti.ly"
\include "cornif.ly"
\include "violinoprincipale.ly"
\include "violinoone.ly"
\include "violinotwo.ly"
\include "viola.ly"
\include "violoncello.ly"

\header {
  title = "Romanze - Opus 50"
  subtitle = "fur die Violine mit Begleitung des Orchesters"
  composer = "Ludwig van Beethoven"
  mutopiatitle = "Romanze"
  mutopiacomposer = "BeethovenLv"
  mutopiainstrument = "Violin, Orchestra"
  mutopiaopus = "Op. 50"
  date = "1802"
  source = "Breitkopf and Hartel (1862-1865)"
  style = "Classical"
  license = "CC0-1.0"
  mutopiamaintainer = "SamelisS"
  lastupdated = "2007-01-21"
  version = "2.10.3"
  publishDate = "2007-01-23"
  mutopiaId = "911"
}


\score {

  \new StaffGroup {
    <<

      \context Staff = "one" {
        \flauto
      }

      \context Staff = "two" {
        \oboi
      }

      \context Staff = "three" {
        \fagotti
      }

      \context Staff = "four" {
        \transposition f'
        \cornif
      }

      \context Staff = "five" {
        \violinoprincipale
      }

      \context Staff = "six" {
        \violinoone
      }

      \context Staff = "seven" {
        \violinotwo
      }

      \context Staff = "eight" {
        \viola
      }

      \context Staff = "nine" {
        \violoncello
      }

    >>
  }

  \layout {
    \context {
      \Staff
      \override VerticalAxisGroup #'minimum-Y-extent = #'(-6.5 . 6.5)
    }
  }

  \midi { }

}

\paper {
  after-title-space = 2\cm
  bottom-margin = 1\cm
  left-margin = 1.5\cm
  paper-width = 22\cm
}
