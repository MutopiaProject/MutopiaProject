\version "2.19.46"

\include "flauti.ly"
\include "oboi.ly"
\include "clarinetti.ly"
\include "fagotti.ly"
\include "cornies.ly"
\include "trombe.ly"
\include "timpani.ly"
\include "pianoone.ly"
\include "pianotwo.ly"
\include "violinoone.ly"
\include "violinotwo.ly"
\include "viola.ly"
\include "bassi.ly"

\header {
  title = "Piano Concerto No. 3 in C Minor, Opus 37"
  composer = "Ludwig van Beethoven"
  mutopiatitle = "Piano Concerto No. 3 in C Minor (1st Movement: Allegro con brio)"
  mutopiacomposer = "BeethovenLv"
  mutopiainstrument = "Piano and Orchestra"
  mutopiaopus = "Op. 37"
  date = "19th Century"
  source = "Breitkopf and Hartel (1862-1865)"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Stelios Samelis"

  publishDate = "2016-12-29"
  mutopiaId = "899"
}

\score {

  <<

    \context StaffGroup = "firstsystem" <<

      \context Staff = "one" {
        \flauti
      }

      \context Staff = "two"  {
        \oboi
      }

      \context Staff = "three" {
        \transposition bes'
        \clarinetti
      }

      \context Staff = "four" {
        \fagotti
      }

      \context Staff = "five"  {
        \transposition ees
        \cornies
      }

      \context Staff = "six"  {
        \trombe
      }

      \context Staff = "seven" {
        \timpani
      }
    >>

    \context PianoStaff <<

      \context Staff = "eight"  {
        \pianoone
      }

      \context Staff = "nine"  {
        \pianotwo
      }
    >>

    \context StaffGroup = "secondsystem" <<

      \context Staff = "ten"  {
        \violinoone
      }

      \context Staff = "eleven"  {
        \violinotwo
      }

      \context Staff = "twelve"  {
        \viola
      }

      \context Staff = "thirteen"  {
        \bassi
      }
    >>

  >>

  \layout {
    \context {
      \Staff
      \override VerticalAxisGroup.minimum-Y-extent = #'(-5.0 . 5.0)
      fontSize = #-1
    }
  }


  \midi {
    \tempo 4 = 132
  }



}

\paper {
  line-width = 18.0\cm
}
