\version "2.10.3"

\include "violin.ly"
\include "pianoone.ly"
\include "pianotwo.ly"

\header {
  title = "Violin Sonata No. 9 in A Minor - Opus 47"
  subtitle = "Kreutzer Sonata - 3rd Movement"
  composer = "Ludwig van Beethoven"
  mutopiatitle = "Violin Sonata No. 9 in A Major, 3rd Movement: Presto"
  mutopiacomposer = "BeethovenLv"
  mutopiainstrument = "Violin and Piano"
  mutopiaopus = "Op. 47"
  date = "19th Century"
  source = "Breitkopf and Hartel"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Stelios Samelis"
  lastupdated = "2007-02-09"
  version = "2.10.3"
  publishDate = "2007-02-11"
  mutopiaId = "923"
}

\score {

  <<

    \new Staff = "one" {
      \violin
    }

    \new PianoStaff <<

      \new Staff = "two" {
        \pianoone
      }

      \new Staff = "three" {
        \pianotwo
      }
    >>

  >>

  \layout { }

}

\score {

  \unfoldRepeats

  <<

    \new Staff = "one" {
      \violin
    }

    \new PianoStaff <<

      \new Staff = "two" {
        \pianoone
      }

      \new Staff = "three" {
        \pianotwo
      }
    >>

  >>

  \midi { }

}
