\score {
  \new StaffGroup <<
    \new Staff <<
      \instrumentName \markup Dessus
      { s4 s1*7 s2. \break }
      \global \includeNotes "dessus"
    >>
    \new Staff <<
      \instrumentName \markup Haute-contres
      \global \includeNotes "haute-contre"
    >>
    \new Staff <<
      \instrumentName \markup Tailles
      \global \includeNotes "taille"
    >>
    \new Staff <<
      \instrumentName \markup Bassons
      \global \includeNotes "basson"
    >>
    \new Staff <<
      \instrumentName \markup Basses
      \global \includeNotes "basse"
    >>
  >>
  \layout { indent = \largeindent }
  \midi { \tempo 4 = 160 }
}
