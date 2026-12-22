\version "2.16.2"


#(set-global-staff-size 19.5)

\include "viola.ly"
\include "struktur.ly"

\include "jhe-title.ly"

%#(set-global-staff-size 20.5)


\header {
  instrument = "Viola"
  license = "CC0-1.0"
  maintainer = "Stelios Samelis (adapted to 2.16.2 by Johannes Heinecke)"
  publishDate = "2017-11-05"
  mutopiaId = "941"
}



\paper {
  print-page-number = ##t
}


\score {
  \context StaffGroup {
    \context Staff = "ungTanzVvc"
    <<
      \context Voice = "text" \struktur
      \context Voice = vc \viola
    >>
  }

  \layout {
    \context {
      \Staff \RemoveEmptyStaves
      %% To use the setting globally, uncomment the following line:
      %%\override VerticalAxisGroup #'remove-first = ##t

    }
  }
  \midi {
    \context {
      \Score
      %tempoWholesPerMinute = #(ly:make-moment 100 4)
    }
  }
}
