\version "2.26.0"

\include "defs.ily"

\header {
  instrument = "Violino II"
}

\score {
  \part \globalI \violinTwoI
  \layout { }
}

\score {
  \removeWithTag #'midi
  \part \globalII \violinTwoII
  \header {
    piece = "Menuetto"
    opus = ##f
  }
  \layout { }
}

\score {
  \part \globalIII \violinTwoIII
  \header { opus = ##f }
  \layout { }
}

\score {
  \part \globalIV \violinTwoIV
  \header { opus = ##f }
  \layout { }
}
