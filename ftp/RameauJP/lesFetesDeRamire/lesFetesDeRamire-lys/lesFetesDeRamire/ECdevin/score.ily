\score {
  \new StaffGroupNoBar <<
    \newStaffWithLyrics <<
      \characterName \markup "Le Devin"
      \global \includeNotes "devin"
    >> \includeLyrics "paroles"
    \newStaff <<
      \global \includeNotes "basse"
      \instrumentName \markup \instruments { Basse Continue }
      \includeFigures "chiffres"
    >>
  >>
  \layout { indent = \largeindent }
  \midi { \tempo 4 = 84 }
}
