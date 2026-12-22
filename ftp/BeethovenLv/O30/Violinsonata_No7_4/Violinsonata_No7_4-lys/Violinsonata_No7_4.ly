\version "2.10.3"

\include "violin.ly"
\include "pianoone.ly"
\include "pianotwo.ly"

\header {
  title = "Violin Sonata No. 7 in C Minor - Opus 30 No. 2"
  subtitle = "4th Movement"
  composer = "Ludwig van Beethoven"
  mutopiatitle = "Violin Sonata No. 7 in C Minor, 4th Movement: Finale: Allegro"
  mutopiacomposer = "BeethovenLv"
  mutopiainstrument = "Violin"
  mutopiaopus = "Op. 30, No. 2"
  date = "1802"
  source = "Breitkopf and Hartel"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Stelios Samelis"
  lastupdated = "2006-03-30"
  version = "2.10.3"
  publishDate = "2007-03-31"
  mutopiaId = "946"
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
