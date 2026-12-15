\score {
  \new StaffGroupNoBar <<
    \new Staff \withLyrics <<
      \characterName \markup \center-column {
        \smallCaps Première
        \smallCaps Nymphe
      }
      \global \clef "vbas-dessus" \includeNotes "nymphe"
    >> \includeLyrics "paroles"
    \new Staff << \global \clef "basse" \includeNotes "basse" >>
  >>
  \layout { indent = \largeindent }
  \midi { \tempo 4 = 132 }
}
