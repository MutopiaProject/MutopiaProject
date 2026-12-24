\version "2.26.0"

\include "violin1.ily"
\include "violin2.ily"
\include "viola.ily"
\include "cello.ily"

mvtOne = \new StaffGroup <<
  \new GrandStaff <<
    \namedStaff "Violin 1" \violinOne
    \namedStaff "Violin 2" \violinTwo
  >>
  \namedStaff "Viola" \viola
  \new Staff {
    \set Staff.instrumentName = \markup { \column { \right-align "Cello &" \right-align "Double Bass" } }
    \cello
  }
>>

\book {
  \header {
    \include "headers.ly"
  }
  \score {
    \nomidi \mvtOne
    \layout {}
  }
  \paper {
    #(layout-set-absolute-staff-size (* 4.4 mm))
    %%system-count = 20 %% can't do this for letter
    ragged-bottom = ##f
    ragged-last-bottom = ##f
  }
}

\book {
  \score {
    \unfoldRepeats \withmidi \mvtOne
    \midi {
      \tempo 4 = 144
    }
  }
}
