\bookpart {
\header {
	title=##f
	subtitle=##f
	composer =##f
	tagline = ##f
	} %header

\paper{
	oddFooterMarkup = \markup { \if \on-first-page 
		\fill-line { \fontsize #2 \override #'(baseline-skip . 3) {
						\column { "©2009 Martin Straeten"  "martin.straeten@gmx.de" \combine \null \vspace #4 }
								{ "Creative Commons Attribution-ShareAlike 3.0" }}}}
	} %paper

%titling
\markup \override #'(baseline-skip . 4) \column {
  \fill-line { \column { \combine \null \vspace #10
                         \fill-line { \abs-fontsize #26  \smallCaps "D i e t e r i c h   B u x t e h u d e" }
                         \fill-line { " " \postscript "-60 0 moveto 120 0 rlineto stroke" " " }
                        }}
  \fill-line { \column { \combine \null \vspace #8
                         \fill-line { \abs-fontsize #18  ""  }
                         \combine \null \vspace #1.5
                         \fill-line { \abs-fontsize #26 \bold \smallCaps "Alles was ihr tut, das tut im Namen Jesu"  }
                         \combine \null \vspace #1.5
                         \fill-line { \abs-fontsize #18 \italic "a9. C.A.T.B Con 5 Viole"  }
                         \combine \null \vspace #2
                         \fill-line { \abs-fontsize #18 "BuxWV 4" }
                         \combine \null \vspace #4
                         \fill-line { \abs-fontsize #14 \italic "based on the manuscript, Duben Collection" }
  						}}
}
}
\pageBreak

