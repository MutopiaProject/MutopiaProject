%  work         : Double Concerto Op102
%  typesetter   : Sébastien MANEN
%  date         : Thursday 20 April 2023, 19:50
%###############################################################################
%#                           P A P E R  S E C T I O N                          #
%###############################################################################
\paper {
  ragged-last-bottom = ##t
  ragged-bottom = ##t
  left-margin = 16 \mm
  % Defaults of LilyPond 2.24, for which the system offsets were set
  right-margin = 10 \mm
  top-margin = 5 \mm
  bottom-margin = 6 \mm
  top-markup-spacing.basic-distance = 0
  %	first-page-number = 0
  %	indent = 0
  %	annotate-spacing = ##t
  slashSeparator = \markup {
    %\center-align
    \hspace #-6
    \vcenter \combine
    \beam #3.3 #0.5 #0.54
    \raise #1.24 \beam #3.3 #0.5 #0.54
  }
  system-separator-markup = \slashSeparator
  bookTitleMarkup = \markup {
    %\override #'(baseline-skip . 3.5)
    \column {
      %\override #'(baseline-skip . 3.5)
      \column {
        \vspace #14.6
        \fill-line {
          %\huge \larger \larger \bold
          \fromproperty #'header:composer
        }
        \vspace #14.6
        \fill-line {
          %\large %\bold
          \fromproperty #'header:title
        }
        \vspace #14.6
        \fill-line {
          %\smaller %\bold
          \fromproperty #'header:subtitle
        }
      }
    }
  }
  oddHeaderMarkup = \markup {
    \unless \on-first-page \fill-line {
      \null
      \center-column {
        \fromproperty #'header:subsubtitle
        \vspace #1
      }
      \fromproperty #'page:page-number-string
    }
  }
  evenHeaderMarkup = \markup {
    \unless \on-first-page \fill-line {
      \fromproperty #'page:page-number-string
      \center-column {
        \fromproperty #'header:subsubtitle
        \vspace #1
      }
      \null
    }
  }
  oddFooterMarkup = \markup {
    \column {
      \fill-line {
        \if \on-page #1 \fromproperty #'header:copyright
      }
    }
  }
}
