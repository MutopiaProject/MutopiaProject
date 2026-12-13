\version "2.12.1"
\include "Fonctions.ily"                     
\include "Global.ily"   

\score {
  \new StaffGroup 
	<<
      \new Staff {
         \set Staff.midiInstrument = "piccolo"
            \relative c'' {\keepWithTag #'midi \include "Mus/Pic.ily"}
      }     
      \new Staff {
         \set Staff.midiInstrument = "flute"
         \partcombine 
            \relative c'' {\keepWithTag #'midi \include "Mus/Fl1.ily"}
            \relative c'' {\keepWithTag #'midi \include "Mus/Fl2.ily"}
      }     
      \new Staff {
         \set Staff.midiInstrument = "oboe"
         \partcombine 
            \relative c'' {\keepWithTag #'midi \include "Mus/Hb1.ily"}
            \relative c'' {\keepWithTag #'midi \include "Mus/Hb2.ily"}
      }     
      \new Staff {
         \set Staff.midiInstrument = "clarinet"
         \partcombine 
            \relative c'' \transpose c a {\keepWithTag #'midi \include "Mus/Cl1.ily"}
            \relative c'' \transpose c a {\keepWithTag #'midi \include "Mus/Cl2.ily"}
      }     
      \new Staff {
         \set Staff.midiInstrument = "bassoon"
         \partcombine 
            \relative c {\keepWithTag #'midi \include "Mus/Bn1.ily"}
            \relative c {\keepWithTag #'midi \include "Mus/Bn2.ily"}
      }     
      \new Staff {
         \set Staff.midiInstrument = "french horn"
         \partcombine 
            \relative c'' \transpose c d {\keepWithTag #'midi \include "Mus/C1.ily"}
            \relative c'' \transpose c d {\keepWithTag #'midi \include "Mus/C2.ily"}
      }
      \new Staff {
         \set Staff.midiInstrument = "trumpet"
         \partcombine 
            \relative c'' \transpose c a {\keepWithTag #'midi \include "Mus/Tp1.ily"}
            \relative c'' \transpose c a {\keepWithTag #'midi \include "Mus/Tp2.ily"}
      }
      \new Staff {
         \set Staff.midiInstrument = "trombone"
         \partcombine 
            \relative c'' {\keepWithTag #'midi \include "Mus/Tb1.ily"}
            \relative c'' {\keepWithTag #'midi \include "Mus/Tb2.ily"}
      }     
      \new Staff {
         \set Staff.midiInstrument = "trombone"
            \relative c'' {\keepWithTag #'midi \include "Mus/Tb3.ily"}
      }     
      \new Staff {
         \set Staff.midiInstrument = "timpani"
				 \keepWithTag #'midi 
            \include "Mus/Ti.ily"
      }    
			 \new DrumStaff {
         \partcombine 
						\keepWithTag #'midi \include "Mus/Tamb.ily"
						\keepWithTag #'midi \include "Mus/GC.ily"
      }    
         \new Staff {
         \set Staff.midiInstrument = "violin"
         \partcombine 
            \relative c'' {\keepWithTag #'midi \include "Mus/V1.ily"}
            \relative c'' {\keepWithTag #'midi \include "Mus/V2.ily"}
      }
      \new Staff {
         \set Staff.midiInstrument = "viola"
				 \keepWithTag #'midi 
         \include "Mus/A.ily"
      }
      \new Staff {
         \set Staff.midiInstrument = "cello"
         \partcombine 
            \relative c'' {\keepWithTag #'midi \include "Mus/Vc.ily"}
            \relative c'' {\keepWithTag #'midi \include "Mus/Cb.ily"}
      }
  >>
\midi { }
}