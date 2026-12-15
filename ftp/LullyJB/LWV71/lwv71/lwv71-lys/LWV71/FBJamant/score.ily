\score {
  \new StaffGroupNoBar <<
    \newStaffWithLyrics <<
      \global \voixHauteContre \includeNotes "amant"
    >> \includeLyrics "paroles"
    \newStaff <<
      \global \basse \includeNotes "basse"
      \includeFigures "chiffres"
    >>
  >>
  \layout {
    indent = \noindent
    \context { \Staff \remove "Time_signature_engraver" }
  }
  \midi { \tempo 4 = 140 }
}
