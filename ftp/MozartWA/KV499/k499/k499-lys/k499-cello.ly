\version "2.26.0"

\include "defs.ily"

\header {
  instrument = "Violoncello"
}

\score {
  \part \globalI \celloI
  \layout { }
}

\score {
  \removeWithTag #'midi
  \part \globalII \celloII
  \header {
    piece = "Menuetto"
    opus = ##f
  }
  \layout { }
}

\score {
  \part \globalIII \celloIII
  \header { opus = ##f }
  \layout { }
}

\score {
  \part \globalIV \celloIV
  \header { opus = ##f }
  \layout { }
}
