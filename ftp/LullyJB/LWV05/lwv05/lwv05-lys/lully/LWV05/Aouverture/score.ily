
\score {
  \new StaffGroup <<
    \newStaff <<
      \scoreInit
      \global \dessus \includeNotes #"dessus"
    >>
    \newStaff << \global \basse \includeNotes #"basse" >>
  >>
  \header {
    entree = "Ouverture"
    breakbefore = #(break-before?)
  }
  \layout { #(define tweak-key (*current-piece*)) }
  \midi { \tempo 4 = 160 }
}
