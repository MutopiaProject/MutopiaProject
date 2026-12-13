\version "2.14.2"

\include "Definitions.ily" 

instrument = "Trombone 3"
staffInstrument = "Trom 3"
useClef = {\clef tenor}

\include "Notes_Trombone3_Movement1.ily"
notesMvtI = \TromThreeMvtOne

\include "Notes_Trombone3_Movement2.ily"
notesMvtII = \TromThreeMvtTwo

\include "Notes_Trombone3_Movement3.ily"
notesMvtIII = \TromThreeMvtThree

\include "MakePart.ily"
