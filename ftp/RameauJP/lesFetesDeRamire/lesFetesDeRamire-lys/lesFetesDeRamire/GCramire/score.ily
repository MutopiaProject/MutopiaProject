\score {
  \new StaffGroupNoBar <<
    \newStaffWithLyrics <<
      \characterName \markup Ramire
      \global \includeNotes "ramire"
    >> \includeLyrics "paroles"
    \newStaff <<
      \global \includeNotes "basse"
      \instrumentName \markup \instruments { Basse Continue }
    >>
  >>
  \layout { indent = \largeindent }
  \midi { \tempo 4 = 108 }
}
