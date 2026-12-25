\version "2.18.2"

\include "flautoone.ly"
\include "flautotwo.ly"
\include "oboi.ly"
\include "clarinetti.ly"
\include "fagotti.ly"
\include "cornif.ly"
\include "cornies.ly"
\include "trombe.ly"
\include "timpani.ly"
\include "violinoone.ly"
\include "violinotwo.ly"
\include "viola.ly"
\include "violoncello.ly"
\include "basso.ly"


%#(set-default-paper-size "letter")
#(set-global-staff-size 16)

\header {
  title = "Overture to Egmont - Opus 84"
  composer = "Ludwig van Beethoven"
  mutopiatitle = "Overture to Egmont"
  mutopiacomposer = "BeethovenLv"
  mutopiaopus = "Op. 84"
  mutopiainstrument = "Orchestra: Flutes, Oboe, Clarinet, Bassoon, Horns, Trumpets, Timpani, Violins, Viola, 'Cello, Bass"
  date = "1810"
  source = "Breitkopf and Hartel"
  style = "Classical"
  mutopiamaintainer = "SamelisS"
  maintainerEmail = "1zante@otenet.gr"
  license = "CC0-1.0"

  publishDate = "2015-09-03"
  mutopiaId = "547"
}

\paper {
  top-margin = 15 \mm
  ragged-bottom = ##t
}

\score {

  {
    \new StaffGroup <<

      \new GrandStaff = "firstsystem" <<

        \new Staff = "one"
        {
          \set Staff.midiMaximumVolume = 1
          \flautoone
        }

        \new Staff = "two" {
          \set Staff.midiMaximumVolume = 1
          \flautotwo
        }
      >>

      \new Staff = "three"  {
        \set Staff.midiMaximumVolume = 1
        \oboi
      }

      \new Staff = "four" {
        \transposition ais
        \set Staff.midiMaximumVolume = 1
        \clarinetti
      }

      \new Staff = "five" {
        \set Staff.midiMaximumVolume = 1
        \fagotti
      }

      \new GrandStaff = "secondsystem"
      <<
        \new Staff = "six" {
          \set Staff.midiMaximumVolume = 1
          \transposition f
          \cornif
        }

        \new Staff = "seven"  {
          \set Staff.midiMaximumVolume = 1
          \transposition dis
          \cornies
        }
      >>

      \new Staff = "eight"  {
        \set Staff.midiMaximumVolume = 1
        \transposition f
        \trombe
      }

      \new Staff = "nine" {
        \set Staff.midiMaximumVolume = 1
        \timpani
      }

      \new GrandStaff = "thirdsystem" <<

        \new Staff = "ten"  {
          \set Staff.midiMaximumVolume = 1
          \violinoone
        }

        \new Staff = "eleven"  {
          \set Staff.midiMaximumVolume = 1
          \violinotwo
        }
      >>

      \new Staff = "twelve"  {
        \set Staff.midiMaximumVolume = 1
        \viola
      }

      \new GrandStaff = "fourthsystem" <<

        \new Staff = "thirteen"  {
          \set Staff.midiMaximumVolume = 1
          \violoncello
        }

        \new Staff = "fourteen"  {
          \set Staff.midiMaximumVolume = 1
          \basso
        }
      >>

    >>
  }

  \layout { }


  \midi {
    \tempo 4 = 84
  }

}
