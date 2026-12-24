\score {
  \new StaffGroup <<
    \new Staff <<
      \instrumentName \markup Hautbois
      \global \includeNotes "hautbois"
    >>
    \new Staff <<
      \instrumentName \markup Violons
      \global \includeNotes "violons"
    >>
    \new Staff <<
      \instrumentName \markup \center-column { Haute-contres Tailles }
      \global \includeNotes "haute-contre-taille"
    >>
    \new Staff <<
      \instrumentName \markup Bassons
      \global \includeNotes "basson"
    >>
    \new Staff <<
      \instrumentName \markup { Basse continue }
      \global \includeNotes "basse"
    >>
  >>
  \layout { indent = \largeindent }
  \midi { \tempo 4 = 120 }
}
