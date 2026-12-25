\version "2.11.63"
\include "JPSFotF.ly"

#(set-global-staff-size 15)
\paper {
  between-system-padding = #1
}

\header {
  title = "The Fairest of the Fair"
  subtitle = "March"
  composer = "John Philip Sousa"
  mutopiacomposer = "SousaJP"
  instrument = "2nd & 3rd Bb Clarinets"
  date = "1908"
  source = "John Church, 1908"
  style = "March"
  license = "CC0-1.0"
  mutopiamaintainer = "FitzgeraldG"
  maintainerEmail = "gfitzger@nyx.net"
  maintainerWeb = "http://blog.donnael.com/"
  publishDate = "2009-05-31"
  mutopiaId = "1643"
}



\score {
  \new Staff {
    <<
      \set Staff.midiInstrument = "clarinet"
      \override Score.RehearsalMark #'break-align-symbol = #'time-signature
      \mark "Marziale"
      \partcombine \clarinetInBbTwo \clarinetInBbThree
    >>
  }

  \layout {}
  \midi {
    \context {
      \Score
      tempoWholesPerMinute = #(ly:make-moment 120 4)
    }
  }
}
