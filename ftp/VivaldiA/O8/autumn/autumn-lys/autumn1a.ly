\version "2.26.0"
ViolinoPrimoAutumnOne =  {
  \clef violin
  \key f \major
  \time 4/4

  \relative f'' {
    \mark "A"
    a8_"Allegro"^"Ballo e Canto dè Villanelli" a a bes	a4 a8 bes |
    a a a a 	bes4 a8 bes |
    a g16 a bes8 a 	g4 r |
    a,8_"Piano" a a bes	a4 a8 bes |
    a a a bes 	a4 a8 bes |  % 5
    a g16 a bes8 a 	g4 r |
    a'8_"Forte" a a c	d,4 d8 d |
    g g g bes 	c,4 c8 f |
    a8 a a bes	a a a bes |
    a a a bes 	a g16 a bes8 g |  % 10
    a4 r 	a,8_"Piano" a a bes |
    a a a bes 	a a a bes |
    a g16 a bes8 g 	f4 r  |
    R1*13 |
    r2	a'8_"Forte" a a bes |
    a a a bes 	a a a bes |
    a g16 a bes8 g 	a4 r  |
    a,8_"Piano" a a bes	a a a bes |  % 30
    a a a bes 	a g16 a bes8 g |
    \mark "B"
    a4 r 	r2 |
    R1*6 |
    a'8_"Forte" a a bes	a4 r |
    r2	a8 a a bes |  % 40
    a4 r	r16^"Vbriachi" g, b d g4 |
    r2	r16 f, a c f4 |
    r2	r16 e, gis b e4 |
    r2	d8_"Piano" ( c b  a) |
    gis ( f e  d)	gis,4 r |	% 45  (vivaldi had fes instead of f in all four parts, but modern editions agree on f)
    r16 a'_"Forte" cis e a4	r2 |
    e8_"Piano" ( d cis bes! 	a g f  e) |
    a,4 r	r16 d_"Forte" fis a d4 |
    r2	d,4 r |
    d4 r	r2 |  % 50
    R1 |
    r2	r16 d' a fis d4 |
    R1*4 |
    d'8_"Forte" d d ees	d4 d8 ees |
    d d d ees	c c c d |
    bes a16 bes c8 bes	a4 r8 fis' |
    g g g f 	ees ees ees ees |  % 60
    f f f ees	d d d d |
    ees ees ees d 	cis cis cis ees |
    f f f g 	f f f g |
    f f f g 	f e16 f g8 e |
    f4 r	f,8_"Piano" f f g |  % 65
    f f f g 	f f f g |
    f e16 f g8 e 	f4 r |
    r4 d_"Piano"	r d |
    r d 	r d |
    R1*7 |
    r2	g'8_"Forte" g g a |
    g4 g8 a 	g g g a |
    g4 g8 a 	g a16 g f8 e |
    d4 r8 e16 f 	g8 g4 e16 f |  % 80
    g8 g4 f16 e 	a8 g4 f16 e |
    a8 g4 a,16 bes	c8 c4 a16 bes |
    c8 c4 bes16 a	d8 c4 bes16 a |
    d8 c4 c16 d	ees8 ees4 d16 c |
    d8 d4 d16 e	f8 f4 e16 d |  % 85
    e8 e4 g16 a 	bes8 bes4 a16 g |
    a4 r	r2 |
    R1 |
    \mark "C"
    r2	c,8_"Piano e Larghetto" c c c |
    c c c c 	bes bes bes bes |  % 90
    bes bes bes bes	aes aes aes aes |
    aes? aes aes aes 	g g g g |  % vivaldi forgot accidental at start of measure
    aes aes aes aes	aes! aes aes aes |
    c_"Più Piano" c c c 	c c c c |
    bes bes bes bes	bes bes bes bes |  % 95
    aes aes aes aes	aes aes aes aes |
    g_"Pianissimo" g16 f g8 g	r g16 f g8 c |
    r c16 bes c8 c 	r c16 bes c8 f, |
    r f16 e f8 f 	r f16 e f8 bes |
    r bes16 aes bes8 bes	r bes16 aes! bes8 bes |  % 100
    r aes16 g aes!8 aes	r aes'!16 g aes!8 aes |
    r g16 f g8 g	r aes,!16 g aes!8 aes |
    r g16 f g8 g	r aes'!16 g aes!8 aes |
    r g16 f g8 g 	r aes,!16 g aes!8 aes |
    r g16 f g8 g	r2^\fermata |  % 105
    a'8_"Allegro molto" a a bes	a4 a8 bes |
    a a a bes	a4 a8 bes |
    a g16 a bes8 a 	g4 r |
    a8 a a c 	d,4 d8 d |
    g g g bes	c,4 c8 f |  % 110
    a a a bes	a a a bes |
    a a a bes 	a g16 a bes8 g |
    a4 r	a,8 a a bes |
    a a a bes 	a a a bes |
    a g16 a bes8 g	f2^\fermata  % 115
  }
  \bar "||"
}


%\score {
%\ViolinoPrimoAutumnOne
%}
