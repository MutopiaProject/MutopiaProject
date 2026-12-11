\version "2.26.0"				%%% Méhul - Symphonie 1 - mvt 2
\include "Fonctions.ily"
\include "Global.ily"

\score {
  \new StaffGroup <<
    \new Staff {
      \set Staff.midiInstrument = "flute"
      \partCombine
      \relative c'' {\keepWithTag #'score \include "Mvt2/Fl1-2.ily"}
      \relative c'' {\keepWithTag #'score \include "Mvt2/Fl2-2.ily"}
    }
    \new Staff {
      \set Staff.midiInstrument = "oboe"
      \partCombine
      \relative c'' {\keepWithTag #'score \include "Mvt2/Hb1-2.ily"}
      \relative c'' {\keepWithTag #'score \include "Mvt2/Hb2-2.ily"}
    }
    \new Staff {
      \set Staff.midiInstrument = "clarinet"
      \partCombine
      \relative c'' {\keepWithTag #'score \include "Mvt2/Cl1-2.ily"}
      \relative c'' {\keepWithTag #'score \include "Mvt2/Cl2-2.ily"}
    }
    \new Staff {
      \set Staff.midiInstrument = "bassoon"
      \partCombine
      \relative c {\keepWithTag #'score \include "Mvt2/Bn1-2.ily"}
      \relative c {\keepWithTag #'score \include "Mvt2/Bn2-2.ily"}
    }
    \new Staff {
      \set Staff.midiInstrument = "french horn"
      \partCombine
      \relative c'' \transpose c bes {\keepWithTag #'score \include "Mvt2/C1-2.ily"}
      \relative c'' \transpose c bes {\keepWithTag #'score \include "Mvt2/C2-2.ily"}
    }
    % timbales: tacet
    \new Staff {
      \set Staff.midiInstrument = "violin"
      \keepWithTag #'score \include "Mvt2/V1-2.ily"
    }
    \new Staff {
      \set Staff.midiInstrument = "violin"
      \keepWithTag #'score \include "Mvt2/V2-2.ily"
    }
    \new Staff {
      \set Staff.midiInstrument = "viola"
      \keepWithTag #'score \include "Mvt2/A-2.ily"
    }
    \new Staff {
      \set Staff.midiInstrument = "cello"
      \keepWithTag #'score \include "Mvt2/Vc-2.ily"
    }
    \new Staff {
      \set Staff.midiInstrument = "contrabass"
      \keepWithTag #'score \include "Mvt2/Cb-2.ily"
    }
  >>

  \midi {
    \tempo 4 = 60
  }
}
