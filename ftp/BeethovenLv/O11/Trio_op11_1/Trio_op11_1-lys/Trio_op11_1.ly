\version "2.10.3"

\include "clarinetto.ly"
\include "violoncello.ly"
\include "pianoone.ly"
\include "pianotwo.ly"

\header {
  title = "Piano Trio Opus 11 (1st Movement)"
  subtitle = "for Pianoforte, Clarinet or Violin and Violoncello"
  composer = "Ludwig van Beethoven"
  mutopiacomposer = "BeethovenLv"
  mutopiainstrument = "Clarinet, 'Cello and Piano"
  mutopiaopus = "Op. 11"
  date = "1798"
  source = "Breitkopf and Hartel (1862-1865)"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Stelios Samelis"
  lastupdated = "2007-12-29"
  version = "2.10.3"
  publishDate = "2007-12-29"
  mutopiaId = "1197"
}

\score {

  <<

    \context Staff = "one" {
      \transposition bes
      \clarinetto
    }

    \context Staff = "two" {
      \violoncello
    }

    \context PianoStaff <<

      \context Staff = "three" {
        \pianoone
      }

      \context Staff = "four" {
        \pianotwo
      }
    >>

  >>

  \layout {
    \context {
      \Staff
      \override VerticalAxisGroup #'minimum-Y-extent = #'(-0.5 . -0.5)
    }
  }

  \midi { }

}

\paper {
  after-title-space = 1\cm
  top-margin = 0\cm
  bottom-margin = 0.5\cm
  left-margin = 1.5\cm
  paper-width = 22\cm
}
