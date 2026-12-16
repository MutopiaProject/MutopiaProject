\score {
  \new StaffGroupNoBar <<
    \newHaraKiriStaff \withLyrics <<
      \global \includeNotes "thesee-debut"
    >> \includeLyrics "paroles-debut"
    \newHaraKiriStaffB \withLyrics <<
      \global \includeNotes "thesee-oenone"
    >> \includeLyrics "paroles"
    \new Staff << \global \includeNotes "basse" >>
  >>
  \layout { }
  \midi { \tempo 4 = 108 }
}
