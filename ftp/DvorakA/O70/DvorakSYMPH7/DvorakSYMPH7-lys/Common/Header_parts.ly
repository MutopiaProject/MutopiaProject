%{
  ***********************************************************************
  * Dvořák - Symphony nr 7                                              *
  *                                                                     *
  * encodage par J.F. Lucarelli                                         *
  * 18/11/12 - 01/11/2013                                               *
  * Ver 0.0 : 04/09/2013                                                *
  * Ver 1.0 : 01/11/2013                                                *
  *                                                                     *
  * Définition des titres - parties séparées                            *
  *                                                                     *
  * Ne pas compiler                                                     *
  *                                                                     *
  ***********************************************************************
%}

\include "Common/Version.ly"

% Création de l'en-pied - la variable \Part DOIT être définie précédemment



\header {
  title = \markup {\fontsize #5 \lower #6 \thisWork}
  subtitle = \markup {
    \left-align \lower #4
    \column
    \center-align {\fontsize #3.8 \lower #3 \thisOrchester \fontsize #3.8 \lower #7 \thisTonality}
  }
  composer = \markup \center-column {\fontsize #3 \lower #2 \thisComposer}
  arranger = \markup {\fontsize #1 \lower #3 \thisOpus}

  % Pour publication dans MUTOPIA
  mutopiatitle = "Symphony Nr. 7"
  mutopiacomposer = "DvorakA"
  mutopiaopus = "Op.70"
  mutopiainstrument = "Orchestra"
  date = "1885"
  source = "Všeschna práva vyhrnazena - Plate H 1535"
  style = "Classical"
  license = "CC0-1.0"
  mutopiamaintainer = "LucarelliJF"
  maintainerEmail = "j-f.lucarelli@espace-midi.com"
  maintainerWeb = "http://www.espace-midi.com/lilypond/en"
  moreInfo = "Compiled with LilyPond 2.16.2 - Unzip using the original directory structure"

  publishDate = "2014-01-18"
  mutopiaId = "1901"
}
