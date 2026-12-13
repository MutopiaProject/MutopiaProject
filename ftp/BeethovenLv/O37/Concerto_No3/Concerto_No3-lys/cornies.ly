\version "2.19.46"

cornies = {
  \set Staff.instrumentName = \markup { \column { "Corni in Es." "(poi in C.)" } }
  \set Staff.midiInstrument = "english horn"
  \clef treble
  \key c \major
  \time 4/4
  R1 R1 R1 R1 <e' e''>2\p <e' e''>
  <e' e''>4.\sf <e' e''>8\staccato <e' e''>4\staccato <e' e''>\staccato
  <e' e''>4\staccato r <e' e''>\staccato r <e' e''>\staccato r4 r2 R1 R1 R1
  r4 << { d''2 d''4 e''2 } \\ { d''2\sf d''4 e'2 } >> r2
  r4 <e' e''>2\sf <e' e''>4
  <e' e''>4\staccato <d'' f''>\ff\staccato << { e''4\staccato } \\ { e''4 } >> <e' e''>4\staccato
  <e' e''>4 r r2 R1 R1 <e' e''>4\p r <e' e''> r <e' e''> r r2
  R1 R1 <g' d''>4\p r <g' d''> r
  <c' c''>2\f\staccato <e' e''>\staccato <g' g''>4. <g' f''>8 <g' e''>4 <g' d''>
  <e' c''>1\sf ~ <e' c''>4 r r2 R1 R1 <g' d''>1\sf ~ <g' d''>4 <g' d''> <g' d''> <g' d''>
  <c' c''>1\ff ~ <c' c''>4 <c' c''> <c' c''> <c' c''> <c' c''>1 ~ <c' c''>4 <c' c''> <c' c''> <c' c''>
  <g g'> <g g'>2.\sf ~ <g g'>4 <g g'>2.\sf ~ <g g'>4 <g g'>2.\sf ~ <g g'>4 <g g'>\sf <g g'> <g g'> ~
  <g g'>4 <g g'>2.\sf ~ <g g'>4 <g g'>2.\sf ~ <g g'>4 <g g'>2.\sf ~ <g g'>4 <g g'>\sf <g g'> <g g'>
  <g g'>4 r r2 r4 <<
    { g'4\staccato c''\staccato c''\staccato g'\staccato } \\
    { g'4\f c'\staccato c'\staccato g\staccato }
  >> r4 r <c' c''>\staccato
  <g g'>4\staccato r r <c' c''>\staccato <g g'>1\fp ~ <g g'>
  <c'' e''>2 <g' d''> <e' c''>2. <e' c''>4 <g' d''> <g g'>\staccato( <g g'>\staccato <g g'>\staccato)
  \tieUp <g g'>2( ~ <c' g'>4) r8 <c' c''>8 <c' c''>2 <c' c''>4 r <c' c''>2 <c' c''>4 r
  r4 <g' d''>( <c'' e''> <d'' f''>) <c'' e''>2( <g' d''>4) r4
  <e' e''>1\pp ~ <e' e''> << { c''4 } \\ { c''4 } >> r4 r2
  <e' e''>1\p <e' e''>1\p ~ <e' e''>1
  <e' e''>4\staccato( <e' e''>\staccato <e' e''>4\staccato <e' e''>4\staccato)
  <e' e''>2 ~ <e' e''>4 r4 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  <e' e''>1\f ~ <e' e''> ~ <e' e''>4 <e' e''> <e' e''> <e' e''>
  <c' c''>4\ff << { c''4 } \\ { c''4 } >> r <d'' f''> r4 <e' e''> r <e' e''> <e' e''> r r2 R1 R1
  r2 <e' e''>2\p ~ <e' e''>4 r r2 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  r4 <c' c''>_\markup { \italic "cresc." } <c' c''> <c' c''> <e' e''>2\f <e' e''>
  <e' e''>4\ff r r2 R1 R1 r4 r8 <e' e''>8\staccato <e' e''>4\staccato r8 <e' e''>\staccato
  <e' e''>4\staccato r8 <e' e''>\staccato <e' e''>4\staccato r8 <e' e''>\staccato <e' e''>4\staccato r r2 R1
  r2^\fermata r2 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  <e' e''>1\p ~ <e' e''>4 r4 r2 R1 R1 <g g'>1\p <c' c''>4 r r2 R1 <c' c''>2\ff\staccato <e' e''>2\staccato
  << { g''4.^\sf f''8\staccato e''4\staccato d''\staccato } \\ { g'4 g' g' g' } >> <e' c''>4 r r2 R1
  <c' c''>1\ff ~ <c' c''>4 <c' c''> <c' c''> <c' c''> <c' c''> r r2 R1 R1 R1 R1 R1
  <g g'>1\pp ~ <g g'>1 ~ <g g'>1 ~ <g g'>1 ~ <g g'>4 r r2 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  <c'' e''>2\p <g' d''> <e' c''>2. <e' c''>4 <g' d''> <g g'>\staccato( <g g'>\staccato <g g'>\staccato)
  <g g'>2( <c' g'>4) r4 R1 r2 r4 r8 <d'' f''> <c'' e''>4\f\staccato <c'' e''>\staccato <g' d''> <g g'> <g g'>2. r4 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  r2 r4 r8 <g' d''>8\p\staccato <c'' e''>4\staccato r r r8 <g' d''>8\staccato <c'' e''>4\staccato r4 r2 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  <e' c''>2\p <c'' e''> <e'' g''>4.\sf <d'' f''>8\staccato <c'' e''>4\staccato <g' d''>\staccato
  <e' c''>4\staccato r8 <g' d''>\staccato <e' c''>4\staccato r8 <g' d''>\staccato <e' c''>4\staccato r r2
  R1 R1 << { <g' d''>1\p ~ <g' d''> } \\ { s4 s4\< s2 s4\!\> s2 s4\! } >>
  <e' c''>4\f r r2 R1 r4 <e' c''> r << { c''4 } \\ { c''4 } >> r4 <c'' d''> r <g' d''>
  <c'' e''>1 ~ <c'' d''>2 <e' e''>2 ~ <e' e''>4 r r2_\markup { \bold "muta in C." } R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  \transposition c
  <g g'>1\p^\markup { "Cor. in C." } ~ <g g'> ~ <g g'> ~ <g g'> ~ <g g'>4 r r2 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  <c' c''>2\ff <c' c''> <c' c''>4.\sf <c' c''>8\staccato <c' c''>4\staccato <c' c''>\staccato
  <c' c''>4\staccato r8 <g g'>\staccato <c' c''>4\staccato r8 <g g'>\staccato <c' c''>4\staccato r4 r2
  <g' g''>2\ff <g' g''> <g' g''>4.\sf <g' g''>8\staccato <g' g''>4\staccato <g' g''>\staccato
  <g' g''>4\staccato r <g' g''>\staccato r <g' g''>\staccato r r2 R1 R1 R1 R1 R1 R1 R1 R1 R1
  R1 R1 R1 R1 <g g'>1^\p ~ <g g'> ~ <g g'> ~ <g g'> ~ <g g'>4 r8 <g' g''>8\pp <g' g''>4 r8 <g' g''>
  <g' g''>4 r8 <g' g''> <g' g''>4 r8 <g' g''> <g' g''>4 r r2 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  <c'' e''>2\p <g' d''> <e' c''>2. <e' c''>4 <g' d''>4 <g g'>\staccato( <g g'>\staccato <g g'>\staccato)
  <g g'>2. r8 <c' c''>8 <c' c''>2\sf ~ <c' c''>4 r8 <c' c''>8 <c' c''>2\sf ~ <c' c''>4 r8 <d'' f''>8
  <c'' e''>4\f\staccato <c'' e''> <g' d''> <g' g''> <g' g''>2. r4 R1 R1 R1 R1 R1 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 r2 r4 r8 <g' d''>8\p\staccato
  <c'' e''>4\staccato r r r8 <g' d''>\staccato <c'' e''>4\staccato r r2 R1 R1 R1
  r2 r4 r8 <g' g''>8\p\staccato <g' g''>4\staccato r4 r r8 <g' g''>\staccato <g' g''>4\staccato r r2 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 <e' c''>2\p <c'' e''> <e'' g''>4.\sf <d'' f''>8\staccato <c'' e''>4\staccato <g' d''>\staccato
  <e' c''>4\staccato r8 <g' d''>\staccato <e' c''>4\staccato r8 <g' d''>\staccato <e' c''>4\staccato r r2 R1 R1
  <g' d''>1\p\< ~ <g' d''>1\!\> <c'' e''>4\f\! r4 r2 <c' c''>1\p ~ <c' c''>4 <c' c''> <c' c''> <c' c''> <c' c''> r r2 R1 R1
  <g' g''>1\ff ~ <g' g''>1 ~ <g' g''>4 <g' g''> <g' g''> <g' g''>
  <c' c''>4\ff <c' c''>2  <c' c''>4 ~ <c' c''> <c' c''>2  <c' c''>4 ~ <c' c''>
  <c' c''>2  <c' c''>4 ~ <c' c''> <c' c''>2  <c' c''>4 ~ <c' c''>2\sf^\fermata r2^\fermata
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  <c' c''>1\ff <d'' f''>2 <g' d''> <c' c''>4 r <c' c''>4\staccato r r2 <c' c''>4\staccato r r2 <c' c''>4 r
  <c' c''>4 r <c' c''>4 r <c' c''>4 r r r8 r16 <c' c''>16\ff <c' c''>4 r r r8 r16 <c' c''> <c' c''>1^\fermata \bar "|."
}
