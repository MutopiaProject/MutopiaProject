\score {
  \new StaffGroupNoBar <<
    \newStaffWithLyrics <<
      \global \includeNotes "fatime-isbe"
    >> \includeLyrics "paroles"
    \newStaff <<
      \global \includeNotes "basse"
      \includeFigures "chiffres"
    >>
  >>
  \layout { }
  \midi { \tempo 4 = 92 }
}
