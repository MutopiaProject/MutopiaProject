\version "2.26.0"

\include "defs.ily"
\include "violin-i.ily"
\include "violin-ii.ily"
\include "violin-iii.ily"

\header {
  instrument = "Violino"
}

\score {
  \new Staff \compressMMRests \violinI
  \layout { }
}

\score {
  \new Staff \compressMMRests \violinII
  \header { opus = ##f }
  \layout { }
}

\score {
  \new Staff \compressMMRests \violinIII
  \header { opus = ##f }
  \layout { }
}
