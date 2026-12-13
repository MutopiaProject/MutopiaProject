\version "2.19.46"

clarinetti = {
  \set Staff.instrumentName = \markup { \column { "Clarinetti" "in B" } }
  \set Staff.midiInstrument = "clarinet"
  \clef treble
  \key f \major
  \time 4/4
  R1 R1 R1 R1 R1 R1 R1 R1 R1 r4 <f' d''>2\sf <f' d''>4 <bes' d''>2 r2
  r4 <bes' g''>2\sf <bes' g''>4 <a' g''>2 r2 r4 <cis'' e''>2\sf <cis'' e''>4
  <d'' f''>4\staccato <bes' g''>4\ff\staccato <a' f''>\staccato <cis'' e''>\staccato <f' d''>4 r4 r2
  R1 R1 R1 R1 R1 R1 <e' g'>4\p r <e' g'> r <f' a'>\f r r2
  R1 <a' f''>1\sf ~ <a' f''>4 <a' f''> <a' f''> <a' f''>
  <<
    { g''2\staccato bes'\staccato d''4. c''8\staccato bes'4\staccato a'\staccato } \\
    { bes'2 bes' d''4. c''8 bes'4 a'4 }
  >>
  <g' bes'>1\sf ~ <g' bes'>4 <g' bes'> <g' bes'> <g' bes'>
  <<
    { a'2 c'' ees''2. a'4 bes'2 d'' f''2. b'4 c'' } \\
    { a'2\ff c'' ees''2. a'4 bes'2 d'' f''2. b'4 c'' }
  >> r4 r2 R1 R1 R1
  r4 <c'' c'''>2.\sf ~ <c'' c'''>4 <c'' c'''>2.\sf ~ <c'' c'''>4 <c'' c'''>2.\sf ~
  <c'' c'''>4 <c'' c'''>\sf <c'' c'''> <c'' c'''> <c'' c'''> r r2 R1
  r4 <f'' aes''>4\sf( <e'' g''>) <b' f''>\staccato
  <c'' e''>4\staccato <f'' aes''>4\sf( <e'' g''>) <f'' b''>\staccato
  <e'' c'''>1\fp( <f'' b''>2 <g'' bes''>)
  <c'' a''>2 << { g''8( a'' bes'' g'') f''2 c''4. } \\ { bes'2 a'2 ~ a'4. } >> <a' f''>8
  <e'' g''>4\staccato( <e'' g''>\staccato <e'' g''>\staccato <e'' gis''>\staccato)
  <e'' gis''>2( <f'' a''>4) r8 f'' \tieDown <f'' bes''>2( ~ <f'' a''>4) r8 f''
  <f'' d'''>2( ~ <f'' c'''>8) r8 <fis'' c'''>4( <g'' b''> <e'' bes''> <f''! a''> <d'' d'''>)
  <a' f''>2( <g' e''>8) <bes' d''>( <a' c''> <g' bes'>) <f' a'>4 r r2 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1
  <<
    { d''1 ~ d''1 ~ d''2 cis'' } \\
    { g'2\p( f' bes' a'_\markup { \italic "cresc."}) gis'( g') }
  >>
  <f' d''>4\f\staccato <g' e''>\staccato <f' d''>\staccato <e' cis''>\staccato <d' d''>4 r r2
  R1 R1 R1 R1 R1
  <e' cis''>2\f <cis'' e''> <e'' g''>4.\sf <d'' f''>8\staccato <cis'' e''>4\staccato <bes'! d''>\staccato
  <a' cis''>4\staccato <g' bes'>\staccato <f' a'>\staccato <e' g'>\staccato
  <d' f'>4\ff <f' d''> r <g' bes'> r <f' a'> r <d' cis''>
  <f' d''>4 <a' d''>\p\staccato( <a' d''>\staccato_\markup { \italic "con espress." }
  <a' d''>\staccato) <a' d''>2 <a' cis''>4.( <a' d''>8) <g' bes'>4 r r2 R1
  r4 <a' d''>4\p\staccato( <a' d''>\staccato <a' d''>\staccato) <a' d''>2 <a' cis''>4.( <a' d''>8)
  <d'' g''>2_\markup { \italic "cresc." } <d'' fis''>4.( <d'' g''>8) <cis'' e''>4\p r r2
  <cis'' e''>2 <d'' f''>4.( <e'' g''>8) <e'' g''>1_\markup { \italic "cresc." } <ees'' fis''>
  <<
    {
      d''1 ~ d''2\p( cis''2) d''4 e''4\rest e''2\rest
      bes'4.\sf a'8\staccato g'\staccato f'\staccato e'\staccato a'\staccato
      f'4 d''4\rest d''\pp d''4\rest e''4 d''4\rest a'4 d''4\rest
    } \\
    { d''4 r4 r2 R1 R1 R1 R1 R1 }
  >> r4 <f' d''>4_\markup { \italic "cresc." }
  <f' d''> <f' d''> <f' d''>2\f <e' cis''>
  <d' d''>2\ff <f' f''> <a' a''>4.\sf <g' g''>8\staccato <f' f''>4\staccato <e' e''>\staccato
  <d' d''>4 r8 << { a'8 d''4 } \\ { a'8 d''4 } >> r8 << { a'8 d''4 } \\ { a'8 d''4 } >> r8
  << { e''8\staccato f''4\staccato } \\ { cis''8 d''4 } >> r8
  << { cis''8\staccato d''4\staccato } \\ { cis''8 d''4 } >> r8
  << { e''8\staccato f''4\staccato } \\ { cis''8 d''4 } >> r8
  << { cis''8\staccato d''4\staccato } \\ { e'8 f'4 } >> r4 r2 <d' d''>4\ff r <d' d''> r
  <d' d''>2^\fermata r2 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 <f' f''>2\ff\staccato <a' a''>2\staccato
  <c'' c'''>4.\sf <bes' bes''>8\staccato <a' a''>4\staccato <g' g''>4\staccato <f' f''>4 r r2 R1
  <<
    { bes'2\staccato d''\staccato f''4.\staccato ees''8\staccato d''4\staccato c''\staccato b'4 } \\
    { bes'2\ff d'' f''4.\sf ees''8 d''4 c'' b'4   }
  >> r4 r2 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  << { r2 r4 c''4\p^\markup { "TUTTI" } a''2( g''8 a'' bes'' g'') f''2 c''4. } \\ { R1 c''2_\p bes' a' a'4. } >>
  <a' f''>8 <e'' g''>4\staccato( <e'' g''>\staccato <e'' g''>\staccato <e'' gis''>\staccato)
  <e'' gis''>2( <f'' a''>4) r R1 r2 r4 r8 <g'' bes''>8
  <f'' a''>4\f\staccato <f'' a''>\staccato <f'' a''>8( <e'' g''> <d'' f''> <e'' g''>)
  << { g''4.( gis''8 a''4) } \\ { e''2( f''4) } >> r4 R1 R1
  R1 R1 R1 R1 r4 <c'' f''>\staccato( <c'' f''>\staccato <c'' f''>\staccato) <c'' f''>2 <c'' e''>4.( <c'' f''>8)
  <bes' d''>4 r r2 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  <<
    {
      r2 a''4\rest a''8\rest bes''8\staccato\p a''4\staccato a''4\rest a''4\rest a''8\rest bes''8\staccato
      a''4\staccato a''8\rest g''8\staccato f''4\staccato f''8\rest ees''8\staccato
      d''4\staccato e''8\rest c''8\staccato bes'4\staccato e''8\rest c''8\staccato bes'4\staccato f''4\rest r2
    }
    \\ { R1 R1 R1 R1 R1 }
  >> R1 R1 R1 R1 R1 R1 R1 R1 R1
  <a' f''>2\p <f'' a''> <a'' c'''>4.\sf <g'' bes''>8\staccato <f'' a''>4\staccato <c'' g''>\staccato
  <a' f''>4\staccato r8 <c'' g''>\staccato <a' f''>4\staccato r8 <c'' g''>\staccato <a' f''>4\staccato r r2
  R1 R1 << { <bes' e''>1\p ~ <bes' e''> } \\ { s4 s4\< s2 s4\!\> s2 s4\! } >>
  <a' f''>4\f r r <<
    {
      d''4 ~ d''4. c''8\staccato bes'\staccato a'\staccato g'\staccato c''\staccato
      a'4 a''4 g''\rest f'' f''\rest g'' f''\rest c'' g''2\rest f''2 ~ f''2 e'' a'4
    } \\
    { d''4 ~ d''4. c''8 bes' a' g' c'' a'4 f'\rest f'2\rest R1 g'2\rest f''2 d'' e'' a'4  }
  >> r4 r2 <b' d''>2 <a' c''> R1 R1
  r4 <e' e''>2.\sf ~ <e' e''>4 <e' e''>2.\sf ~ <e' e''>4 <e' e''>2.\sf ~ <e' e''>4 <e' e''>2.\sf ~ <e' e''>4 r r2 R1 R1
  R1 R1 R1 R1 R1
  <e' e''>4 r r2 <e' e''>4 r r2 <e' e''>4 r r2 R1 R1 R1
  << { f''1 e''1 ~ e''4 } \\ { s4\< s4 s4 s8 s8\! s8\> s8 s4 s4 s4\! s4 } >> r4 r2 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 << { a'2\p( c'' ~ c''4 ees''4 d'' c'') bes'4 r r2 } \\ { R1 R1 R1 } >> R1
  R1 R1 R1 R1 R1 R1
  << { g'2\p( bes' d'' g'') aes''4 g''4\rest f''2\rest } \\ { R1 R1 R1 } >> r4 <bes' aes''>2 <bes' aes''>4
  <bes' g''>4 r4 r2 r4 <bes' g''>2 <bes' g''>4 <bes' aes''>4 r r2 r4 <bes' aes''>2 <bes' aes''>4
  r4 <bes' g''>2 <bes' g''>4 r4 <a' g''>2 <a' g''>4 r4 <a' f''>2 <a' f''>4 r4 <bes' ees''> r <b' d''>
  << { cis''4 } \\ { cis''4 } >> r4 r2 R1 R1 R1 R1 R1 R1
  << { f''2\rest g''2\<( aes''2\!\> g''4\! f''4\rest) } \\ { R1 R1 } >> R1 R1 R1
  <<
    { f''2\rest g''2( fis'' g'') ~ g''2 f''! ~ f'' e'' ~ e'' d'' ~ d'' cis'' } \\
    { R1 R1 R1_\markup { \italic "decresc." } R1 R1 R1 }
  >>
  <d' d''>2\ff <f' f''> <a' a''>4.\sf <g' g''>8\staccato <f' f''>4\staccato <e' e''>\staccato <d' d''>\staccato r8
  << { a'8\staccato d''4\staccato } \\ { a'8 d''4 } >> r8 << { a'8\staccato d''4\staccato } \\ { a'8 d''4 } >> r4 r2
  << { e'2 g' bes'4. a'8\staccato g'4\staccato f'\staccato e'\staccato } \\ { e'2\ff g' bes'4.\sf a'8 g'4 f' e' } >> r4 r2 R1
  R1 R1 <d'' f''>4\p\staccato r8 <d'' f''>\staccato <d'' f''>4\staccato r8 <d'' f''>\staccato <d'' f''>4\staccato r r2
  R1 R1 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  R1 R1 R1 R1 R1 R1 R1 R1 <d' d''>4\f r r2 R1 R1 R1 R1 R1
  <e' cis''>2\f <cis'' e''> <e'' g''>4. <d'' f''>8\staccato <cis'' e''>4\staccato <bes' d''>\staccato
  <a' cis''>4\staccato <g' bes'>\staccato <f' a'>\staccato <e' g'>\staccato
  <d' f'>4\ff <d'' f''>2 <d'' f''>4 ~ <d'' f''> <d'' f''>2 <d'' f''>4 ~ <d'' f''>
  <d'' f''>2 <d'' f''>4 ~ <d'' f''> <d'' f''>2 <d'' f''>4 ~ <d'' f''>2\sf^\fermata r2^\fermata
  R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1 R1
  <d'' f''>1\ff( <e'' g''>2) <cis'' e''> <f' d''>4 r <f' d''>\staccato r
  r2 <d'' f''>4\staccato r r2 <d' d''>4 r <a' a''>4 r <f' f''> r
  <f' d''>4 r r r8 r16 << { d''16 d''4 } \\ { d''16\ff d''4 } >> r4 r r8 r16 << { d''16 d''1^\fermata } \\ { d''16 d''1 } >>
  \bar "|."
}
