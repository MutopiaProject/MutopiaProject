\score {
  \new StaffGroupNoBar <<
    \newHaraKiriStaff << \global \includeNotes "violon" >>
    \new Staff \withLyrics <<
      \global \includeNotes "thesee-tisiphone"
    >> \includeLyrics "paroles"
    \new Staff << \global \includeNotes "basse" >>
  >>
  \layout { }
  \midi { \tempo 4 = 108 }
}
