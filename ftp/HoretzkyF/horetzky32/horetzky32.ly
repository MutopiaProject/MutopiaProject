% Entered on Nov 8, 2007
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
  title = "Nº. 32. German Air."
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
  publishDate = "2007-11-10"
  mutopiaId = "1122"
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
rit = \markup{\smaller\italic"ritart:"}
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
      \smaller\bold "Nº. 32  " \smaller\smaller\italic "MODERATO. "
    }
  }
  \repeat volta 2 {
    \partial 8*1 <fs d>8 |
    <a fs>8. <g e>16 <fs d>8 <a fs> |
    <g e>8. <fs d>16 <e cs>8 <g e> |
    <fs d>[ <d a> b <e g,>] |
    <<{d4}\\{\override Beam #'positions = #'(-3.2 . -3.3)fs,8 f}>>
    cs' <fs d> |
    %% segno
    <a fs>8. <g e>16 <fs d>8 <a fs> |
    <g e>8. <fs d>16 <e cs>8 <g e> |
    <fs d>[ <e b> <d fs,> <cs g>] |
    <cs g>4 d8
  }

  <fs d>8 |
  <e cs> <d b> cs4-> |
  <g' e>8. <fs d>16 <e cs>8 <g e> |
  <fs d> <fs d> <gs d> <gs d> |
  a4 r8 a |

  <a fs>8. <g e>16 <fs d>8 <a fs> |
  <g e>8. <fs d>16 <e cs>8 <g e> |
  <fs d>[ <e b> <d fs,> <cs g>] |
  <cs g>4 d8
}




lower = \relative c' {
  \override Staff.NoteCollision
  #'merge-differently-headed = ##t
  \set fingeringOrientations = #'(left)
  \repeat volta 2 {
    \partial 8*1 r8 |
    d4 d |
    a a |
    d8[ fs g e] |
    a,4 <e' a,>8 r |
    %% segno
    d4 d |
    a a |
    d8[ g, a a] |
    d a <fs' d>
  }
  r |
  a,4 a'8 a |
  a,4 a |
  d8 b e e, |
  <cs'' a> a, a'16 g fs e |

  d4 d |
  a a |
  d8[ g, a a] |
  d a <fs' d>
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
  %%	\unfoldRepeats
  \staffClassicalGuitar
  \midi {
    \context {
      \Score
      tempoWholesPerMinute = #(ly:make-moment 72 4)
    }
    \context {
      \Voice
      \remove "Dynamic_performer"
    }
  }
}
