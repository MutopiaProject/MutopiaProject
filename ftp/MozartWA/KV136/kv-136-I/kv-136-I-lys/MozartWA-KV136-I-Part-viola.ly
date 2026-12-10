\version "2.26.0"
\language nederlands

\include "./master.ily"
\include "./viola.ily"

\header {
  instrument = "Viola"
}

\score {
  \new Staff = "viola" {
    \accidentalStyle modern
    \new Voice \viola
  }
}
