\header{
  filename =	 "oboi-part.ly"
  enteredby =	"Felix Braun"
  license =	 "CC0-1.0"
}

\version "2.16.0"

\include "sntglobal.ly"
\include "oboi.ly"
\include "sntheader.ly"

\header {
  instrument = "Oboi"
}

\score {
  \oboiStaff
  \include "sntpart-paper.ly"
  \include "sntmidi.ly"
}
