\score {
  \new StaffGroupNoBar <<
    \newStaffWithLyrics <<
      \global \includeNotes "voix-haute-contre"
    >> \includeLyrics "paroles"
    \newStaff <<
      \scoreInit \global \includeNotes "basse"
      \includeFigures "chiffres"
    >>
  >>
  \layout {
    indent = \noindent
    #(define tweak-key (*current-piece*))
  }
  \midi { \tempo 4 = 132 }
}
