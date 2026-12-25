\version "2.10.3"

\include "violinoone.ly"
\include "violinotwo.ly"
\include "viola.ly"
\include "violoncello.ly"


\header {
  title = "String Quartet Opus 59 No. 3 - Part II"
  subtitle = "dedicated to Prince Rassoumovsky"
  composer = "Ludwig van Beethoven"
  mutopiacomposer = "BeethovenLv"
  mutopiainstrument = "String Quartet"
  mutopiaopus = "Op. 59"
  date = "1817"
  source = "Breitkopf and Hartel"
  style = "Classical"
  license = "CC0-1.0"
  mutopiamaintainer = "SamelisS"
  lastupdated = "2007-09-30"
  version = "2.10.3"
  publishDate = "2008-07-17"
  mutopiaId = "1041"
}



\score {

  \new StaffGroup {
    <<

      \context Staff = "one" {
        \violinoone
      }

      \context Staff = "two" {
        \violinotwo
      }

      \context Staff = "three" {
        \viola
      }

      \context Staff = "four" {
        \violoncello
      }

    >>
  }

  \layout { }

}



\score {

  \unfoldRepeats

  \new StaffGroup {
    <<

      \context Staff = "one" {
        \violinoone
      }

      \context Staff = "two" {
        \violinotwo
      }

      \context Staff = "three" {
        \viola
      }

      \context Staff = "four" {
        \violoncello
      }

    >>
  }

  \midi { }

}
