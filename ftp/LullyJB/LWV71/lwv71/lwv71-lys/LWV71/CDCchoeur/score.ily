\score {
  \new StaffGroupNoBar <<
    \newStaffWithLyrics <<
      \global \voixDessus \includeNotes "voix-dessus"
    >> \includeLyrics "paroles-dessus"
    \newStaffWithLyrics <<
      \global \basDessus \includeNotes "voix-bas-dessus"
    >> \includeLyrics "paroles-bas-dessus"
    \newStaffWithLyrics <<
      \global \voixHauteContre \includeNotes "voix-haute-contre"
    >> \includeLyrics "paroles-haute-contre"
    \newStaff <<
      \global \quinte \includeNotes "quinte"
      \includeFigures "chiffres"
    >>
  >>
  \layout {
    indent = \noindent
    \context { \Staff \remove "Time_signature_engraver" }
  }
  \midi { \tempo 4 = 160 }
}
