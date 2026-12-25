
\score {
  \dessusHauteContreTailleQuinteBasse
  \header {
    titre = \markup \column {
      \fill-line { "On commence le ballet." }
      \combine \null \vspace #1
      \fill-line { "Ouverture pour le premier divertissement" }
    }
  }
  \layout { #(define tweak-key (*current-piece*)) }
  \midi { \tempo 4 = 160 }
}
