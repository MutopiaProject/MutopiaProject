% Entered on Nov 10, 2007
\version "2.11.34"
%#(set-global-staff-size 17)

\paper {
  %	#(set-paper-size "a4")
  %	#(set-paper-size "letter")
  left-margin = 0.75 \in
  line-width = 7.0 \in
  between-system-padding = #2.0
  between-system-space = #2.0
  ragged-last-bottom = ##t
  ragged-bottom = ##f
}

\header {
  title = "Nº. 41. Scotch Air."
  subtitle = ""
  subsubtitle = "60 National Airs of Different Nations"
  composer = \markup{
    \column \right-align
    {\line {Felix Horetzky} 1796-1870}
  }
  meter = ""
  % MUTOPIA
  mutopiacomposer = "HoretzkyF"
  mutopiapoet = ""
  mutopiaopus = ""
  mutopiainstrument = "Classical Guitar"
  date = "unk"
  source = "Boije collection #268"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Stan Sanderson"
  moreInfo = "The Boije collection is found at http://www.muslib.se/ebibliotek/boije/"
  publishDate = "2007-11-14"
  mutopiaId = "1138"
  tagline = \markup { \override #'(box-padding . 1.0) \override #'(baseline-skip . 2.7) \box \center-align { \small \line { Sheet music from \with-url #"http://www.MutopiaProject.org" \line { \teeny www. \hspace #-1.0 MutopiaProject \hspace #-1.0 \teeny .org \hspace #0.5 } • \hspace #0.5 \italic Free to download, with the \italic freedom to distribute, modify and perform. } \line { \small \line { Typeset using \with-url #"http://www.LilyPond.org" \line { \teeny www. \hspace #-1.0 LilyPond \hspace #-1.0 \teeny .org } by \maintainer \hspace #-1.0 . \hspace #0.5 Reference: \concat { \publishDate "/" \mutopiaId } } } \line { \teeny \line { This sheet music has been placed in the public domain by the typesetter, for details see: \hspace #-0.5 \with-url #"http://creativecommons.org/licenses/publicdomain" http://creativecommons.org/licenses/publicdomain } } } }
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%% Source & comments
%%
%%  	Felix Horetzky was born in Horyszów Ruski, Poland, January 1, 1796.
%%	Little is known about he came to the guitar. He traveled to Vienna
%%	to study under master guitarrist, Mauro Giuliani. He traveled
%%  	extensively in Europe as a concert performer and teacher. He wrote
%%  	between 100 and 150 pieces for the guitar. He died in Edinburgh
%%  	on October 6, 1870.
%%
%%	This piece is from #268, "60 National Airs of Different Nations",
%%	in the Boije collection and is in the public domain.
%%
%%	<http://www.muslib.se/ebibliotek/boije/>
%%	Publisher: Chappell (London), no date given.
%%
%%	Carl Boije (1849-1923) was an amateur guitarist whose vast collection
%%	was donated to the State Library of Sweden after his death.
%%
%%	The dynamic markings for the most part follow the original score; obvious
%%	notation errors have been corrected.
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\include "english.ly"

%%%% shortcuts

dol = \markup { \smaller\italic "dolce."}
cres = \markup{\smaller\italic"cresc:"}
cress = \markup{\tiny\smaller\italic"cresc:"}
espr = \markup{\smaller\italic"espres:"}
rit = \markup{\smaller\italic"ritard:"}
atem = \markup{\smaller\italic"a tempo:"}
smz = \markup{\smaller\italic"smorz:"} % smorzando
showTup = {
  \override TupletNumber #'transparent = ##f
  \override TupletBracket #'transparent = ##f
}
hideTup = {
  \override TupletNumber #'transparent = ##t
  \override TupletBracket #'transparent = ##t
}
seg = \markup {\smaller \smaller \musicglyph #"scripts.segno"}
cod = \markup {\smaller \vcenter "to" \hspace #0.7 \smaller \vcenter \musicglyph #"scripts.coda"}
toseg = \markup { \bold \vcenter "to" \hspace #0.7 \vcenter \smaller \musicglyph #"scripts.segno" }
fin = \markup {\smaller \smaller \bold \italic "Fine."}
I = \once \override NoteColumn #'ignore-collision = ##t
sdu = \once \override Stem #'direction = #UP
sdd = \once \override Stem #'direction = #DOWN

%% End shortcuts


%%%%%%%%%%
%% Reminders
%
%    \once \override DynamicText #'extra-offset = #'(-3.75 . 5.5)
%    \once \override TextScript #'extra-offset = #'( 0.8 . -2.3 )
%    \once \override Stem #'length-fraction = #0.8
%    \once \override Beam #'positions = #'(-2.2 . -3.0)
%
%%%%%%%%%%

upper = \relative c''{
  \set Staff.instrumentName=\markup{
    \center-align
    {
      \smaller\bold "Nº. 41.  " \smaller\smaller\italic "ANDANTINO.  "
    }
  }
  \repeat volta 2 {
    \partial 8*1 d16. e32 |
    %% segno
    fs4 e8 d |
    e e fs16 e d e |
    fs4 <e a,>8 <d fs,> |
    fs16 e d cs d8
  }
  <fs d>16. <g e>32 |
  <<
    {a8 a a[ d16. b32]}\\
    {\override Stem #'length-fraction = #0.8 fs8 fs fs g}
  >> |
  <<
    {a a a}\\
    {\override Stem #'length-fraction = #0.8 fs fs fs}
  >> <fs d>16 <g e> |
  a8 a b16 c b16. a32 |
  g16 fs e d cs e a16. g32 |

  fs4 e8 d |
  e e fs16 e d e |
  fs4 <e a,>8 <d fs,> |
  fs16 e d cs d8
}


lower = \relative c' {
  \override Staff.NoteCollision
  #'merge-differently-headed = ##t
  \set fingeringOrientations = #'(left)
  \once \override DynamicText #'extra-offset = #'(-2.5 . 1.5)
  \repeat volta 2 {
    \partial 8*1 r8 |
    %% segno
    \once \override DynamicText #'extra-offset = #'(-2.5 . 1.0)
    d4_\p a'8 fs |
    <a cs,>4 <a a,> |
    d,2 |
    <b' g>8[ a16 <g a,>] <fs d>8
  }
  r8 |
  \once \override DynamicText #'extra-offset = #'(-2.5 . 1.5)
  d4_\f d |
  d d8 r |
  <fs' d> <e c> <ds b> <ds b> |
  <b e,>
  \once \override DynamicText #'extra-offset = #'(1.0 . 1.5)
  <bf g>_\sf a a, |

  \once \override DynamicText #'extra-offset = #'(-2.5 . 1.0)
  d4_\p a'8 fs |
  <a cs,>4 <a a,> |
  d,2 |
  <b' g>8[ a16 <g a,>] <fs d>8
}

staffClassicalGuitar = \new Staff  {
  \time 2/4
  \key d \major
  \set Staff.connectArpeggios = ##t
  \set Staff.midiInstrument="acoustic guitar (nylon)"
  <<
    \new Voice = A { \voiceOne  \upper }
    \new Voice = C { \voiceFour  \lower }
  >>
  \bar "||"   %%  "|."
}

\score {
  <<
    \staffClassicalGuitar
  >>
}

\layout  {
  \context {
    \Staff
    \consists Span_arpeggio_engraver
  }
}

\score {
  \unfoldRepeats
  \staffClassicalGuitar
  \midi {
    \context {
      \Score
      tempoWholesPerMinute = #(ly:make-moment 60 4)
    }
    \context {
      \Voice
      \remove "Dynamic_performer"
    }
  }
}
