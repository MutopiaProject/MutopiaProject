\version "2.26.0"
\include "definitions.ily"

% LESSON XXXVI. Prelude in D Major.

LessonXXXVIUpperA= \relative c{
  \key d \major
  \time 4/4
  \tempo "Allegro" 4 = 90
  \hideTempo
  \clef treble
  \change Staff = "lower"
  d4\rest \stemUp \tuplet 6/4{d16_1[ e fis g_1 a b]}
  \change Staff = "upper"
  \tuplet 6/4{cis d_1 e fis g_1 a} \stemNeutral
  \override TupletNumber.stencil = ##f
  \tuplet 6/4 {b[ cis d-1 e fis g-4]}|\noBreak
  \tuplet 6/4{a-5 g fis e d cis-4} \stemDown \tuplet 6/4 {b[ a g fis-3 e d]}
  \change Staff = "lower" \stemUp \tuplet 6/4{cis[ b a g fis-3 e]}
  \tuplet 6/4 {d-1[ e fis g-1 a b]}|
  \change Staff = "upper" \tuplet 6/4 {cis d-1 e fis g a}
  \stemDown \tuplet 6/4 {b[ cis d-1 e fis g-1]} \tuplet 6/4{ a[ b cis d-5 cis b]}
  \tuplet 6/4 {a[ g fis-3 e d cis-4]}|\noBreak
  \stemUp \tuplet 6/4 {b[ a g fis-3 e d]} \change Staff = "lower" \tuplet 6/4 {cis-4 b a g fis-3 e}
  d4 \change Staff = "upper" <b'' g e b>-1-2-4-5\arpeggio|
  <fis d a>2-1-2-4\arpeggio <g e cis a>-1-2-3-5\arpeggio|
  <fis d a>1-1-2-4\arpeggio|

}

LessonXXXVILowerA=\relative c,{
  \key d \major
  \time 4/4
  \clef bass
  d1|
  <cis' cis,>2. \stemDown <b b,>4|
  \stemUp <a a,><g g,><fis fis,>2|
  \ignoreClashNote
  <g g,>4<a a,> \stemDown <b b,> \stemNeutral <g g,>|
  <a a,>2 <e' cis a>_1_2_3\arpeggio|
  <d a d,>1\arpeggio|
  \bar "|."
}
