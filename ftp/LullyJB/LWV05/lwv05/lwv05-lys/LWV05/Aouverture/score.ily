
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
  }
  \layout { #(define tweak-key (*current-piece*)) }
  \midi { \tempo 4 = 160 }
}
