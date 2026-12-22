\version "2.18.2"

\paper {
  line-width = 18.6\cm
  top-margin = 8\mm
  bottom-margin = 9\mm
  ragged-last-bottom = ##t
  ragged-bottom = ##t
  first-page-number = 0
  markup-system-spacing.basic-distance = #10
  last-bottom-spacing.padding = #2
  %% Copyright on the first page of each bookpart, and on its last page
  %% the footer of the Mutopia Project with the typesetters of the bookpart
  oddFooterMarkup = \markup \column {
    \fill-line { \on-the-fly #part-first-page \fromproperty #'header:copyright }
    \fill-line { \on-the-fly #part-last-page \fromproperty #'header:tagline }
  }
  evenFooterMarkup = \oddFooterMarkup
}
