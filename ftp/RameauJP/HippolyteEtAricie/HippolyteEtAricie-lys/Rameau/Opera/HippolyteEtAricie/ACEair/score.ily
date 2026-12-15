\score {
  \new StaffGroup <<
    \new Staff <<
      \instrumentName \markup Flûtes
      \global \includeNotes "flutes"
    >>
    \new Staff <<
      \instrumentName \markup Violons
      \global \includeNotes "violons"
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
      \instrumentName \markup { Basse continue }
      \global \includeNotes "basse"
    >>
  >>
  \layout { indent = \largeindent }
  \midi { \tempo 4 = 160 }
}
