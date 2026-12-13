\version "2.14.2"

\include "Definitions.ily" 

instrument = "Trombone 2"
staffInstrument = "Trom 2"
useClef = {\clef tenor}

\include "Notes_Trombone2_Movement1.ily"
notesMvtI = \TromTwoMvtOne

\include "Notes_Trombone2_Movement2.ily"
notesMvtII = \TromTwoMvtTwo

\include "Notes_Trombone2_Movement3.ily"
notesMvtIII = \TromTwoMvtThree

\include "MakePart.ily"
