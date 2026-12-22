\version "2.6.0"

\include "cello.ly"
\include "pianoone.ly"
\include "pianotwo.ly"

\header {
  title = "Cello Sonata No. 3 in A Major - Opus 69"
  subtitle = "Adagio cantabile - Allegro vivace"
  composer = "Ludwig van Beethoven"
  mutopiatitle = "Cello Sonata No. 3 in A Major, Op. 69"
  mutopiacomposer = "BeethovenLv"
  mutopiainstrument = "Cello"
  mutopiaopus = "Op. 69"
  date = "19th Century"
  source = "Breitkopf and Hartel"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Stelios Samelis"
  lastupdated = "2006-02-21"
  version = "2.6.0"

  publishDate = "2006-02-25"
  mutopiaId = "685"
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

  \layout {
    \context {
      \Staff
      minimumVerticalExtent = #'(-5.0 . 5.0)
      fontSize = #-1
    }
  }

}

\score {

  \unfoldRepeats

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

  \midi { \tempo 8 = 46 }

}

\paper {
  linewidth = 18.0\cm
}
