\version "2.10.3"

\include "flauto.ly"
\include "oboi.ly"
\include "fagotti.ly"
\include "cornig.ly"
\include "violinoprincipale.ly"
\include "violinoone.ly"
\include "violinotwo.ly"
\include "viola.ly"
\include "violoncello.ly"

\header {
  title = "Romanze - Opus 40"
  composer = "Ludwig van Beethoven"
  mutopiacomposer = "BeethovenLv"
  mutopiainstrument = "Violin, Orchestra"
  mutopiaopus = "Op. 40"
  date = "1803"
  source = "Breitkopf and Hartel"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Stelios Samelis"
  lastupdated = "2007-03-28"
  version = "2.10.3"
  publishDate = "2007-12-29"
  mutopiaId = "944"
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
        \transposition g'
        \cornig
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
