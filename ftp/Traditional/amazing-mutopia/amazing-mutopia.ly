\version "2.14.2"

\paper {
  top-margin = 2 \cm
  bottom-margin = 2 \cm
  %  oddFooterMarkup = \tsfooter
}

\header {
  mutopiacomposer = "Traditional"
  %mutopiapoet = ""
  %mutopiaopus = ""
  mutopiainstrument = "Scottish Bagpipes"
  %date = ""
  % source = ""
  style = "Hymn"
  license = "CC-BY-SA-4.0"
  mutopiamaintainer = "BreizhPartitions"
  maintainerEmail = "contact (at) breizh-partitions (dot) fr"
  maintainerWeb = "http://www.breizh-partitions.fr/"
  moreInfo = "Typeset by Breizh Partitions, 2012."

  title = "Amazing Grace"
  meter = "Hymn"
  % subtitle = "Christian hymn"
  arranger = "Trad. / Arr.: Breizh Partitions"

  mutopiasource = "New arrangement"
  publishDate = "2012-02-12"
  mutopiaId = "1832"
}

bagpipeOne = {
  % 1
  \partial 4.
  % \grace{\stemDown \small aes''16} % BUG
  bes'4 ees''8
  |
  % 2
  \grace{\stemDown \small aes''16 [ees''16 d''16]} ees''2. \grace{\stemDown \small aes''16} g''8. f''16 ees''8  |
  % 3
  \grace{\stemDown \small aes''16 [g''16 aes''16]} g''2. \grace{\stemDown \small aes''16} g''4 f''8 | %
  % 4
  \grace{\stemDown \small aes'16 [ees''16 aes'16 d''16]} ees''2. \grace{\stemDown \small aes''16 [c''16 ees''16]} c''4. |
  % 5
  \grace{\stemDown \small aes'16 [c''16 aes'16]} bes'2. \grace{\stemDown \small aes''16} bes'4 ees''8 |
  % 6
  \grace{\stemDown \small aes''16 [ees''16 d''16]} ees''2. \grace{\stemDown \small aes''16} g''8. f''16 ees''8  |
  % 7
  \grace{\stemDown \small aes''16 [g''16 aes''16]} g''2. \grace{\stemDown \small aes''16 [g''16]}  f''4 g''8 |
  % 8
  \grace{\stemDown \small bes''16 [aes''16]} {\stemUp bes''2.} \grace{\stemDown \small aes''16}  {\stemUp bes''4.}  |
  % 9
  \grace{\stemDown \small aes'16 [ees''16 aes'16]} {\stemUp bes''2.} g''4 {\stemUp bes''8}  |
  % 10
  \grace{\stemDown \small bes''16 [aes''16]} {\stemUp bes''2.} g''8. f''16 ees''8 |
  % 11
  \grace{\stemDown \small aes''16 [g''16 aes''16]} g''2. \grace{\stemDown \small aes''16} g''4 f''8 | %
  % 12
  \grace{\stemDown \small aes'16 [ees''16 aes'16 d''16]} ees''2. \grace{\stemDown \small aes''16 [c''16 ees''16]} c''4. |
  % 13
  \grace{\stemDown \small aes'16 [c''16 aes'16]} bes'2. \grace{\stemDown \small aes''16} bes'4 ees''8 |
  % 14
  \grace{\stemDown \small aes''16 [ees''16 d''16]} ees''2. \grace{\stemDown \small aes''16} g''8. f''16 ees''8  |
  % 15
  \grace{\stemDown \small aes''16 [g''16 aes''16]} g''2. \grace{\stemDown \small aes''16 [g''16]}  f''4. |
  \grace{\stemDown \small aes'16 [ees''16 aes'16 d''16]} ees''2. \grace{\stemDown \small d''16} ees''4. |
  % 16
  \partial 2.
  \grace{\stemDown \small aes''16 [ees''16 d''16]} ees''2.  |

  \barNumberCheck #16
  \bar "|."
}




% The score definition
\score  {
  \new Staff  <<
    \time 9/8
    \clef "G^8"
    \key ees \major
    \transposition c
    %     \tempo "Moderato" 4 = 100
    \set Staff.midiInstrument = "bagpipe"
    \bagpipeOne
  >>

  \layout  { }
  \midi  { }
}
