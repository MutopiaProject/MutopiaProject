\version "2.10.0"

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
\include "cello.ly"
\include "basso.ly"

\header {
  title = "Symphony No. 7 in A Major, Opus 92"
  composer = "Ludwig van Beethoven"
  mutopiacomposer = "BeethovenLv"
  mutopiainstrument = "Orchestra"
  date = "1812"
  source = "Breitkopf and Hartel (1862-1865)"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Stelios Samelis"
  lastupdated = "2006-11-20"
  version = "2.6.0"
  publishDate = "2006-12-21"
  mutopiaId = "891"
}

\score {

  <<

    \context StaffGroup = "firstsystem" <<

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
    >>

    \context StaffGroup = "secondsystem" <<

      \context Staff = "five" {
        \transposition a'
        \corni
      }

      \context Staff = "six" {
        \transposition a'
        \trombe
      }

      \context Staff = "seven" {
        \timpani
      }
    >>

    \context StaffGroup = "thirdsystem" <<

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
        \cello
      }

      \context Staff = "twelve" {
        \basso
      }
    >>

  >>

  \layout {
    \context {
      \Staff
      \override VerticalAxisGroup #'minimum-Y-extent = #'(-5.0 . 5.0)
      fontSize = #-1
    }
  }

}

\score {

  \unfoldRepeats

  <<

    \context StaffGroup = "firstsystem" <<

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
    >>

    \context StaffGroup = "secondsystem" <<

      \context Staff = "five" {
        \transposition a'
        \corni
      }

      \context Staff = "six" {
        \transposition a'
        \trombe
      }

      \context Staff = "seven" {
        \timpani
      }
    >>

    \context StaffGroup = "thirdsystem" <<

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
        \cello
      }

      \context Staff = "twelve" {
        \basso
      }
    >>

  >>


  \midi {
    \context {
      \Score
      tempoWholesPerMinute = #(ly:make-moment 56 4)
    }
  }



}

\paper {
  line-width = 18.0\cm
}
