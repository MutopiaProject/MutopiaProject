\score {
  \new StaffGroupNoBar <<
    \newStaffWithLyrics <<
      \characterName \markup "Phenice"
      \voixDessus \includeNotes "phenice"
    >> \includeLyrics "paroles"
    \newStaff <<
      \global \basse \includeNotes "basse"
      \includeFigures "chiffres"
    >>
  >>
  \layout {
    indent = \largeindent
    \context { \Staff \remove "Time_signature_engraver" }
  }
  \midi { \tempo 4 = 160 }
}
