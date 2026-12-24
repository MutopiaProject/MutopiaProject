\score {
  \new StaffGroup <<
    \new Staff <<
      \instrumentName \markup Hautbois
      { s2.*16 \break }
      \global \includeNotes "hautbois"
    >>
    \new Staff <<
      \instrumentName \markup Bassons
      \global \includeNotes "basson"
    >>
  >>
  \layout { indent = \largeindent }
  \midi { \tempo 4 = 160 }
}
