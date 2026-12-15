\score {
  \new StaffGroup <<
    \new Staff << \global \clef "dessus2" \includeNotes "dessus" >>
    \new Staff <<
      \global \clef "basse" \includeNotes "basse"
      \includeFigures "chiffres"
    >>
  >>
  \layout { }
  \midi { \tempo 4 = 120 }
}
