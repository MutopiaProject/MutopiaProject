\score {
  \new StaffGroupNoBar <<
    \newStaffWithLyrics <<
      \global \includeNotes "voix-haute-contre"
    >> \includeLyrics "paroles1"
    \newStaffWithLyrics <<
      \global \includeNotes "voix-basse"
    >> \includeLyrics "paroles2"
    \newStaff <<
      \scoreInit \global \includeNotes "basse"
      \override Score.VerticalAxisGroup.remove-first = ##t
      \includeFigures "chiffres"
    >>
  >>
  \layout {
    indent = \noindent
    #(define tweak-key (*current-piece*))
    \context { \Staff \RemoveEmptyStaves }
  }
  \midi { \tempo 4 = 160 }
}
