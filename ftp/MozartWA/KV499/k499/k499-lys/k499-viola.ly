\version "2.26.0"

\include "defs.ily"

\header {
  instrument = "Viola"
}

\score {
  \part \globalI \violaI
  \layout { }
}

\score {
  \removeWithTag #'midi
  \part \globalII \violaII
  \header {
    piece = "Menuetto"
    opus = ##f
  }
  \layout { }
}

\score {
  \part \globalIII \violaIII
  \header { opus = ##f }
  \layout { }
}

\score {
  \part \globalIV \violaIV
  \header { opus = ##f }
  \layout { }
}
