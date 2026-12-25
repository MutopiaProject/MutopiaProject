\version "2.18.2"
\include "deutsch.ly"

\header {
  title = "Gigue"
  composer = "Johann Pachelbel"

  mutopiatitle = "Gigue"
  mutopiacomposer = "PachelbelJ"
  mutopiainstrument = "3 Violins, Continuo"
  date = "1694"
  source = "Manuscript 1838-1842"
  style = "Baroque"
  license = "CC-BY-4.0"
  mutopiamaintainer = "MetzgerU"

  publishDate = "2018-02-08"
  mutopiaId = "2212"
}

\paper{
  ragged-last-bottom = ##f
}

\include "voices.ily"

\score {
  \new StaffGroup {
    <<
      \new Staff = vl_i {
        \set Staff.instrumentName = "Violino 1"
        \set Staff.midiInstrument = #"violin"
        \set Staff.midiPanPosition = #-1.0
        \set Staff.midiMaximumVolume = #0.9
        \violin_i
      }
      \new Staff = vl_ii {
        \set Staff.instrumentName = "Violino 2"
        \set Staff.midiInstrument = #"viola"
        \set Staff.midiPanPosition = #0
        \set Staff.midiMaximumVolume = #0.95
        \violin_ii
      }
      \new Staff = vl_iii {
        \set Staff.instrumentName = "Violino 3"
        \set Staff.midiInstrument = #"violin"
        \set Staff.midiPanPosition = #1.0
        \set Staff.midiMaximumVolume = #0.9
        \violin_iii
      }
      \new Staff {
        \set Staff.instrumentName = "Basso"
        \set Staff.midiInstrument = #"harpsichord"
        \set Staff.midiPanPosition = #0
        \set Staff.midiMaximumVolume = #1
        \bass
      }
    >>
  }
  \layout{ indent = 20 \mm }
  \midi { \tempo 4. = 90 }
}
