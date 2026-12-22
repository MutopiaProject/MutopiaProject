\version "2.26.0"				%%% Méhul - Symphonie 1 - mvt 3
\include "Fonctions.ily"
\include "Global.ily"

#(set-global-staff-size 14)

\paper{
  #(define page-breaking ly:minimal-breaking)
  top-margin = 5\mm
  bottom-margin = 5\mm
  obsolete-before-title-space = 5\mm  score-markup-spacing.basic-distance = #(/ obsolete-before-title-space staff-space)
  head-separation = 5\mm
  ragged-last-bottom = ##f
  ragged-bottom = ##f
  first-page-number = 65
}	%%% fin paper

\book{
  \header {
    title = \markup {\fontsize #3 \cTitre}
    subsubtitle = \markup {\fontsize #3 "III"}
    composer =	\markup {\fontsize #2 \cCompositeur}
  }	%%% fin header

  \score {
    \new StaffGroup <<
      \override Score.BarNumber.padding = #2
      \override Score.BarNumber.font-size = #2
      \reperes											%% voir Foncions.ily
      \set Score.soloText = #"I."
      \set Score.soloIIText = #"II."

      \new Staff {
        \set Staff.instrumentName = "Flûte I-II"
        \set Staff.shortInstrumentName = "Fl"
        \partCombine
        \relative c'' {\keepWithTag #'score \include "Mvt3/Fl1-3.ily"}
        \relative c'' {\keepWithTag #'score \include "Mvt3/Fl2-3.ily"}
      }
      \new Staff {
        \set Staff.instrumentName = "Hautbois I-II"
        \set Staff.shortInstrumentName = "Hb"
        \partCombine
        \relative c'' {\keepWithTag #'score \include "Mvt3/Hb1-3.ily"}
        \relative c'' {\keepWithTag #'score \include "Mvt3/Hb2-3.ily"}
      }
      \new Staff {
        \set Staff.instrumentName = \markup {"Clarinette Ut I-II"}
        \set Staff.shortInstrumentName = "Cl"
        \partCombine
        \relative c'' {\keepWithTag #'score \include "Mvt3/Cl1-3.ily"}
        \relative c'' {\keepWithTag #'score \include "Mvt3/Cl2-3.ily"}
      }
      \new Staff {
        \set Staff.instrumentName = "Basson I-II"
        \set Staff.shortInstrumentName = "Bn"
        \partCombine
        \relative c {\keepWithTag #'score \include "Mvt3/Bn1-3.ily"}
        \relative c {\keepWithTag #'score \include "Mvt3/Bn2-3.ily"}
      }
      \new Staff {
        \set Staff.instrumentName = \markup {"Cor Sol I-II"}
        \set Staff.shortInstrumentName = "C."
        \partCombine
        \relative c'' {\keepWithTag #'score \include "Mvt3/C1-3.ily"}
        \relative c'' {\keepWithTag #'score \include "Mvt3/C2-3.ily"}
      }
      \new Staff {
        \set Staff.instrumentName = "Timbales"
        \set Staff.shortInstrumentName = "Ti"
        \keepWithTag #'score
        \include "Mvt3/Ti-3.ily"
      }
      \new GrandStaff <<
        \new Staff {
          \set Staff.instrumentName = "Violon I"
          \set Staff.shortInstrumentName = "v1"
          \keepWithTag #'score
          \include "Mvt3/V1-3.ily"
        }
        \new Staff {
          \set Staff.instrumentName = "Violon II"
          \set Staff.shortInstrumentName = "v2"
          \keepWithTag #'score
          \include "Mvt3/V2-3.ily"
        }
      >>
      \new Staff {
        \set Staff.instrumentName = "Alto"
        \set Staff.shortInstrumentName = "A."
        \keepWithTag #'score
        \include "Mvt3/A-3.ily"
      }
      \new Staff {
        \set Staff.instrumentName = "Violoncelle"
        \set Staff.shortInstrumentName = "Vc"
        \keepWithTag #'score
        \include "Mvt3/Vc-3.ily"
      }
      \new Staff {
        \set Staff.instrumentName = "Contrebasse"
        \set Staff.shortInstrumentName = "Cb"
        \keepWithTag #'score
        \include "Mvt3/Cb-3.ily"
      }
    >>
    \layout {
      \context { \Staff \RemoveEmptyStaves }
      \context { \RhythmicStaff \RemoveEmptyStaves }
    }  %% layout
  }  %% score
}  %% book
