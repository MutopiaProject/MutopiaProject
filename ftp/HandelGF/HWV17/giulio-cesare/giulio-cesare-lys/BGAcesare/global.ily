\time 4/4
\key c \major
\scoreTempo \markup "Largo."
s1*12
\override Staff.TimeSignature.transparent = ##t
\set Score.measureLength = #5/4 s1 s4
\set Score.measureLength = #4/4
s1 s2 \key bes \major s2 s1*6
\set Score.measureLength = #5/4 s1 s4 
\set Score.measureLength = #4/4 s1*5
\set Score.measureLength = #5/4 s1 s4
\bar "|."
