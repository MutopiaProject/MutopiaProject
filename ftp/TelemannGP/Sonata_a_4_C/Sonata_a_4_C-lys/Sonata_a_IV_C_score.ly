\version "2.18.2"
\language "deutsch"
\include "Sonata_a_IV_C.ly"

\paper {
  ragged-last-bottom = ##f
}

\header {
  title = \markup {
    \column \center-align {
      \fontsize #2 "Sonata"
      \fontsize #0 "â"
      \fontsize #2 "IV. Violini"
    }
  }
  composer = "Georg Philipp Telemann"
  mutopiatitle = "Sonata in C major for four violins"
  mutopiacomposer = "TelemannGP"
  mutopiaopus = "TWV 40:203"
  mutopiainstrument = "Violin"
  source = "Manuscript"
  style = "Baroque"
  license = "CC-BY-SA-4.0"
  mutopiamaintainer = "MetzgerU"
  maintainerEmail = "urs@ursmetzger.de"

  publishDate = "2016-04-22"
  mutopiaId = "2115"
}

graveAViolinIPart = \new Staff \with {
  instrumentName = "Violine I"
  midiInstrument = "violin"
  midiPanPosition = #-1
  midiMaximumVolume = #0.9
  midiMinimumVolume = #0.01
} \graveAViolinI

graveAViolinIIPart = \new Staff \with {
  instrumentName = "Violine II"
  midiInstrument = "violin"
  midiPanPosition = #-0.33
  midiMaximumVolume = #0.9
  midiMinimumVolume = #0.01
} \graveAViolinII

graveAViolinIIIPart = \new Staff \with {
  instrumentName = "Violine III"
  midiInstrument = "violin"
  midiPanPosition = #0.33
  midiMaximumVolume = #0.9
  midiMinimumVolume = #0.01
} \graveAViolinIII

graveAViolinIVPart = \new Staff \with {
  instrumentName = "Violine IV"
  midiInstrument = "violin"
  midiPanPosition = #1
  midiMaximumVolume = #0.9
  midiMinimumVolume = #0.01
} \graveAViolinIV

\score {
  \header {
    opus = "TWV 40:203"
    piece = \markup { \bold \huge "Grave" }
  }
  <<
    \graveAViolinIPart
    \graveAViolinIIPart
    \graveAViolinIIIPart
    \graveAViolinIVPart
  >>
  \layout {
    indent = 1.8 \cm
  }
  \midi { }
}

\pageBreak

allegroAViolinIPart = \new Staff \with {
  instrumentName = "I"
  midiInstrument = "violin"
  midiPanPosition = #-1
  midiMaximumVolume = #0.9
  midiMinimumVolume = #0.01
} \allegroAViolinI

allegroAViolinIIPart = \new Staff \with {
  instrumentName = "II"
  midiInstrument = "violin"
  midiPanPosition = #-0.33
  midiMaximumVolume = #0.9
  midiMinimumVolume = #0.01
} \allegroAViolinII

allegroAViolinIIIPart = \new Staff \with {
  instrumentName = "III"
  midiInstrument = "violin"
  midiPanPosition = #0.33
  midiMaximumVolume = #0.9
  midiMinimumVolume = #0.01
} \allegroAViolinIII

allegroAViolinIVPart = \new Staff \with {
  instrumentName = "IV"
  midiInstrument = "violin"
  midiPanPosition = #1
  midiMaximumVolume = #0.9
  midiMinimumVolume = #0.01
} \allegroAViolinIV

\score {
  \header {
    piece = \markup { \bold \huge "Allegro" }
  }
  <<
    \allegroAViolinIPart
    \allegroAViolinIIPart
    \allegroAViolinIIIPart
    \allegroAViolinIVPart
  >>
  \layout {
    indent = 0.6 \cm
  }
  \midi { }
}

\pageBreak

largoAViolinIPart = \new Staff \with {
  instrumentName = "I"
  midiInstrument = "violin"
  midiPanPosition = #-1
  midiMaximumVolume = #0.9
  midiMinimumVolume = #0.01
} \largoAViolinI

largoAViolinIIPart = \new Staff \with {
  instrumentName = "II"
  midiInstrument = "violin"
  midiPanPosition = #-0.33
  midiMaximumVolume = #0.9
  midiMinimumVolume = #0.01
} \largoAViolinII

largoAViolinIIIPart = \new Staff \with {
  instrumentName = "III"
  midiInstrument = "violin"
  midiPanPosition = #0.33
  midiMaximumVolume = #0.9
  midiMinimumVolume = #0.01
} \largoAViolinIII

largoAViolinIVPart = \new Staff \with {
  instrumentName = "IV"
  midiInstrument = "violin"
  midiPanPosition = #1
  midiMaximumVolume = #0.9
  midiMinimumVolume = #0.01
} \largoAViolinIV

\score {
  \header {
    piece = \markup { \bold \huge "Largo e Staccato" }
  }
  <<
    \largoAViolinIPart
    \largoAViolinIIPart
    \largoAViolinIIIPart
    \largoAViolinIVPart
  >>
  \layout {
    indent = 0.7 \cm
  }
  \midi { }
}

\pageBreak

allegroIIAViolinIPart = \new Staff \with {
  instrumentName = "I"
  midiInstrument = "violin"
  midiPanPosition = #-1
  midiMaximumVolume = #0.9
  midiMinimumVolume = #0.01
} \allegroIIAViolinI

allegroIIAViolinIIPart = \new Staff \with {
  instrumentName = "II"
  midiInstrument = "violin"
  midiPanPosition = #-0.33
  midiMaximumVolume = #0.9
  midiMinimumVolume = #0.01
} \allegroIIAViolinII

allegroIIAViolinIIIPart = \new Staff \with {
  instrumentName = "III"
  midiInstrument = "violin"
  midiPanPosition = #0.33
  midiMaximumVolume = #0.9
  midiMinimumVolume = #0.01
} \allegroIIAViolinIII

allegroIIAViolinIVPart = \new Staff \with {
  instrumentName = "IV"
  midiInstrument = "violin"
  midiPanPosition = #1
  midiMaximumVolume = #0.9
  midiMinimumVolume = #0.01
} \allegroIIAViolinIV

\score {
  \header {
    piece = \markup { \bold \huge "Allegro" }
  }
  <<
    \allegroIIAViolinIPart
    \allegroIIAViolinIIPart
    \allegroIIAViolinIIIPart
    \allegroIIAViolinIVPart
  >>
  \layout {
    indent = 0.6 \cm
  }
  \midi { }
}
