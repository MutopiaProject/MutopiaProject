\version "2.26.0"

\include "defs.ily"
\include "flute-i.ily"
\include "flute-ii.ily"
\include "flute-iii.ily"

\header {
  instrument = "Flauto traverso"
}

\score {
  \new Staff \compressMMRests \fluteI
  \layout { }
}

\score {
  \new Staff \compressMMRests \fluteII
  \header { opus = ##f }
  \layout { }
}

\score {
  \new Staff \compressMMRests \fluteIII
  \header { opus = ##f }
  \layout { }
}
