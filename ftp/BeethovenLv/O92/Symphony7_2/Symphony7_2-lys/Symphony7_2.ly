\version "2.6.0"

\include "flauti.ly"
\include "oboi.ly"
\include "clarinetti.ly"
\include "fagotti.ly"
\include "corni.ly"
\include "trombe.ly"
\include "timpani.ly"
\include "violinoone.ly"
\include "violinotwo.ly"
\include "viola.ly"
\include "violoncello.ly"
\include "basso.ly"

\header {
  title = "Symphony No. 7 in A Major, Op. 92"
  subtitle = "Allegretto"
  composer = "Ludwig van Beethoven"
  mutopiacomposer = "BeethovenLv"
  mutopiapoet = "Ludwig van Beethoven"
  mutopiainstrument = "orchestra"
  date = "1811-12"
  source = "Dover Publications - Litolff Verlag"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Stelios Samelis"
  lastupdated = "2005-08-17"
  version = "2.6.0"

  publishDate = "2005-08-21"
  mutopiaId = "595"

}

\score {

  \context StaffGroup <<

    \context Staff = "one" {
      \flauti
    }

    \context Staff = "two" {
      \oboi
    }

    \context Staff = "three" {
      \transposition a'
      \clarinetti
    }

    \context Staff = "four" {
      \fagotti
    }

    \context Staff = "five" {
      \transposition e'
      \corni
    }

    \context Staff = "six" {
      \transposition a'
      \trombe
    }

    \context Staff = "seven" {
      \timpani
    }

    \context Staff = "eight" {
      \violinoone
    }

    \context Staff = "nine" {
      \violinotwo
    }

    \context Staff = "ten" {
      \viola
    }

    \context Staff = "eleven" {
      \violoncello
    }

    \context Staff = "twelve" {
      \basso
    }

  >>

  \layout {
    \context {
      \Staff
      minimumVerticalExtent = #'(-4.0 . 3.5)
      \override TextScript #'padding = #1.5
      \override DynamicLineSpanner #'padding = #1.0
    }
  }

  \midi { \tempo 4 = 76 }

}

\paper {
  linewidth = 17.0\cm
}
