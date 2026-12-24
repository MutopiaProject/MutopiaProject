\version "2.26.0"

\include "defs.ily"
\include "flute-i.ily"
\include "flute-ii.ily"
\include "flute-iii.ily"
\include "flute-iv.ily"
\include "flute-v.ily"

\header {
  instrument = "Flauto traverso"
}

% Andante, Presto
\score {
  \new Staff \compressMMRests \fluteI
  \layout { }
}

% Allegro
\score {
  \new Staff \compressMMRests \fluteII
  \header { opus = ##f }
  \layout { }
}

% Adagio
\score {
  \new Staff \compressMMRests \fluteIII
  \header { opus = ##f }
  \layout { }
}

% Menuetto I
\score {
  \new Staff \compressMMRests \fluteIV
  \header { opus = ##f }
  \layout { }
}

% Menuetto II
\score {
  \new Staff \compressMMRests \fluteV
  \header { opus = ##f }
  \layout { }
}
