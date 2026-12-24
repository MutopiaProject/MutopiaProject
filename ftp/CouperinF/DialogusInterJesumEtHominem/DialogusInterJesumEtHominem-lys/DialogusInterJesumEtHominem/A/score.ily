\score {
  \new StaffGroupNoBar <<
    \newStaffWithLyrics <<
      \global \includeNotes "haute-contre"
    >> \includeLyrics "paroles"
    \newStaff <<
      \scoreInit \global \includeNotes "basse"
      \includeFigures "chiffres"
    >>
  >>
  \layout { #(define tweak-key (*current-piece*)) }
  \midi { \tempo 4 = 132 }
}
