#(ly:set-option 'old-relative)
\version "2.12.3"
AltoViolaSpringThree =  {
  \clef alto
  \key e \major
  \time 12/8

  \mark "G"
  \relative b' {
    b1._"Allegro"^"Danza Pastorale" ~ |
    b1. ~ |
    b1. ~ |
    b1. ~ |
    % 5
    b1. ~ |
    b2. ~ b4. fis4_"Forte" dis8 |
    fis4 dis8  gis8. fis16 e8	e4 dis8  fis4 dis8 |
    fis4 dis8  gis8. fis16 e8	e4 dis8  b'4. |
    % 10
    a1. ~ |
    a4. dis,	b e |
    e2. 	b'4. e, |
    e2.	b4. r4 r8 |
    R1.*9 |
    gis'1. ~ |
    gis1. ~ |
    gis1. |
    gis4. e b' gis ~ |
    gis a gis2. |
    gis4._"Piano" e b' gis ~ |
    gis a gis2. |
    gis4._"Forte" cis 	cis8 ( b  cis)  cis ( b  a) |
    b2. ~ 	b8 ( a  b)  b ( a  gis) |
    dis2. b |
    dis b |
    fis'1. |
    gis4. fis fis r4 r8 |
    R1.*18 |
    r2.	fis8_"Piano" fis fis  fis fis fis |
    fis fis fis  fis fis fis 	b, b b  b b b |
    b b b  b b b 	fis' fis fis  fis fis fis |
    fis fis fis  fis fis fis 	fis fis fis  fis fis fis |
    fis fis fis  fis fis fis	b,4. r4 r8 |
    b4. r4 r8	b'2._"Forte" ~ |
    b1. ~ |
    b1. ~ |
    b2. 	\key e \minor b4. ~ b4 c8 |
    fis,2.	a4. ~ a4 b8 |
    e,2. ~ 	e4. c'4. |
    fis,4. ~ fis4 b8	b4. ~ b4 gis8 |
    e4. e4 a8	a4. ~ a4 fis8 |
    d4. ~ d4 g8	g4. ~ g4 e8 |
    c4. b4. 	a'4. fis4 dis8 |
    b4. e4. 	fis4. d4. |
    e2.	b4. dis4. |
    b4. e4. 	a4. fis4. |
    g4. e4. 	fis4. r4 r8 |
    R1.*7 |
    r2. 	\key e \major b2. ~ |
    b1. ~ |
    b1. ~ |
    b2. a2. ~ |
    a2. ~ a4. dis,4. |
    b4. e4. 	e2. |
    b'4. e,4.	e2. |
    b'4. b4. 	gis4. e4._"Piano" |
    e2.	b'4. e,4. |
    e2. 	b'4. b4. |
    gis1.^\fermata |
  }
  \bar "|."
}


%\score {
%\AltoViolaSpringThree
%}
