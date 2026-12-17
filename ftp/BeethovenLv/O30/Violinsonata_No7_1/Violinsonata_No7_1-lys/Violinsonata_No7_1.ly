\version "2.10.3"

\include "violin.ly"
\include "pianoone.ly"
\include "pianotwo.ly"

\header {
  title = "Violin Sonata No. 7 in C Minor - Opus 30 No. 2"
  subtitle = "1st Movement"
  composer = "Ludwig van Beethoven"
  mutopiatitle = "Violin Sonata No. 7 in C Minor, 1st Movement: Allegro con brio"
  mutopiacomposer = "BeethovenLv"
  mutopiainstrument = "Violin"
  mutopiaopus = "Op. 30, No. 2"
  date = "1802"
  source = "Breitkopf and Hartel"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Stelios Samelis"
  lastupdated = "2007-03-29"
  version = "2.10.3"
  publishDate = "2007-03-30"
  mutopiaId = "945"
}

\score {

  <<

    \context Staff = "one" {
      \violin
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
