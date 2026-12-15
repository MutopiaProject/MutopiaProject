\score {
  \new StaffGroupNoBar <<
    \newStaffWithLyrics <<
      \global \includeNotes "basse"
    >> \includeLyrics "paroles"
    \newStaff <<
      \scoreInit \global \includeNotes "basse-continue"
      \includeFigures "chiffres"
    >>
  >>
  \layout {
    indent = \noindent
    #(define tweak-key (*current-piece*))
  }
  \midi { \tempo 4 = 160 }
}
