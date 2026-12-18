\version "2.10.3"

\include "LVB_Sonate_111_1_1.ly"
\include "LVB_Sonate_111_1_2.ly"

\header {
  title = "Piano Sonate Opus 111 (1st Movement)"
  subtitle = "for the pianoforte"
  composer = "Ludwig Van Beethoven"
  mutopiatitle = "Sonata No. 32 (1st Movement)"
  mutopiacomposer = "BeethovenLv"
  mutopiaopus = "Op. 111"
  mutopiainstrument = "Piano"
  date = "1822"
  source = "Breitkopf & Hartel (1862-1865)"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Stelios Samelis"
  lastupdated = "2007-08-10"
  version = "2.10.3"
  publishDate = "2007-08-11"
  mutopiaId = "1022"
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
