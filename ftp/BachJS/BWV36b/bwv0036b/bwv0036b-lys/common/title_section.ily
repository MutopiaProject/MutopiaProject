\header {
  title = \markup {
    \fill-line {
      \column {
        \fontsize #3
        \override #'(font-name . "Linux Libertine O Bold")
        \line { "Die Freude Reget Sich" }
        \line { "BWV 36b" }
        \line { \fontsize #-1 \normal-weight \fromproperty #'header:scoretype }
      }
      \column {
        \line { " " }
        \vspace #0.3
        \epsfile #X #40 #"common/Bach_Seal.eps"
      }
      \null
    }
  }
  composer = \markup {
    \fontsize #2
    \override #'(font-name . "Linux Libertine O")
    "Johann Sebastian Bach"
  }
}
