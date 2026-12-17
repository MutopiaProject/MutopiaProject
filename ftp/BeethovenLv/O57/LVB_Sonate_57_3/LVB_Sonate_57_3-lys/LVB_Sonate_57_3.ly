\version "2.10.3"

\include "LVB_Sonate_57_3_1.ly"
\include "LVB_Sonate_57_3_2.ly"

\header {
  title = "Piano Sonate Opus 57 (3rd Movement)"
  subtitle = "Appassionata"
  composer = "Ludwig Van Beethoven"
  mutopiatitle = "Sonata No. 23 “Appassionata” (3rd Movement: Allegro, ma non troppo - Presto)"
  mutopiacomposer = "BeethovenLv"
  mutopiaopus = "Op. 57"
  mutopiainstrument = "Piano"
  date = "1804-1805"
  source = "Breitkopf & Hartel (1862-1865)"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Stelios Samelis"
  lastupdated = "2007-03-12"
  version = "2.10.3"
  publishDate = "2007-03-12"
  mutopiaId = "937"
}

\score {

  \new PianoStaff <<
    \set PianoStaff.instrumentName = "PIANO  "

    \new Staff = "up" {
      \pianoone
    }

    \new Staff = "down" {
      \pianotwo
    }
  >>

  \layout { }

}

\score {

  \unfoldRepeats

  \new PianoStaff <<

    \new Staff = "up" {
      \pianoone
    }

    \new Staff = "down" {
      \pianotwo
    }
  >>

  \midi { }

}
