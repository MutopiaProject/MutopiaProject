\version "2.18.2"

%#(set-default-paper-size "letter")

% The global staff size affects the book.
% You may override the global staff size for notes within a \score by setting a new
%     staff size within the \layout block for the corresponding \score.
#(set-global-staff-size 18)


%% -- PRINT COLLECTION BOOK
\bookpart {
  % --- Cover pages

  \header {
    date = "1910"
    style = "Romantic"
    source = "Durand, 1910"

    maintainer = "Javier Ruiz-Alma"
    maintainerEmail = "javier (at) ruiz-alma.com"
    mutopiatitle = "Debussy Préludes, Book 1"
    mutopiaopus = "CD 125; L.117"
    mutopiacomposer = "DebussyC"
    mutopiainstrument = "Piano"
    license = "CC-BY-SA-4.0"

    %-- the collection has its own PieceID
    publishDate = "2017-11-06"
    mutopiaId = "2207"
  }

  \paper {
    top-margin = 5 \cm
    left-margin = 5 \cm
    right-margin = 5 \cm
    print-page-number = ##f

    %% Larger ToC title:
    tocTitleMarkup = \markup \override #'(baseline-skip . 6 ) \abs-fontsize #16 \bold \column {
      \line {  "Table of Contents"  }
      \hspace #1
    }
    %% Double-spaced content entries
    tocItemMarkup = \markup \huge \column {
      \fill-line { \fromproperty #'toc:text \fromproperty #'toc:page }
      \hspace #1
    }

  }

  %-- Title Page
  \markup {
    \center-column {
      \hspace #1
      \hspace #1
      \hspace #1
      \hspace #1
      \hspace #1
      \hspace #1
      \hspace #1
      \fill-line { \epsfile #X #42 #"./debussy-L117-prels-lys/scroll-top.eps" }
      \hspace #1
      \hspace #1
      \fill-line { \abs-fontsize #41 \bold "Préludes" }
      \hspace #1
      \fill-line { \abs-fontsize #25 "Claude Debussy" }
      \hspace #1
      \hspace #1
      \fill-line { \abs-fontsize #22 "Livre 1" }
      \hspace #1
      \hspace #1
      \fill-line { \epsfile #X #42 #"./debussy-L117-prels-lys/scroll-btm.eps" }
      \hspace #1
      \hspace #1
      \hspace #1
      \hspace #1
      \hspace #1
      \hspace #1
      \fill-line { \abs-fontsize #12 "CD 125" }
      \fill-line { \abs-fontsize #12 "L.117" }
    }
  }  \pageBreak

  %-- Table of Contents
  \markuplist \table-of-contents

} % - end cover pages bookpart

%% -- DEFINITIONS AND MUSIC VARIABLES
% Variables may only be declared outside of \book or \bookpart blocks.
% The template includes definitions directly preceding each \bookpart block to
%    allow variables to be re-defined on following \bookparts
% For note sections in different languages, include the language file ahead of the change.

% --- Prelude 1
\include "./L117-prel-1/L117-prel-1-lys/debussy-L117-prel-1-defs.ily"
\include "./L117-prel-1/L117-prel-1-lys/debussy-L117-prel-1-mus.ily"
\bookpart {
  \tocItem \markup { "Prélude 1: Danseuses de Delphes"  }
  \include "./L117-prel-1/L117-prel-1-lys/debussy-L117-prel-1-heads.ily"
  \include "./L117-prel-1/L117-prel-1-lys/debussy-L117-prel-1-lyt.ily"
}

% --- Prelude 2
\include "./L117-prel-2/L117-prel-2-lys/debussy-L117-prel-2-defs.ily"
\include "./L117-prel-2/L117-prel-2-lys/debussy-L117-prel-2-mus.ily"
\bookpart {
  \tocItem \markup { "Prélude 2: Voiles" }
  \include "./L117-prel-2/L117-prel-2-lys/debussy-L117-prel-2-heads.ily"
  \include "./L117-prel-2/L117-prel-2-lys/debussy-L117-prel-2-lyt.ily"
}

% --- Prelude 3
\include "./L117-prel-3/L117-prel-3-lys/shapeII.ily"
\include "./L117-prel-3/L117-prel-3-lys/debussy-L117-prel-3-mus.ily"
\bookpart {
  \tocItem \markup { "Prélude 3: Le vent dans la plaine" }
  \include "./L117-prel-3/L117-prel-3-lys/debussy-L117-prel-3-heads.ily"
  \include "./L117-prel-3/L117-prel-3-lys/debussy-L117-prel-3-lyt.ily"
}
