\version "2.26.0"

\include "defs.ily"

\header {
  instrument = "Violino I"
}

\score {
  \part \globalI \violinOneI
  \layout { }
}

\score {
  \removeWithTag #'midi
  \part \globalII \violinOneII
  \header {
    piece = "Menuetto"
    opus = ##f
  }
  \layout { }
}

\score {
  \part \globalIII \violinOneIII
  \header { opus = ##f }
  \layout { }
}

\score {
  \part \globalIV \violinOneIV
  \header { opus = ##f }
  \layout { }
}
