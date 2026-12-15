\include "defs.ily"

hornNotes = \relative c''
{
  %6/8
  \transposition f
  \override Script.avoid-slur = #'inside
  r4._"(sans les Pistons)" r4\f \tuplet 3/2 {r16 g( d')} |
  c4.-^ g-^ |
  c,2.~-^\fp^\dimMolto | c~\pp | c~ |
  c8 r r r4 \tuplet 3/2 {r16\p g'( d')} |
  c4.-_( g-_ |
  c,2.~-_)_\dim | c2.~\pp |
  c4~ c16 r r4

  c8\(^(_\pEspress |
  g'4 g8-.) bes( c d) |
  e4( d8 c4) e8( |
  d4) e8( d c b |
  c4.)( g8)\) r

  c,8\(^( |
  g'4 g8-.) bes( c d) |
  e4( d8 c4) e8( |
  d4) e8( d c b |
  c4.~) c8\) r

  \once \override PhrasingSlur.positions = #'(3 . 0)
  c8\(( |
  g'4) g8( f4) f8( |
  e4) e8( f d f |
  e4) e8( c d e |
  d4.~) g,8\) r

  \once \override PhrasingSlur.positions = #'(3 . 0)
  c8\(( |
  g'4) g8( f4) f8( |
  e4) e8( f d f |
  e4) e8( d c b |
  c4.~) c8\) r

  c,8^\(( |
  ees4 ees8-.) ges8( aes bes) |
  c4( bes8 aes4)\) ees8\(( |
  e4) e8( g a b |
  c2.~)\) | c8 r r r4. |

  r4. r4 ees,8\(( |
  e4) e8( g a b |
  c2.~)\) | c~ |c8 r r r4. |

  r4. r4 \tuplet 3/2 {r16\mf g( d')} |
  %4/4
  c2-> g-> |
  c,4~-> \tuplet 3/2 {c16 r g'8-_( c-_}
  \tuplet 3/2 {d-_ c-_ d-_}
  \tuplet 3/2 {d-_ e-_ c-_} |
  \repeat unfold 2
  {
    e8.->(\> d16) c4~\! \breathe c16\< d-_( c-_ d-_ d-_ e-_ c-_ d-_) |
  }
  e2.->(\pocosfz c4\> |

  e2)\p r8 e-_(_\moltoEspress\< e-_ e-_) |
  \tuplet 3/2 {g-.->(\> f-. e-.} d4~)\!
  \tuplet 3/2 {d8 e-_( f-_}
  \tuplet 3/2 {d-_ e-_ f-_} |
  e8.-_) b16-.( e4-_) r8 e-_(\< e-_ e-_) |
  \tuplet 3/2 {g-.->(\> f-. e-.} d4~)\!
  \tuplet 3/2 {d8 e-_( f-_}
  \tuplet 3/2 {d-_ e-_ f-_} |
  \crescTextCresc
  f8.)\< c16-.( f4~--) f8. des16( f4~--) |

  %3/2
  f8. d16( f4~--) f8 e( g fis)
  \tuplet 3/2 {f[--( e-- ees]--}
  \tuplet 3/2 {c[-- bes-- aes]--} |

  %2/2
  g1~->)\mfp | g~ | g~ | g~ | g4 r r2 |
  R1*19 |

  %B
  r4 g(\p^"(avec les Pistons)" c d |
  g f8 e d4 e |
  c g e a |
  g f8 e d4 c |
  g1~-> |
  g8[) r8 a(_\pocoCresc b] c d e fis |
  g1~ |
  g8[) r d( e] fis g a b |
  c4) b8-. c-. a4-. d-. |
  c-. b8-. c-. a4-. d-. |
  c-. b-. a-. d-. |
  c-. b8-. c-. a4-. b8-. c-. |
  \crescTextCresc
  d2-> r4 g,->\< |
  \repeat unfold 2
  {
    d'2-> r4 g,-> |
  }
  d'2-> r4 g, |
  \tuplet 3/2 {d'4-.-^\mf^"(légèrement)" c-. b-.} \tuplet 3/2 {a-. b-. g-.} |
  \tuplet 3/2 {a-. b-. g-.} \tuplet 3/2 {a-. c-. e-.} |
  \tuplet 3/2 {d-. b-. c-.} \tuplet 3/2 {a-. b-. g-.} |
  \tuplet 3/2 {a-. f-. g-.} \tuplet 3/2 {e-. f-. d-.} |
  g,1~-> | g~ | g~ | g~ | g4 r r2 |
  R1*3 |

  %C
  r4 c\fRisoluto g' bes |
  f' ees8 d c4 d |
  bes g a c |
  bes a8 g f4 g |
  a1~ |
  a8[ r b,( cis] d e fis g |
  a1~ |
  a8[) r e( fis] g a b cis |
  d4) cis8-. d-. b4-. e-. |
  d4-. cis8-. d-. b4-. e-. |
  d-. cis-. b-. e-. |
  \tuplet 3/2 {d4-! cis-! d-!} \tuplet 3/2 {b-! cis-! d-!}
  fis1~-^ | fis~ |
  fis8[ r g e] c g e c |
  g1( |
  \clef bass
  \set Staff.middleCPosition = #-1
  c,4) r r2 |
  \clef treble
  R1*8 |

  %D
  r2 r4 \tuplet 3/2 {r8_\pDolce g''( d')} |
  c1( g c,~ c~ |
  c4) e(_\pocoCresc g c |
  c d c d |
  ees2.\> d4 |
  c1)\! |
  r4 d(\p c d |
  d_\pocoCresc ees c d |
  ees2.\> d4 |
  c1)\! |
  r4 d(_\pocoCresc c d |
  d ees c d |
  \dimTextDim
  dis1~->\> dis~ dis |
  \dimTextDim
  b dis~\p\> dis~ dis~^\markup{\italic perdendosi} dis~ | dis4)\! r r2 |

  dis1-_(\<^"(En echo)"_\markup{\smaller "(Doigtez un 1/2 ton au-dessus)"} | dis-_ | << dis-_) {s2. s4\!} >> |
  %légèrement retenu
  \tuplet 3/2 {fis2-_(\> e-_ dis-_} |
  cis1~)\! |
  \tuplet 3/2 {cis2 dis-_ e-_} |
  \tuplet 3/2 {cis2-_ dis-_ e-_} |
  dis2.~-_( dis8 ais |
  dis1~->) |
  dis4 r dis2-_(\< |
  dis-_ dis-_) |
  \tuplet 3/2 {fis2-_(\> e-_ dis-_} |
  cis1~)\! |
  \tuplet 3/2 {cis2( dis-_ e-_} |
  \tuplet 3/2 {cis2-_ dis-_ e-_} |
  e2.~ e8 b |
  e1~) |
  e2.~( e8 \breathe c\pp^"Ouvert" |
  e1~)( |
  \crescTextCresc
  e2.~\< e8 \breathe cis |
  e1~) |
  e2( dis |
  fis e) |
  %revenez
  \tuplet 3/2 {ees2-_ d-_ des-_} |
  \tuplet 3/2 {c2-_ bes-_ g-_} |
  d1~->\mfp |
  d4 r r2 |
  R1*6 |

  %E
  r4 d(\p g a |
  d c8 b a4 b |
  g d b e |
  d c8 b a4 g |
  \clef bass
  \set Staff.middleCPosition = #-1
  d1~ |
  d4) \clef treble g(_\pocoCresc c d |
  g1~) |
  g4 c,( g' a |
  d1~) \repeat unfold 5 {d1~} |
  d4 c8( bes) aes4-. bes-. |
  d-. c8( bes) aes4-. bes-. |
  \dimTextDim
  d1~->\> d~ d~ d~ |
  d4-.\! r d2-_(\p |
  d-_\> d-_ |
  ees2~\pp ees8) r r4 |
  R1*3_"Mettez la Sourdine" |

  %F
  r4\p ees,-._\markup{\italic "léger (en forçant un peu le son)"} aes-. bes-. |
  ees-. des8-. c-. bes4-. c-. |
  aes-. ees-. c-. f-. |
  ees-. des8-. c-. bes4-. aes-. |
  ees-. r r2 |
  r4 ges-. ces-. des-. |
  ges-. r r2 |
  r4 bes,-. ees-. f-. |
  bes-. r r des8(_\scherzando c |
  bes4-.) r r des8( c |
  bes4-.) r r cis8( b |
  a4-.) r r cis8( b |
  a4-.) r r c8( b |
  a4-.) r r c8(_\piuf bes |
  \crescTextCresc
  aes4-.) r r c8(\< bes |
  aes4-.) r r bes8( aes |
  g4-.)\f^"Ôtez la Sourdine" r r2 |
  R1*5 |

  %G
  r4 g-^_\piuf c-^ d-^ |
  g1~-^ |
  g2 e-^ |
  c-^ g4-^ e-^ |
  c1~-^ |
  c4 r r2 |
  r4 g'-^ c-^ d-^ | g1-^ |
  r4 f,-^ c'-^ d-^ | a'1-^ |
  r4 f,-^ c'-^ d-^ | aes'2.-^( g4) |
  fis1-> |
  d1-> |
  c1-> |
  a1-> |
  fis1-> |
  a1-> |
  c1-> |
  e1-> |
  g4(\f f8 e d4) e-. |
  c-. g-. e-. a-. |
  g4( f8 e d4) e-. |
  c-. g-. e-. a-. |
  g1~\fp | g~ | g2 r |
  r_\markup{\column{"(sans les" "Pistons)"}} g'_(\( | %TODO: I'm not totally happy with the slurs here

  %6/8
  bes4)_\espress bes8-.\) bes( c d |
  e4 d8 c4) e8( |
  d4) e8( d c b) |
  c4.~ c4 \breathe ees8( |
  d4.~ d4) ees8( |
  d4.~ d4) \breathe ees8( |
  d) ees( d~ d) e( d~ |
  d) e( d) e16( d) e( d) e( d) |
  \afterGrace d2._\mcresc\startTrillSpan {cis16[( d])\stopTrillSpan} |

  %2/2
  g4-!\f r r2 |
  R1*3 |
  r2^"(avec les Pistons)" f4-^_\ffmarcato e-^ |
  d2-^ e-^ |
  c-^ g-^ |
  e-^ a-^ |
  g1~-^ g~ g |
  a2-^ b-^ |
  c4-^ r \tuplet 3/2 {e,4(_\sempreff g) c} |

  %H
  \repeat unfold 2 {\tuplet 3/2 {c4 c c}} |
  c1~ c~ |
  c4 r \tuplet 3/2 {e,4( g) c} |
  \repeat unfold 2 {\tuplet 3/2 {c4 c c}} |
  c1~ c~ |
  c4 r \tuplet 3/2 {e,4( g) c} |
  \repeat unfold 10 {\tuplet 3/2 {c4 c c}} |
  \tuplet 3/2 {c g a} \tuplet 3/2 {b c d} |
  \tuplet 3/2 {e b c} \tuplet 3/2 {d e f} |
  g1~ | g2 r |
  <<
    {
      \tuplet 3/2 {r4 c,,\ff e} \tuplet 3/2 {g c e} |
      g4 g-^ a-^ b-^ |
      c-^ r r2 |
      c,4-^ r r2 |
      c,4-^ r r2\fermata |
    }
    \new Staff \with
    {
      \remove "Time_signature_engraver"
      fontSize = #-3
      \override StaffSymbol.staff-space = #(magstep -3)
    }
    \relative c'
    {
      \set Staff.alignAboveContext = "horn"
      \clef treble
      \tuplet 3/2 {r4^"ossia" c\ff e} \tuplet 3/2 {g c e} |
      g4 r g, r |
      c r r2 |
      c,4 r r2 |
      \clef bass
      \set Staff.middleCPosition = #-1
      c,4 r r2\fermata |
    }
  >>
}
