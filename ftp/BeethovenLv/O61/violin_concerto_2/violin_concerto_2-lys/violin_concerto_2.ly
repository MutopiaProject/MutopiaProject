\version "2.10.3"

\include "clarinetti.ly"
\include "fagotti.ly"
\include "cornig.ly"
\include "violinoprincipale.ly"
\include "violinoone.ly"
\include "violinotwo.ly"
\include "viola.ly"
\include "violoncello.ly"
\include "basso.ly"


\header {
  title = "Concerto for Violin and Orchestra in D Major - Opus 61"
  subtitle = "2nd Movement"
  composer =  "Ludwig van Beethoven"
  mutopiatitle = "Concerto for Violin and Orchestra in D Major (2nd Movement)"
  mutopiacomposer = "BeethovenLv"
  mutopiainstrument = "Violin and Orchestra"
  mutopiaopus = "Op. 61"
  date = "1806"
  source = "Breitkopf and Hartel (1862-1865)"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Stelios Samelis"
  lastupdated = "2007-08-10"
  version = "2.10.3"
  publishDate = "2007-08-11"
  mutopiaId = "1021"
}


\score {

  \new StaffGroup="first"
  <<

    \new Staff = "one" {
      \transposition c
      \clarinetti
    }

    \new Staff = "two" {
      \fagotti
    }

    \new Staff = "three" {
      \transposition g
      \cornig
    }

    \new Staff = "four" {
      \violinoprincipale
    }

    \new Staff = "five" {
      \violinoone
    }

    \new Staff = "six" {
      \violinotwo
    }

    \new Staff = "seven" {
      \viola
    }

    \new Staff = "eight" {
      \violoncello
    }

    \new Staff = "nine" {
      \basso
    }

  >>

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
  left-margin = 2.0\cm
  paper-width = 22\cm
}
