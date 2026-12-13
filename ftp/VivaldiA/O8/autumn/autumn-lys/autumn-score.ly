\version "2.12.3"
\include "autumn1.ly"
\include "autumn2.ly"
\include "autumn3.ly"
\include "autumn1a.ly"
\include "autumn2a.ly"
\include "autumn3a.ly"
\include "autumn1b.ly"
\include "autumn2b.ly"
\include "autumn3b.ly"
\include "autumn1c.ly"
\include "autumn2c.ly"
\include "autumn3c.ly"
\include "autumn1d.ly"
\include "autumn2d.ly"
\include "autumn3d.ly"
\include "autumn1f.ly"
\include "autumn2f.ly"
\include "autumn3f.ly"
\include "autumn-sonnet.ly"
\include "autumn-header.ly"


% part=x
%% score-only settings
#(set-global-staff-size 18)  % or bigger paper for score?
\paper {
  ragged-bottom = ##t
}
% end

\score {
  <<
    \set Score.skipBars = ##t
    % part=solo
    \override Score.PaperColumn #'keep-inside-line = ##t
    \new Staff = "solo"
    \with { \consists Mark_engraver }
    <<
      \set Staff.instrumentName = \markup { \column { "Violino" "Principale" } }
      \set Staff.midiInstrument = "violin"
      \ViolinoPrincipaleAutumnOne
      \SonnetAutumnOne
    >>
    % end
    % part=1violin
    \context Staff = violinone <<
      \set Staff.instrumentName = \markup { \column { "Violino" "Primo" } }
      \set Staff.midiInstrument = "violin"
      \ViolinoPrimoAutumnOne
    >>
    % end
    % part=2violin
    \context Staff = violintwo <<
      \set Staff.instrumentName = \markup { \column { "Violino" "Secondo" } }
      \set Staff.midiInstrument = "violin"
      \ViolinoSecondoAutumnOne
    >>
    % end
    % part=viola
    \context Staff = "viola" <<
      \set Staff.instrumentName = \markup { \column { "Alto" "Viola" } }
      \set Staff.midiInstrument = "viola"
      \AltoViolaAutumnOne
    >>
    % end
    % part=cello
    \context Staff = "cello" <<
      \set Staff.instrumentName = \markup { \column { "Organo e" "Violoncello" } }
      \set Staff.midiInstrument = "cello"
      \FiguredBassAutumnOne
      \VioloncelloAutumnOne
    >>
    % end
  >>
  % part=x

  \midi {
    \context {
      \Score
      tempoWholesPerMinute = #(ly:make-moment 120 4)
    }
  }


  % end
  \layout {
    % part=solo
    \context {
      \Score
      \remove Mark_engraver
    }
    % end
  }
  \header { piece = "Allegro" }
}

\score {
  <<
    \set Score.skipBars = ##t
    % part=solo
    \new Staff = "solo"
    \with { \consists Mark_engraver }
    <<
      \set Staff.instrumentName = \markup { \column { "Violino" "Principale" } }
      \set Staff.midiInstrument = "violin"
      \ViolinoPrincipaleAutumnTwo
      \SonnetAutumnTwo
    >>
    % end
    % part=1violin
    \context Staff = violinone <<
      \set Staff.instrumentName = \markup { \column { "Violino" "Primo" } }
      \set Staff.midiInstrument = "violin"
      \ViolinoPrimoAutumnTwo
    >>
    % end
    % part=2violin
    \context Staff = violintwo <<
      \set Staff.instrumentName = \markup { \column { "Violino" "Secondo" } }
      \set Staff.midiInstrument = "violin"
      \ViolinoSecondoAutumnTwo
    >>
    % end
    % part=viola
    \context Staff = "viola" <<
      \set Staff.instrumentName = \markup { \column { "Alto" "Viola" } }
      \set Staff.midiInstrument = "viola"
      \AltoViolaAutumnTwo
    >>
    % end
    % part=cello
    \context Staff = "cello" <<
      \set Staff.instrumentName = \markup { \column { "Organo e" "Violoncello" } }
      \set Staff.midiInstrument = "cello"
      \FiguredBassAutumnTwo
      \VioloncelloAutumnTwo
    >>
    % end
  >>
  % part=x

  \midi {
    \context {
      \Score
      tempoWholesPerMinute = #(ly:make-moment 53 4)
    }
  }


  % end
  \layout {
    % part=solo
    \context {
      \Score
      \remove Mark_engraver
    }
    % end
  }
  \header { piece = "Adagio Molto" }
}

\score {
  <<
    \set Score.skipBars = ##t
    % part=solo
    \new Staff = "solo"
    \with { \consists Mark_engraver }
    <<
      \set Staff.instrumentName = \markup { \column { "Violino" "Principale" } }
      \set Staff.midiInstrument = "violin"
      \ViolinoPrincipaleAutumnThree
      \SonnetAutumnThree
    >>
    % end
    % part=1violin
    \context Staff = violinone <<
      \set Staff.instrumentName = \markup { \column { "Violino" "Primo" } }
      \set Staff.midiInstrument = "violin"
      \ViolinoPrimoAutumnThree
    >>
    % end
    % part=2violin
    \context Staff = violintwo <<
      \set Staff.instrumentName = \markup { \column { "Violino" "Secondo" } }
      \set Staff.midiInstrument = "violin"
      \ViolinoSecondoAutumnThree
    >>
    % end
    % part=viola
    \context Staff = "viola" <<
      \set Staff.instrumentName = \markup { \column { "Alto" "Viola" } }
      \set Staff.midiInstrument = "viola"
      \AltoViolaAutumnThree
    >>
    % end
    % part=cello
    \context Staff = "cello" <<
      \set Staff.instrumentName = \markup { \column { "Organo e" "Violoncello" } }
      \set Staff.midiInstrument = "cello"
      \FiguredBassAutumnThree
      \VioloncelloAutumnThree
    >>
    % end
  >>
  % part=x

  \midi {
    \context {
      \Score
      tempoWholesPerMinute = #(ly:make-moment 160 8)
    }
  }


  % end
  \layout {
    % part=solo
    \context {
      \Score
      \remove Mark_engraver
    }
    % end
  }
  \header { piece = "Allegro" }
}
