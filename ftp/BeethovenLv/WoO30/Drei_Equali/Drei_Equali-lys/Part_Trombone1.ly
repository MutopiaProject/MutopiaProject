\version "2.14.2"

\include "Definitions.ily" 

instrument = "Trombone 1"
staffInstrument = "Trom 1"
useClef = {\clef tenor}


\include "Notes_Trombone1_Movement1.ily"
notesMvtI = \TromOneMvtOne

\include "Notes_Trombone1_Movement2.ily"
notesMvtII = \TromOneMvtTwo

\include "Notes_Trombone1_Movement3.ily"
notesMvtIII = \TromOneMvtThree

\include "MakePart.ily"
