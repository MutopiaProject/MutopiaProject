% -*- mode: LilyPond-mode ; coding: utf-8 -*-
\version "2.26.0"
\include "italiano.ly"
fu = \override Fingering.direction = #UP
fd = \override Fingering.direction = #DOWN

ot = {\once \override TextScript.extra-offset = #'( 0 . 1 )}
ott = {\once \override TextScript.extra-offset = #'( 0 . 2 )}
otm = {\once \override TextScript.extra-offset = #'( 0 . -1 )}
of = {\once \override Fingering.extra-offset = #'( 0 . 1 )}
off = {\once \override Fingering.extra-offset = #'( 0 . 2 )}
offf = {\once \override Fingering.extra-offset = #'( -1.5 . 3 )}
ofm = {\once \override Fingering.extra-offset = #'( 0 . -1 )}
offm = {\once \override Fingering.extra-offset = #'( 0 . -2 )}

global = {
  \key sol \minor   %\override Score.Fingering.color = #white
  \override Score.Fingering.font-size = #-3
}
e = {
  % \once \override TextScript.color = #white
  \once \override TextScript.font-size = #1
  \override TextScript.font-name = #"Emmentaler"
}
choral = \relative do'' {
  \global \fd
  %1
  r16 sol-1  sib-3 sol-1 re'-5 la-2 sib-3 fad-2   sol4-1~sol16 fad-2 sol-1 la-2
  |%2
  sib4-3~sib16 do-4 sib la sol4-1~sol16 sib-3 la sol-1
  |%3
  fad8-2 sol16-1 la-2 sol8.-1 \prall fad16-2 sol4-1 la8.-2 \prall sol32-1 la-2
  |%4
  sib2-3 \mordent ~ sib16 la do-4 sib  la sol-1 la8-2
  |%5
  sol16-1 la sib-3 do-1  re mi fad-4 re-2 sol2-5
  |%6
  R1
  %7
  R1
  |%8
  r2 sib,4.-2 la16-1 sib-2
  |%9
  \of do2-1~do16 fa-4 mib-3 re-2  do-1 mib-3 re-2 do-1
  |%10
  re8-2 mib16-3 re do8-1 re16-2 do-1 sib4-3~sib16 sol-1 la sib-3
  |%11
  do8-4 sib16-3 do-1 re8-2  mib16-3 re  do4.-1 \prall  sib16-2 do-1
  |%12
  re2-2 r2
  |%13
  R1
  |%14
  r2 r4 re-2
  |%15cho
  mib2-3 \mordent re4-2~re16 do-1 re mib
  |%16 cho
  fa8.-4 sol16-5 fa8.-4 \prall mib16  re4.-2  mib16 fa
  |%17 cho
  \e do2-"1-3"~do16 sib-2 do-3 re-4  do8-3 re16-4 do-3
  |%18 cho
  sib2-2 r2
  |%19
  R1
  |%20 cho
  r2 re4.-4 do8-3
  |%21 cho
  sib2-2 do4.-3 re8-4
  |%22 cho
  sib2-2 la-1
  |%23 cho
  la4-1 sol2-3 fad4-2
  |%24
  sol1-3 \fermata
  \bar "|."
}
fo = \set fingeringOrientations = #'(left)
ufo = \unset fingeringOrientations
ttt = \relative do' {
  \global
  \stemUp \tieUp \fd
  |%1 ttt
  s2 s4 re
  |%2 ttt
  sol re2 do4
  |%3 ttt
  re2 sib4 do
  |%4 ttt
  re2~re4. \e do8_"2--1"
  |%5 ttt
  sib2~ sib8 do16 re mib4~
  |%6 ttt
  mib8 re \offm do8.-2 re16 sib4 r
  |%7 ttt
  r mib \offm fa-2 fa
  |%8 ttt
  \once \override TextScript.extra-offset = #'( 4 . 0 ) sol4.^\markup\teeny MD
  \once \override TextScript.extra-offset = #'( 0 . 0.5 )
  \e  lab8^"1" re,4 sol4~
  |%9 ttt
  sol fa8-2 \prall mi-3 fa2-2_"-4"~
  |%10 ttt
  fa4 fad sol2 ~
  |%11 ttt
  sol4 fa-2 \offf sol-1 \offf fa-1~
  |%12 ttt
  fa fa sib8 sib la sib
  |%13 ttt
  do4 sib8 do re do sib4~
  |%14 ttt
  sib8 re do re   sol, \offm la-2  sib4~
  |%15 ttt
  sib  do2-1 sib4-2
  |%16 ttt
  do2 fa,-2-4
  |%17 ttt
  sol \e fa4._"4"_"2--1" mib8-2
  |%18 ttt
  re4 si'\rest si2\rest
  |%19 ttt
  si4\rest sol fa8 sol fa^\markup\teeny MD  \once \override Fingering.direction = #UP mib-2
  |%20 ttt
  re do-3 re-1 mi-2 \fo <fa-1>4 \ufo si\rest
  |%21 ttt
  si\rest si8\rest re,-2 sol4-1 fa~
  |%22 ttt
  fa sib,8 do16-1 re-2 mib4-1-4 \fo <re-1> ~
  |%23 ttt
  re2~re8 mib-2 re-1 do-2
  |%24 ttt
  si1 \fermata
}

bbb = \relative do' {
  \global
  \stemDown \tieDown
  \fd
  |%1 bbb
  si'2\rest si4\rest sib,-2-4
  |%2 bbb
  re-1-2 \e \ot sib_"4--3"_"2--1" ~sib8 la-4 sol4-2-5
  |%3 bbb
  la-1-4  sib8-2 la-3  sol4-2-4 mib-1-5
  |%4 bbb
  re-1-5 sol2-3 fad4-5
  |%5 bbb
  \once \override Fingering.extra-offset = #'( 0.3 . 1.5 )
  sol2_"4--5"_"2--3" ~sol8 la16-2-4 sib-1-"3-4"  do8.-2-3 sib16-4
  |%6 bbb
  la8-5 sib4-1-4 la8-5 sib4-4 sib
  |%7 bbb
  do do2-3-5 re4-2-4~
  |%8 bbb
  re do-4 sib-3-5 mib-1-2
  |%9 bbb
  do1-"5 -"
  |%10 bbb
  \of sib4-2-5 do-1-4 re-1-3 mib8.-2 re16-3
  |%11 bbb
  do4.-4 sib8-5~sib sib-4 la4-5
  |%12 bbb
  \of sib2-4 r4 re
  |%13 bbb
  mib8 mib re mib fa4. mib8
  |%14 bbb
  re4 fa mib-3-5 fa-"1-2"-"4-5"
  |%15 bbb
  sol2-4 \e fa_"5-         -4"
  |%16 bbb
  do2.-1-5 sib4-5~
  |%17 bbb
  sib2.-1-5 la4-5
  |%18 bbb
  sib-1-4 re sib8 do sib la
  |%19 bbb
  sol la sib sol la4. do8-3
  |%20 bbb
  sib2-2-4 \fo <la-5>8 <sib-2> la sol
  |%21 bbb
  \ufo fa4-5 sib2-3 la4-1-4~
  |%22 bbb
  la sol2-3-5 \fo <fa-5>4  ~
  |%23 bbb
  fa8 sol16-4 la-3  sib4-2  la2-4
  |%24 bbb
  \fo sol1-3-5
}

mmm = \relative do {
  \global
  \clef bass
  |%1 mmm
  r2 r4 sol
  |%2 mmm
  sol'2 mib\ltoe
  |%3 mmm
  re\lheel mib4\rtoe do\lheel
  |%4 mmm
  sib4.\ltoe do8\lheel re2\rtoe
  |%5 mmm
  r2 mib\ltoe
  |%6 mmm
  fa4 fa\rheel sol4.\rtoe fa8\rheel
  |%7 mmm
  mib\ltoe re\lheel do\ltoe sib\rtoe la4\ltoe sib\rtoe
  |%8 mmm
  mib,\ltoe fa\lheel sol2\ltoe
  |%9 mmm
  la2.\ltoe la4
  |%10 mmm
  sib la sol2
  |%11 mmm
  la4 sib\rtoe mib,\ltoe fa\lheel
  |%12 mmm
  sib2\rtoe r2
  |%13 mmm
  r2 r4 sol'\ltoe
  |%14 mmm
  sib8\rtoe sib la\rheel sib  do4\rheel sib\rtoe
  |%15 mmm
  sol\ltoe la\rheel sib2\rtoe~
  |%16 mmm
  sib4 la\rheel sib\rtoe re,\ltoe
  |%17 mmm
  mib\rtoe mi\rheel fa\rtoe fa,\ltoe
  |%18 mmm
  sib2\rtoe r
  |%19 mmm
  R1
  |%20 mmm
  r4 sol'\rtoe fa8\rheel sol\rtoe fa\rheel mib\ltoe
  |%21 mmm
  re4\lheel sol\rtoe mib\ltoe fa\rtoe
  |%22 mmm
  re\ltoe mib\rtoe do\ltoe re\rtoe
  |%23 mmm
  sib4.\ltoe do8\lheel re2\rtoe
  |%24 mmm
  sol,1 \fermata
  \set Score.midiInstrument = "church organ"
}


titre = "Erhalt uns, Herr, bei deinem Wort.  BuxWV 185."
#(set-global-staff-size 18)
#(set-default-paper-size "a4" 'landscape)

\header{
  mutopiatitle =  "Erhalt uns, Herr, bei deinem Wort"
  mutopiacomposer = "BuxtehudeD"
  mutopiainstrument = "Organ"
  date = ""
  source = "icking-music-archive.org"
  style = "Baroque"
  license = "CC0-1.0"
  maintainer = "Pierre Pouillon"
  maintainerEmail = "pierre(at)ssji.net"
  lastupdated = "2010-03"

  title = \markup\column\center-align {
    " " " " "Erhalt uns, Herr, bei deinem Wort"
    "prélude de choral"
  }
  subtitle = \markup\column\center-align\italic { " " " " "à deux claviers et pédale"  }
  composer = \markup\column\center-align  { " " "Dietrich Buxtehude (1637-1707)" }
  opus = "BuxWV 185"

  footer = "Mutopia-2010/04/04-1745"
  tagline = \markup { \override #'(box-padding . 1.0) \override #'(baseline-skip . 2.7) \box \center-column { \small \line { Sheet music from \with-url "http://www.MutopiaProject.org" \line { \teeny www. \hspace #-1.0 MutopiaProject \hspace #-1.0 \teeny .org \hspace #0.5 } • \hspace #0.5 \italic Free to download, with the \italic freedom to distribute, modify and perform. } \line { \small \line { Typeset using \with-url "http://www.LilyPond.org" \line { \teeny www. \hspace #-1.0 LilyPond \hspace #-1.0 \teeny .org } by \maintainer \hspace #-1.0 . \hspace #0.5 Reference: \footer } } \line { \teeny \line { This sheet music has been placed in the public domain by the typesetter, for details see: \hspace #-0.5 \with-url "http://creativecommons.org/licenses/publicdomain" http://creativecommons.org/licenses/publicdomain } } } }
}

\paper {
  % system-count = #4
  obsolete-between-system-space = 40  system-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space)  score-system-spacing.basic-distance = #(/ obsolete-between-system-space staff-space)
  %page-count = #2
  %tagline = ##f
  print-page-number = ##t
  print-first-page-number = ##f
  %oddHeaderMarkup = \markup \fill-line { " " }
  %evenHeaderMarkup = \markup \fill-line { " " }
  %oddFooterMarkup = \markup {  \if \should-print-page-number  \bold \fontsize #-1 {  \titre " page " } \bold \if \should-print-page-number    \fromproperty #'page:page-number-string \bold \if \should-print-page-number "sur 2" }
  ragged-bottom = ##f
  ragged-last-bottom = ##t
  %top-margin = 0.0\cm
  %bottom-margin = 1\cm
}


\score{
  \new StaffGroup \with { systemStartDelimiter = #'SystemStartBar  }
  <<
    \new PianoStaff
    <<
      \new Staff  \choral
      \new Staff  << \ttt \\ \bbb >>
    >>
    \new Staff   \mmm
  >>
  %\header { breakbefore = ##t }
  \layout{  }
  \midi {}
}
