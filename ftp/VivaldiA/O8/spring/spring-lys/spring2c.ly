#(ly:set-option 'old-relative)
\version "2.12.3"
AltoViolaSpringTwo =  {
  \clef alto
  \key cis \minor
  \time 3/4

  \mark "F"
  \relative cis' {
    r8_"Largo, si deve suonare sempre molto forte, e Strappato"^"Il Cane che grida" cis cis4 r |
    r8 cis cis4 r |
    r8 cis cis4 r |
    r8 gis gis4 r |
    r8 gis gis4 r |
    r8 gis gis4 r |
    r8 cis cis4 r |
    r8 cis cis4 r |
    r8 cis cis4 r |
    r8 b b4 r |
    r8 e e4 r |
    r8 a, a4 r |
    r8 dis dis4 r |
    r8 gis, gis4 r |
    r8 cis cis4 r |
    r8 cis cis4 r |		% dis would make more harmonic sense here
    r8 dis dis4 r |
    r8 gis, gis4 r |
    r8 gis gis4 r |
    r8 cis cis4 r |
    r8 cis cis4 r |
    r8 gis gis4 r |
    r8 cis cis4 r |
    r8 cis cis4 r |
    r8 fis fis4 r |
    r8 dis dis4 r |
    r8 gis gis4 r |
    r8 fis fis4 r |
    r8 cis cis4 r |
    r8 fis fis4 r |
    r8 gis, gis4 r |
    r8 gis gis4 r |
    r8 cis cis4 r |
    r8 a a4 r |
    r8 gis gis4 r |
    r8 gis gis4 r |
    r8 cis cis4 r |
    r8 cis cis4 r |
    cis2.^\fermata
  }
  \bar "||"
}


%\score {
%\AltoViolaSpringTwo
%}
