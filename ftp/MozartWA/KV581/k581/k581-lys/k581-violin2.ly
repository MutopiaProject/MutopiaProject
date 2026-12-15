%%% -*- LilyPond -*-

\version "2.26.0"

\include "defs.ly"

#(set-global-staff-size 17)

\include "violin2-i.ly"

\score {
  \context Staff <<
    \override Score.BarNumber.padding = #3
    \set Score.skipBars = ##t
    \set Staff.autoBeaming = ##f
    \set Staff.midiInstrument = #"violin"
    \set Staff.instrumentName = "Violino II."

    \time 4/4

    \violinIIFirstMov
    \context Voice = "markings" { \markingsI }
  >>


  \midi {
    \tempo 4 = 140
  }



  \layout { }
}

\include "violin2-ii.ly"

\score {
  \context Staff <<
    \override Score.BarNumber.padding = #3
    \set Score.skipBars = ##t
    \set Staff.autoBeaming = ##f
    \set Staff.midiInstrument = #"violin"
    \set Staff.instrumentName = "Violino II."

    \time 3/4

    \violinIISecondMov
    \context Voice = "markings" { \markingsII }
  >>


  \midi {
    \tempo 4 = 70
  }



  \layout { }
}

\include "violin2-iii.ly"

\score {
  \context Staff <<
    \override Score.BarNumber.padding = #3
    \set Score.skipBars = ##t
    \set Staff.autoBeaming = ##f
    \set Staff.midiInstrument = #"violin"
    \set Staff.instrumentName = "Violino II."

    \time 3/4
    \partial 4

    \violinIIThirdMov
    \context Voice = "markings" { \markingsIII }
    \context Voice=markingsBis { \markingsIIIbis }
  >>


  \midi {
    \tempo 4 = 70
  }



  \layout { }
}

\include "violin2-iv.ly"

\score {
  \context Staff <<
    \override Score.BarNumber.padding = #3
    \set Score.skipBars = ##t
    \set Staff.autoBeaming = ##f
    \set Staff.midiInstrument = #"violin"
    \set Staff.instrumentName = "Violino II."

    \time 2/2

    \violinIIFourthMov
    \context Voice = "markings" { \markingsIV }
  >>


  \midi {
    \tempo 4 = 140
  }



  \layout { }
}
