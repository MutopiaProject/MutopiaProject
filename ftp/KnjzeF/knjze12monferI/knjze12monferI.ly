% Created on Tue Sep 25 2007
\version "2.11.33"
%#(set-global-staff-size 17)
\include "english.ly"

\paper {
  %#(set-paper-size "a4")
  %#(set-paper-size "letter")
  left-margin = 0.75 \in
  line-width = 7.0 \in
  between-system-padding = #2.0
  between-system-space = #2.0
  ragged-last-bottom = ##f
  ragged-bottom = ##t
}


\header {
  title = "Twelve Monferrine"
  subsubtitle = "No. 9."
  composer = \markup {
    \column {"Frantisek Max Knjze" "(1784-1840)"}
  }
  % MUTOPIA
  mutopiatitle = "Twelve Monferrine: No. 9"
  mutopiacomposer = "KnjzeF"
  mutopiapoet = ""
  mutopiaopus = ""
  mutopiainstrument = "Classical Guitar"
  date = "unk"
  source = "Boije collection #279"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Stan Sanderson"
  moreInfo = "The Boije collection is found at http://www.muslib.se/ebibliotek/boije/"
  publishDate = "2007-10-14"
  mutopiaId = "1072"
  tagline = \markup { \override #'(box-padding . 1.0) \override #'(baseline-skip . 2.7) \box \center-align { \small \line { Sheet music from \with-url #"http://www.MutopiaProject.org" \line { \teeny www. \hspace #-1.0 MutopiaProject \hspace #-1.0 \teeny .org \hspace #0.5 } • \hspace #0.5 \italic Free to download, with the \italic freedom to distribute, modify and perform. } \line { \small \line { Typeset using \with-url #"http://www.LilyPond.org" \line { \teeny www. \hspace #-1.0 LilyPond \hspace #-1.0 \teeny .org } by \maintainer \hspace #-1.0 . \hspace #0.5 Reference: \concat { \publishDate "/" \mutopiaId } } } \line { \teeny \line { This sheet music has been placed in the public domain by the typesetter, for details see: \hspace #-0.5 \with-url #"http://creativecommons.org/licenses/publicdomain" http://creativecommons.org/licenses/publicdomain } } } }
}

%% Source
%% Boije collection # 279
%% http://www.muslib.se/ebibliotek/boije/
%%
%% Praga presso Marco Berra.
%% Fra. Max Knjze (also spelled Kniže) was born
%% 7 Sep 1784 in Dralielcice, near Beroun, Bohmen.
%% He died 23 Jul 1840 in Prague, Czechoslovakia.
%% He was a guitarist, composer and conductor.
%%



%%%% shortcuts
%  fingering orientations
sfol = \set fingeringOrientations = #'(left)
sfor = \set fingeringOrientations = #'(right)
sfod = \set fingeringOrientations = #'(down)
sfou = \set fingeringOrientations = #'(up)

%  string number orientations
ssnol =  \set stringNumberOrientations = #'(left)  %(down right up)
ssnou =  \set stringNumberOrientations = #'(up)
ssnod =  \set stringNumberOrientations = #'(down)
ssnor =  \set stringNumberOrientations = #'(right)

%  position indicators
II = \markup {\smaller "II"}
IIa = \markup {\smaller \hspace #2.0 \bold "CII"}
III = \markup {\smaller  "III"}
IV = \markup {\smaller  "IV"}
V = \markup {\smaller  "V"}
VII = \markup {\smaller  "VII"}
VIII = \markup {\smaller  "VIII"}
%% (alternates A)
loc = \markup{\smaller"loco."}
bpos = \markup{\smaller"2 pos:"}
cpos = \markup{\smaller"3 pos:"}
dpos = \markup{\smaller"4 pos:"}
epos = \markup{\smaller"5 pos:"}
gpos = \markup{\smaller"7 pos:"}
ipos = \markup{\smaller"9 pos:"}
eposd = \markup{\smaller\column{"5 pos:" "dol:"}}

%% dynamics per original
pP = \markup { \smaller \bold "pp"}
P = \markup { \smaller \bold "p"}
mF = \markup { \smaller \bold "mf"}
F = \markup { \smaller \bold "f"}
fF = \markup { \smaller \bold "ff"}
sF = \markup { \smaller \bold "sf"}

% miscellaneous and reminders
harm = \once \override NoteHead #'style = #'harmonic
octavado = \markup { \smaller \italic "arm. 12" }
octavados= \markup {\smaller\italic\column {"arm." "12" }}
%\mark \markup {\smaller \smaller \musicglyph #"scripts.segno"}
%\markup {\smaller \vcenter "to" \hspace #0.7 \smaller \vcenter \musicglyph #"scripts.coda"}
% \arpeggioUp \arpeggio
%segn = \markup { \smaller \vcenter "to" \hspace #0.7 \vcenter \smaller \musicglyph #"scripts.segno" }

%% End shortcuts




upper = {
  \set Staff.instrumentName=\markup{\larger\bold "Nº. 9  "}
  \relative c''{
    %% Note: vertically align volta brackets-  #5 is default
    %%		\override Staff.VoltaBracket #'minimum-space = #5.5

    \repeat volta 2 {
      \partial 8*4
      s8 \acciaccatura {\slurDown b'16} a8 gs a
      e4 <cs a>8 <d b> <e cs> <fs d> |
      <e cs>4 <cs a>8 <a' cs,> <gs b,> <fs a,> |
      e4 e8 ds8. cs16 ds8 |
      e4. \acciaccatura {\slurDown b'16} a8 gs a |
      <e cs>4 <cs a>8 <d b> <e cs> <fs d> |
      <e cs>4 <cs a>8
      <fs c>[ \glissando <a d,>] <a d,> |
      a4 <cs, a>8 <e cs> <d b> <b gs> |
      a4.

    }
    \repeat volta 2 {
      \partial 8*4
      s8 \acciaccatura {\slurDown fs'16} e8 ds e
      gs4 e8 d4 e8 |
      a4 e8 \acciaccatura {\slurDown d16} <cs a>8 <b gs> <cs a> |
      d4 d8 fs4 fs8 |
      b,4. \acciaccatura {\slurDown b'16} a8 gs a |
      e4 <cs a>8 <d b> <e cs> <fs d> |
      e4 <cs a>8 <fs c>[ \glissando <a d,>] <a d,> |
      a4 <cs, a>8 <e cs> <d b> <b gs> |
      a4.

    }


  }
}

middle = {
  \relative c'' {
    \override Staff.NoteCollision
    #'merge-differently-headed = ##t
    %% middle voice can interfere... use the following
    %		\override Stem #'length-fraction = #0.4
    \repeat volta 2 {
      \partial 8*4
      s8 \grace s16
      \stemDown s8*3 |
      s2.*5 |
      \grace s8 s2.
      \grace s8 s2.
      s4.
    }
    \repeat volta 2 {
      \partial 8*3
      s4.
      s2.*3
    }
  }
}

lower = {
  \relative c' {
    \override Staff.NoteCollision
    #'merge-differently-headed = ##t
    \repeat volta 2 {
      \partial 8*4
      s8 r4 r8
      <cs' a,>4 r8 a,4 r8 |
      a4 r8 r4 r8 |
      <b' gs b,>4 <b gs b,>8 <a fs b,>4 r8 |
      <b gs e,>4. r4 r8 |
      a,4 r8 a4 r8 |
      a4 r8 <a'ds,>[_\markup{\smaller\bold"glis."}
      \glissando <c fs,> ] <c fs,> |
      <e cs! e,,>4 r8 e,,4 e8 |
      a4.

    }
    \repeat volta 2 {
      \partial 8*4
      s8 r4 r8
      <d' b e,,>4_\sF r8 <d b e,,>4_\sF r8 |
      <cs a a,>4_\sF r8 r4 r8|
      <b d,>4 <b d,>8 <d b d,>4 <d b d,>8 |
      <gs, e,>4. r4 r8 |
      <cs a,>4 r8 a,4 r8 |
      a4 r8 <a'ds,>[_\markup{\smaller\bold"glis."} \glissando
      <c fs,>] <c fs,> |
      <e cs! e,,>4 r8 e,,4 e8 |
      a4.

    }
  }
}

staffClassicalGuitarI = \new Staff

%%%  this moves the fingering closer to the note than default
\with {
  \override Fingering #'padding = #0.2
}
{
  \time 6/8
  \key a \major
  %			\tempo 4 = 72
  %			\set Staff.instrumentName=\markup{\smaller\column{"Classical" "Guitar."}}
  \set Staff.midiInstrument="acoustic guitar (nylon)"
  %	\transposition c,
  <<
    \override Staff.NoteCollision
    #'merge-differently-headed = ##t
    \new Voice = A { \voiceOne  \upper }
    %			\new Voice = B { \voiceTwo  \middle }
    \new Voice = C { \voiceFour  \lower }
  >>
  %		\bar "|."  %% End the piece if no repeat at end
}

\score {
  \staffClassicalGuitarI
}


\layout  {
  \context {
    \Voice
%%% provides thicker glissando and moves closer to notes
    \override Glissando #'thickness = #3
    \override Glissando #'gap = #0.05

%%% adjust fingering size, distance from note
    \override Fingering #'font-size = #-6
    \override Fingering #'padding = #0.3
  }
  \context {
    \Score
    \override MetronomeMark #'extra-offset = #'(-9 . 0)
    \override MetronomeMark #'padding = #'3
  }

}


\score {
  \unfoldRepeats
  \staffClassicalGuitarI
  \midi {
    \context {
      \Score
      tempoWholesPerMinute = #(ly:make-moment 120 4)
    }
  }
}
