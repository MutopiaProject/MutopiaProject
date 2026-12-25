\version "2.7.40"

\include "violinoone.ly"
\include "violinotwo.ly"
\include "viola.ly"
\include "cello.ly"

\header {
  title = "Quartet No. 4 in C Minor - Opus 18 No. 4"
  subtitle = "Scherzo. Andante scherzoso quasi allegretto"
  composer = "Ludwig van Beethoven"
  mutopiatitle = "Quartet No. 4 in C Minor: 2. Andante scherzoso quasi allegretto"
  mutopiaopus = "Op. 18 No. 4"
  mutopiacomposer = "BeethovenLv"
  mutopiainstrument = "String Quartet: Violins, Viola, 'Cello"
  date = "18th Century"
  source = "Breitkopf and Hartel (1862-1865)"
  style = "Classical"
  license = "CC0-1.0"
  mutopiamaintainer = "SamelisS"
  lastupdated = "2006-07-30"
  publishDate = "2006-07-30"
  mutopiaId = "791"
}

\score {


  <<

    \context StaffGroup = "firstsystem" <<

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
        \cello
      }
    >>

  >>

  \layout {
    \context {
      \Staff
      \override VerticalAxisGroup #'minimum-Y-extent = #'(-5.0 . 5.0)
      fontSize = #-2
    }
  }

  \midi { \tempo 8 = 156 }

}

\paper {
  line-width = 18.0\cm
}
