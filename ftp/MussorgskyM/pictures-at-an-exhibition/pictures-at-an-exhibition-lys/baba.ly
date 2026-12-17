%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....
\version "2.18.2"
\language "english"
\include "baba-allegro-brio.ily"
\include "baba-andante.ily"
\include "baba-allegro-molto.ily"

\header {
  %title        = "La cabane sur des pattes de poule (Baba-Jaga)"
  composer     = "Modest Moussorgsky (1839 - 1881)"
  style        = "Romantic"
  license      = "CC-BY-SA-4.0"
  enteredby    = "Knute Snortum"
  date         = "1874"
  source       = "Pavel Lamm"

  mutopiatitle       = "Pictures at an Exhibition"
  mutopiacomposer    = "MussorgskyM"
  mutopiainstrument  = "Piano"
  maintainer         = "Knute Snortum"
  maintainerEmail    = "knute (at) snortum (dot) net"
  maintainerWeb      = "http://www.musicwithknute.com/"

  publishDate = "2016-12-31"
  mutopiaId = "475"
}

\bookpart {
  \header {
    subtitle = "No. 9 La cabane sur des pattes de poule (Baba-Jaga)"
  }
  \score {
    \keepWithTag #'layout
    \new PianoStaff <<
      \new Staff = "up" {
        \override DynamicTextSpanner #'dash-period = #-1.0
        \clef treble
        \globalAllegroBrio
        \upperAllegroBrio
        \globalAndante
        \upperAndante
        \globalAllegroMolto
        \upperAllegroMolto
      }
      \new Staff = "down" {
        \clef bass
        \globalAllegroBrio
        \lowerAllegroBrio
        \globalAndante
        \lowerAntante
        \globalAllegroMolto
        \lowerAllegroMolto
      }
    >>
    \layout {
    }
  }
}

% MIDI output only
\score {
  \keepWithTag #'midi
  \unfoldRepeats {
    \new PianoStaff <<
      \new Staff = "up" {
        \clef treble
        \globalAllegroBrio
        \upperAllegroBrio
        \globalAndante
        \upperAndante
        \globalAllegroMolto
        \upperAllegroMolto
      }
      \new Staff = "down" {
        \clef bass
        \globalAllegroBrio
        \lowerAllegroBrio
        \globalAndante
        \lowerAntante
        \globalAllegroMolto
        \lowerAllegroMolto
      }
    >>
  }
  \midi {
  }
}
