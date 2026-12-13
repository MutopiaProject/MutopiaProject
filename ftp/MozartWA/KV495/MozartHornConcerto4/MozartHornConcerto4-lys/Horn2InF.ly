\version "2.13.10"

\include "defs.ily"
\include "Horn2MvtI.ily"
\include "Horn2MvtII.ily"
\include "Horn2MvtIII.ily"

instrument = "Horn II in F"

mvtI = \transpose f ees {\key c \major \hornTwoMvtI}
mvtII = \transpose f ees {\key c \major \hornTwoMvtII}
mvtIII = \transpose f ees {\key c \major \hornTwoMvtIII}

\include "part.ily"

