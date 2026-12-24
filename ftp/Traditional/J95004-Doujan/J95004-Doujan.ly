
\version "2.12.0"
% automatically converted from J95004-Doujan.xml

\paper {
  top-margin = 2 \cm
  bottom-margin = 2 \cm
}

\header {
  mutopiatitle = "Doujan"
  mutopiacomposer = "Traditional"
  %mutopiapoet = ""
  %mutopiaopus = ""
  mutopiainstrument = "Shamisen"
  %date = ""
  source = "Nagai, Iwai and Obata, Kenhachiro, \"Seiyo gakufu Nihon zokkyokushu\", pub. Miki Shoten, Osaka, 1895.  English title, \"A Collection of Japanese Popular Music.\" "
  style = "Folk"
  license = "CC0-1.0"
  mutopiamaintainer = "Anonymous"
  %maintainerEmail = ""
  maintainerWeb = "http://www.daisyfield.com/music/"
  moreInfo = "Typeset by Tom Potter, 2007."

  title = Doujan
  %subtitle = "What can I do?"
  arranger = "Arr. Y. Nagai, K. Obata"
  publishDate = "2010-04-04"
  mutopiaId = "1763"
}

shamisenOne =  {
  % 1
  a'4. g'8 |
  % 2
  e'2 |
  % 3
  a'4. g'8 |
  % 4
  e'2 |
  % 5
  a'8 [ a'8 ] a'8 [ g'8 ] |
  % 6
  a'4 b'4 |
  % 7
  a'4 a'8. [ g'16 ] |
  % 8
  e'2 |
  % 9
  a'4. g'8 |
  \barNumberCheck #10
  a'4 b'4 |
  % 11
  d''4 e''8 [ d''8 ] |
  % 12
  b'4 d''4 |
  % 13
  a'4 a'8. [ g'16 ] |
  % 14
  e'2 |
  % 15
  a'4 a'8 [ g'8 ] |
  % 16
  a'4 b'4 |
  % 17
  d''8 [ d''8 ] e''8 [ e''8 ] |
  % 18
  e''4 g'4 |
  % 19
  a'4 r4
  \bar "|."
}


% The score definition
\score  {
  \new Staff <<
    \time 2/4
    \clef "treble"
    \key c \major
    \tempo  4 = 140
    \transposition c
    \set Staff.midiInstrument = "shamisen"
    \shamisenOne
  >>

  \layout  { }
  \midi  { }
}
