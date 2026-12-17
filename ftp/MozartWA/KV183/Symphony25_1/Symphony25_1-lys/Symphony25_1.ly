\version "2.10.3"

\include "oboi.ly"
\include "cornib.ly"
\include "cornig.ly"
\include "violinoone.ly"
\include "violinotwo.ly"
\include "viola.ly"
\include "cellobasso.ly"

\header {
  title = "Symphony No. 25 - KV183 ( 1st Movement )"
  composer =  "Wolfgang Amadeus Mozart"
  mutopiatitle = "Symphony No. 25 - KV183 (1st Movement)"
  mutopiacomposer = "MozartWA"
  mutopiainstrument = "Orchestra: Oboes, Horns, Violins, Viola, 'Cello, Bass"
  mutopiaopus = "KV 183"
  date = "1773"
  source = "Breitkopf and Hartel (1880)"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Stelios Samelis"
  lastupdated = "2008-04-05"
  version = "2.10.3"
  publishDate = "2008-04-16"
  mutopiaId = "1380"
}


\score {

  \new StaffGroup {
    <<

      \new Staff = "one" {
        \oboi
      }

      \new PianoStaff <<
        \new Staff = "two" {
          \cornib
        }

        \new Staff = "three" {
          \cornig
        }
      >>

      \new PianoStaff <<
        \new Staff = "eight" {
          \violinoone
        }

        \new Staff = "nine" {
          \violinotwo
        }
      >>

      \new Staff = "ten" {
        \viola
      }

      \new Staff = "eleven" {
        \cellobasso
      }

    >>
  }

  \layout { }

}


\score {

  \unfoldRepeats

  \new StaffGroup {
    <<

      \new Staff = "one" {
        \oboi
      }

      \new PianoStaff <<
        \new Staff = "two" {
          \transposition bes
          \cornib
        }

        \new Staff = "three" {
          \transposition g
          \cornig
        }
      >>

      \new PianoStaff <<
        \new Staff = "eight" {
          \violinoone
        }

        \new Staff = "nine" {
          \violinotwo
        }
      >>

      \new Staff = "ten" {
        \viola
      }

      \new Staff = "eleven" {
        \cellobasso
      }

    >>
  }

  \midi { }

}

\paper {
  after-title-space = 5\cm
  top-margin = 0\cm
  bottom-margin = 0.5\cm
  left-margin = 2.0\cm
  paper-width = 22\cm
}
