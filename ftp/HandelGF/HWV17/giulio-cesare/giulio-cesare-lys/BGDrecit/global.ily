\time 4/4
\key c \major

s1 
s1*4
\override Staff.TimeSignature.transparent = ##t
\set Score.measureLength = #5/4 
s2 

s2. 
\set Score.measureLength = #4/4 s1*4
\set Score.measureLength = #5/4 s1 s4
\bar "|."
