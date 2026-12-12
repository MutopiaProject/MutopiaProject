\version "2.26.0"
#(use-modules (ice-9 optargs))

%% Custom figured bass
\include "common/figured-bass.ily"

%% Misc commands
%% Shortcuts for including notes, lyrics, figures
%% Shortcuts for defining staves
\include "common/commands.ily"

%% Tempo markups and rehearsal marks
%% Da Capo markups and rehearsal marks
%% Various markups and titling commands
\include "common/marks.ily"

%% Per-score tweak hook
\include "common/tweaks.ily"

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Default page layout
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Staff size
#(set-global-staff-size 14)
%% Paper size
#(set-default-paper-size (if (*use-letter-paper*)
                             "letter"
                             "a4"))

\paper {
  %% Opera custom titling
  \include "common/titling.ily"
  
  left-margin = 15\mm
  right-margin = 15\mm

  bookTitleMarkup = \operaBookTitleMarkup
  scoreTitleMarkup = \operaScoreTitleMarkup
  oddHeaderMarkup = \operaOddHeaderMarkup
  evenHeaderMarkup = \operaEvenHeaderMarkup
  oddFooterMarkup = \operaOddFooterMarkup
  evenFooterMarkup = \operaEvenFooterMarkup
}

\layout {
  noindent = 0\mm
  smallindent = 5\mm
  largeindent = 25\mm
  indent = \largeindent

  \context {
    \Score
    \remove "Mark_engraver" 
    \remove "Mark_tracking_translator"
    \override BarNumber.padding = #2 
    \override InstrumentName.space-alist = #'((left-edge extra-space . 2.0))
    \accepts "OrchestraStaffGroup"
  }
  \context {
    \StaffGroup
    \name OrchestraStaffGroup
    \description "Like StaffGroup, but without spanbar"
    \remove "Span_bar_engraver"
    \accepts "InstrumentStaffGroup"
  }
  \context {
    \StaffGroup
    \name InstrumentStaffGroup
    \description "Like StaffGroup, but without brackets"
    \remove "System_start_delimiter_engraver"
  }
  %% Marks are engraved per staff, only in the staves whose music has them
  \context {
    \Staff
    \consists "Mark_tracking_translator"
    \consists "Mark_engraver"
  }
}

%% Custom staff groups in MIDI output.  Marks are not tracked in MIDI
%% output, since the marks of the up and down staves share moments.
\midi {
  \context {
    \Score
    \remove "Mark_performer"
    \remove "Mark_tracking_translator"
    \accepts "OrchestraStaffGroup"
  }
  \context {
    \StaffGroup
    \name OrchestraStaffGroup
    \accepts "InstrumentStaffGroup"
  }
  \context {
    \StaffGroup
    \name InstrumentStaffGroup
  }
}
