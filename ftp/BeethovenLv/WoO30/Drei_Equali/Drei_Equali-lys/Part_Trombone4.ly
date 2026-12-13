\version "2.14.2"

\include "Definitions.ily" 

instrument = "Trombone 4"
staffInstrument = "Trom 4"
useClef = {\clef bass}

\include "Notes_Trombone4_Movement1.ily"
notesMvtI = \TromFourMvtOne

\include "Notes_Trombone4_Movement2.ily"
notesMvtII = \TromFourMvtTwo

\include "Notes_Trombone4_Movement3.ily"
notesMvtIII = \TromFourMvtThree

\include "MakePart.ily"
