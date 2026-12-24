\score {
  \new StaffGroupNoBar <<
    \new StaffGroupNoBracket <<
      \new Staff <<
        \instrumentName \markup { Flûtes I }
        \global \includeNotes "flute1"
      >>
      \new Staff <<
        \instrumentName \markup { Flûtes II }
        \global \includeNotes "flute2"
      >>
    >>
    \newHaraKiriStaff \withLyrics <<
      \characterName \markup Diane
      \global \includeNotes "diane"
    >> \includeLyrics "paroles"
    \new Staff <<
      \instrumentName \markup \center-column { Violons Clavecin }
      \global \includeNotes "violon-clavecin"
    >>
  >>
  \layout { indent = \largeindent }
  \midi { \tempo 4 = 96 }
}
