\version "2.12.2"

\include "defs.ily"

clarinetOneMvtII = \relative c''
{
  \transposition bes
  \key d \minor
  \partial 8 r8 |
  R2*8 |
  a2\p | a |
  a4 d8 d |
  d(\< b\> cis)\! r |
  bes4 r |
  \override DynamicTextSpanner #'dash-period = #-1.0
  \crescTextCresc
  bes8 r bes4~\<
  \dimTextDecresc
  bes8 bes(\> a g) |
  a8\p bes16. bes32 a8 r |

  %A
  R2*20 |
  c4(\p bes8 a) |
  g2 |
  bes4(\< a8 bes) |
  c8 r16. d32-.\f d4 |
  r4 d8-.(\p d-.) |
  d-. d( f-> d |
  cis) r r4 |
  a'4( g8 f) |
  \crescHairpin
  e4(\< a,~) |
  \dimHairpin
  a4.(\> gis8) |
  \crescTextCresc
  a8\! bes(\< a d |
  cis f e d) |
  \dimTextDecresc
  cis4(\> bes |
  a)\< a\sf |

  %B
  g4\p r |
  bes r |
  bes4.\< bes8 |
  a-.\f bes-. r d~\p |
  \crescHairpin
  \dimHairpin
  d d(\< cis)\> cis16.( e32) |
  d8\p r r4 |
  R2*3 |
  e4\p e8.. e32 |
  f4.(\sf\> e16 d) |
  d4(\p cis) |
  d8 r r4 |
  f4( e8.. d32) |
  d8 r r f(\sf |
  d) bes16.\f g32 e8-. a-. |
  d,-.\p r a'-. r |
  a-. r r 4 |

  %Maggiore
  \key d \major %D major makes more sense here than C major
  R2*10 |

  %C
  R2*18 |
  \crescTextCresc
  cis2\f\< |
  d4.\ff fis8-.\sf |
  d4. fis8-.\sf |
  d8-. fis-.\sf d8-. fis-.\sf |
  d8-. r r4 |
  R2*3 |

  %Minore
  \key d \minor
  \grace {s32*3}
  R2*16 |
  g2\f |
  ees\sf |
  fis4.\sf \afterGrace fis8(\trill {e32[ fis])} |
  g8 r r4 |
  R2*5 |

  %D
  g,4(\ff a8 bes) |
  c4.\sf bes8 |
  a( ees' d c) |
  bes2~ |
  bes8( d c bes) |
  f4(\ff g8 a) |
  bes4.(\sf a8) |
  g4( a8 bes) |
  c4.(\sf bes8) |
  a4( b8 cis) |
  d2~ |
  d16 bes-. c-. d-. e-. f-. g-. a-. |
  bes r r8 r4 |
  r16 cis,-. b-. cis-. d-. e-. f-. g-. |
  R2 |
  r4 r8 e8~ |
  e d16( c bes8\sf d~) |
  d c16( b a8\sf c~) |
  c8 b16( a gis8\sf b~) |
  b a16( b c8) c |

  %E
  c-. r r4 |
  R2*2 |
  r4 d4(\p |
  c8) r r4 |
  R2*11 |
  cis2~\ff |
  cis8 cis cis cis |
  cis r r4 |
  R2*4 |

  %F
  d,4\p \appoggiatura e8\( d16. cis32 d16. e32\) |
  f4( d8) r |
  a'4 g32( f16.) e32( d16.) |
  f4( e8) r |
  e4 e16.( f32 g16. a32) |
  bes2~\< |
  \dimTextDecresc
  bes8\> bes( a g) |
  a8\p bes16. bes32 a8 r |
  R2*4 |
  d4\p d8 d~ |
  \dimHairpin
  d4\< d8..(\sf\> gis,32) |
  a8\p r r4 |
  a4( g8 f) |
  \crescHairpin
  e4(\< a8) a'~ |
  a4.(\> gis8) |
  a8\! r r4 |
  R2*2 |
  \crescTextCresc
  r16 b,-.(\< c-. cis-. d-. dis-. e-. fis-.) |

  %G
  g8\p r \appoggiatura a,8\( g16. fis32 g16. a32\) |
  bes4( g8) r |
  cis4.\< bes'8 |
  a-.\f d,-. r d~\p |
  d d(\> cis) cis16.( a32) |
  a8\! r r4 |
  R2 |
  r4 r8 gis8~\> |
  gis8.( a16) a8\! r |
  e'4\f e8.. e32 |
  f4.(\sf\> e16 d) |
  d4(\p cis) |
  d8 gis,4(\> a8) |
  d4(\< cis8.. d32) |

  %H
  d8\f r r4 |
  R2*6 |
  << {s4\pp\< s\>} {aes'2(} >>
  g8)\! r r4 |
  R2*2 |
  r4 d(\pp |
  g,) r8. g16 |
  a4 r8. a16 |
  d,8 r r4 |
  r r8 cis'8(\p |
  d4 a8 c) |
  \crescTextCresc
  bes4(\< a8 g) |
  fis d' d d |
  d2\p\< |
  r4\! ees8\p r |
  r4 d8 r |
  R2 |
  r8 a4(_\mEspr bes8) |
  bes(\> cis,16) r\! r4 |
  r8 a'~ a16( bes) bes-.( bes-.) |
  bes8(\> cis,16) r\! r4 |
  R2*10 |
  r8 d'4\sf\> d8 |
  a4.\p\fermata
}

