\version "2.26.0"

\include "defs.ily"

\score {
  \quartet \globalI \violinOneI \violinTwoI \violaI \celloI
  \layout { }
}

\score {
  \unfoldRepeats
  \quartet \globalI \violinOneI \violinTwoI \violaI \celloI
  \midi { \tempo 2 = 76 }
}

\score {
  \removeWithTag #'midi
  \quartet \globalII \violinOneII \violinTwoII \violaII \celloII
  \header {
    piece = "Menuetto"
    opus = ##f
  }
  \layout { }
}

\score {
  \unfoldRepeats
  \quartet \globalII \violinOneII \violinTwoII \violaII \celloII
  \midi { \tempo 4 = 132 }
}

\score {
  \quartet \globalIII \violinOneIII \violinTwoIII \violaIII \celloIII
  \header { opus = ##f }
  \layout { }
}

\score {
  \unfoldRepeats
  \quartet \globalIII \violinOneIII \violinTwoIII \violaIII \celloIII
  \midi { \tempo 4 = 50 }
}

\score {
  \quartet \globalIV \violinOneIV \violinTwoIV \violaIV \celloIV
  \header { opus = ##f }
  \layout { }
}

\score {
  \unfoldRepeats
  \quartet \globalIV \violinOneIV \violinTwoIV \violaIV \celloIV
  \midi { \tempo 4 = 112 }
}
