\score {
  \new StaffGroup <<
    \newStaff <<
      \global \includeNotes "dessus"
      \instrumentName \markup \instruments {
        "Violons"
        "sans hautbois"
      }
    >>
    \newStaff <<
      \global \includeNotes "basse"
      \instrumentName \markup Basses
    >>
  >>
  \layout { indent = \largeindent }
  \midi { \tempo 4 = 92 }
}
