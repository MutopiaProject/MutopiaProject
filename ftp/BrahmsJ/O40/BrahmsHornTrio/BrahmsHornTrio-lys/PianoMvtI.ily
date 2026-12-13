\include "defs.ily"

funkyPart = \relative c'
{
  \repeat unfold 2
  {
    \times 2/3 {r8 ces( ces,)} \times 2/3 {r8 bes'( bes,)} |
    \times 2/3 {r8 a'( a,)} \times 2/3 {r8 bes'( bes,)} |
  }

  \clef treble
  <<
    {
      \times 2/3 {
        \revert Rest #'direction
        \revert MultiMeasureRest #'staff-position r8
        bes''8 \tieNeutral <f bes, aes>~
      } <f bes, aes>4
    }
    \\
    {\times 2/3 {s8 \tieUp bes4~} \stemUp bes4}
  >> |
  r8*2/3 <<
    \tupletTransparent
    {\times 2/3 {bes8 \tieNeutral <d, bes aes>~} <d bes aes>4}
    \\
    {\times 2/3 {\tieUp bes'4~} \stemUp bes4}
  >> |
  r8*2/3 <<
    \tupletTransparent
    {\times 2/3 {bes8 \tieNeutral <ees, bes>~} <ees bes>4}
    \\
    {\times 2/3 {\tieUp bes'4~} \stemUp bes4}
  >> |
  r8*2/3 <<
    {\times 2/3 {ees4~} ees4}
    \\
    \tupletTransparent
    {\times 2/3 {ees8 <bes g ees>~} <bes g ees>4}
  >> |
  r8*2/3 <<
    {\times 2/3 {ees4~} ees4}
    \\
    \tupletTransparent
    {\times 2/3 {ees8 <bes ees,>~} <bes ees,>4}
  >> |
  r8*2/3 <<
    {\times 2/3 {ees4~} ees4}
    \\
    \tupletTransparent
    {\times 2/3 {ees8 <aes, ees>~} <aes ees>4}
  >> |
  r8*2/3 <<
    {\times 2/3 {ces4~} ces4}
    \\
    \tupletTransparent
    {\times 2/3 {ces8 <ees, ces>~} <ees ces>4}
  >> |
  r8*2/3 <<
    {\times 2/3 {bes'4~} bes4}
    \\
    \tupletTransparent
    {\times 2/3 {bes8 <ees, bes>~} <ees bes>4}
  >> |
  r8*2/3 <<
    {\times 2/3 {ees4~} ees4}
    \\
    \tupletTransparent
    {\times 2/3 {ees8 bes~} bes4}
  >> |
  \clef bass
  r8*2/3 <<
    {\times 2/3 {bes4~} bes4}
    \\
    \tupletTransparent
    {\times 2/3 {bes8 ges~} ges4}
  >> |
  r8*2/3 <<
    {\times 2/3 {ees'4~} ees4}
    \\
    \tupletTransparent
    {\times 2/3 {ees8 <bes f>~} <bes f>4}
  >> |
  r8*2/3 <<
    {\times 2/3 {d4~} d4}
    \\
    \tupletTransparent
    {\times 2/3 {d8 <bes f>~} <bes f>4}
  >> |
  \repeat unfold 4 {
    r8*2/3 <<
      {\times 2/3 {ees4~} ees4}
      \\
      \tupletTransparent
      {\times 2/3 {ees8 ees,~} ees4}
    >> |
  }
}

pianoRightMvtI = \relative c''
{
  %2/4
  \key ees \major
  \partial 4 r4 |
  r <bes d, bes aes>^.^( |
  r <bes f bes, aes>^.) |
  r <bes d, bes aes>^.^( |
  r <bes f d bes>^.) |
  r <bes ees, bes>^.^( |
  r <g ees bes>^.) |
  r <f ees bes>^.^( |
  r <f d bes>^.) |

  r <bes d, bes aes>^.^( | %repeat of beginning chords
  r <bes f bes, aes>^.) |
  r <bes d, bes aes>^.^( |
  r <bes f d bes>^.) |
  r <bes ees, bes>^.^( |
  r <g ees bes>^.) |
  r <f ees bes> |
  r <f d bes>( | ces bes | a bes)
  ces( bes | a bes) |

  r <bes' f bes, aes>^.^( |
  r <bes d, bes aes>^.) |
  r <bes f d bes>^.^( |
  r <bes ees, bes>^.) |
  r <bes ees, bes>^.^( |
  r <bes, ges>^.) |
  r <ees bes f>^.^( |
  r <d bes f>^.) |

  %A
  << bes'2 \\ {r8 <ees, bes>4 <ees bes>8} >> |
  << aes2 \\ {r8 <ees c>4 <ees c>8} >> |
  r8 << {g-.[( g-. aes]-.)} \\ {<ees bes>[ <ees bes> <ees c>]} >> |
  << {bes'4( f)} \\ {<f bes,>4 bes,8 d} >> |
  r8 <aes' ees>4 <aes ees>8 |
  r8 <aes f>4 <aes f>8 |
  r8 <g ees>4 <g ees>8 |
  r8 <ges ees>4 <ges ees>8 |
  r8 <f d>4 <f d>8 |
  r8 <aes ees>4 <aes ees>8 |
  r8 <bes ges des>4 <aes ees ces>8 |
  <ges des aes>4 <f des> |
  r8 <bes ges des>4 <des ges, des>8 |
  <ees ges, ees>4 <aes, ges ees> |
  r8 <des bes>4 <ces aes>8 |
  r8 <ces aes>4 <bes aes>8 |
  r8 <ges' ges,>[-.( <ges ges,>-. <bes bes,>]-.) |
  <ces ees, ces>4( <f, f,>) |
  r8 <ees ees,>[-.( <ees ees,>-. <f f,>]-.) |
  <ees ees,>[-.( <des des,>-. <des des,>-. <ees ees,>]-.) |
  <des des,>4( <ces ces,>~) |
  <ces ces,>( <bes bes,>) |
  r8 <aes aes,>[-.( <aes aes,>-. <bes bes,>]-.) |
  <aes aes,>[-.( <ges ges,>-. <ges ges,>-. <aes aes,>]-.) |
  <ges ges,>4( <f f,>~ |
  <f f,> \clef bass <ees ees,>~) |
  <ees ees,>( <d d,>) |

  %B
  \times 2/3 {r8 bes( bes,)} \times 2/3 {r8 bes'( bes,)}
  \funkyPart

  \key bes \major
  %9/8
  r8 ees'( ees,) r <ees' c>( ees,) r <d' bes>( d,) |
  r <d' bes>( d,) r <f' d>( f,) r <c' aes>( f,) |
  r <c' aes>( ees,) r <aes' ees c>( aes,) r <g' ees bes>( g,) |
  r <f' d aes>( f,) r <ees' bes g>( ees,) r <bes' g>( ees,) |
  r <c' aes>( ees,) r <ees' aes,>( ees,) r <ees' bes>( g,) |
  r <d' aes>( f,) r <bes g>( ees,) r <bes' g>( ees,) |
  r <bes' g>( d,) r <d' bes>( g,) r \clef treble <bes' g>( d,) |
  r <bes' g>( ees,) r <g ees>( g,) r <ees' c>( g,) |
  \repeat unfold 2 { d'8( fis a) ees( g b d c g) | }
  f8( a c) fis,( a c f e c) |
  g8( bes d f ees bes g ees g) |
  <fis a,>4 r8 r <g'' g,>( ees <g g,> c, <ees ees,>) |
  <a, a,>4. r8 <g' g,>( ees <g g,> c, <ees ees,>) |
  <a, a,>4. r8 <ees' ees,>( aes, <c c,> fis, <a a,>) |
  <d d,>( bes <d d,> g, <bes bes,> ees, <g g,> c, ees) |
  <aes aes,>( f <aes aes,> d, <f f,> b, <d d,> g, b) |
  <ees ees,>( c <ees ees,> a, <c c,> fis, <a a,> d, <fis fis,> |

  %C
  \clef bass
  bes,,( d g) c,8( ees g bes a fis) |
  bes,( d g) c,( ees a c b f) |
  ees( g c) f,( aes c ees d b) |
  ees,( g c) f,( aes d <f g,> e bes) |
  \clef treble
  a( c fis) bes,( d g <bes c,> a e) |
  d( f b) ees,( g c <d e,> cis g) |
  <ees' f,>( \repeat unfold 3 {<d aes> <ees f,>} <d aes> <ees f,>) |
  <d fis,>( \repeat unfold 3 {<cis a> <d fis,>} <cis a> <d fis,>) |
  <cis a>( <bis fis> <cis a> <c fis,>[ <b g>])
  <c' a c,>( <d b d,> <ees c ees,> <f d f,>) |
  <g ees g,>4-. r8 <fis d fis,>4-. r8 r4. |
  r4. r4 << {cis,8~( cis4 d8)} \\ {r8 <a fis>4.} >> |
  << e'4. \\ <a, fis>4. >> r4 << {cis8~( cis4 d8)} \\ {r8 <bes g>4.} >> |
  << f' \\ <ces f,> >> r4 << {d8~( d4 ees8)} \\ {r8 <bes g>4.} >> |
  <<
    {aes'2.( g4.~ | g4. fis4)}
    \\
    {<d b aes>2.( <c g>4.~ | <ees g,> <a, fis>4)}
  >>
  r8 fis8( <a a,> fis |

  %D
  \repeat unfold 3 {<a a,> <fis ees>} <g g,> <d bes> <g g,>) |
  <ces ces,>( <f, d> \repeat unfold 2 {<ces' ces,> <f, d>} <bes bes,> <g d> <bes bes,>) |
  <d d,>( <ces aes> <d d,> <ces aes> <ees ees,> <ces aes> <f f,> <ces aes> <f f,> |
  <ces aes> <f f,> <ces aes> <ees ees,> <bes ges> <ees ees,>) <ais, e>( <cis cis,> <ais e> |
  <cis cis,> <ais e> <cis cis,> <fis, d> <b b,> <fis d>) <a a,>( <f c> <a a,> |
  <fis c> <a a,> <fis c> <g g,> <d bes> <g g,>) <ees bes>( <g g,> <ees c> |
  \repeat unfold 3 {<g g,> <d bes>} <fis a,> d <fis a,>) |
  g( bes, g' a d, a' bes d, <d' bes>) |
  <d bes>( ees, \repeat unfold 2 {<d' bes> ees,} <c' a> ees, <c' a>) |
  <bes g>( d, \repeat unfold 3 {<bes' g> d,} <bes' g>) |
  <a fis>( d, \repeat unfold 3 {<a' fis> d,} <a' fis>) |
  <bes g>( d, <bes' g> <a fis> d, <a' fis> g bes, d) |
  ees'( ees, \repeat unfold 3 {ees' ees,} ees') |
  ees,( ees' ees, d' d, d' cis, cis' cis,) |
  d'( d, d' cis, cis' cis, d' d, d') |
  ees,( ees' ees, d' d, d' cis, cis' cis,) |
  d'( d, d' cis, cis' cis, d' d, d') |
  R4.*3 |
  <bes' bes,>8( <aes f> \repeat unfold 3 {<bes bes,> <aes f>} <bes bes,>) |
  R4.*3 |
  \times 3/2 {<bes, bes,>8( <aes f>}
  \times 3/2 {<bes bes,> <aes f>}
  \times 3/2 {<bes bes,> <aes f>)} |

  %2/4 Tempo I
  \key ees \major
  \repeat unfold 2
  {
    \times 2/3 {r8 <bes bes,>( <aes f>} \times 2/3 {<bes bes,> <aes f> <bes bes,>)} |
  }
  \times 2/3 {r8 <bes bes,>( <aes d,>} \times 2/3 {<bes bes,> <aes d,> <bes bes,>)} |
  \times 2/3 {r8 <bes bes,>( <f d>} \times 2/3 {<bes bes,> <f d> <bes bes,>)} |
  \times 2/3 {r8 <bes bes,>( <g ees>} \times 2/3 {<bes bes,> <g ees> <bes bes,>)} |
  \times 2/3 {r8 <g bes,>( ees} \times 2/3 {<g bes,> ees <g bes,>)} |
  \times 2/3 {r8 <f bes,>( ees} \times 2/3 {<f bes,> ees <f bes,>)} |
  \times 2/3 {r8 <f bes,>( d} \times 2/3 {<f bes,> d <f bes,>)} |

  %E
  \times 2/3 {<bes' bes,>( <aes f> <bes bes,>} \times 2/3 {<g e> <bes bes,> <aes f>} |
  \times 2/3 {<bes bes,> <aes f> <bes bes,>} \times 2/3 {<g e> <bes bes,> <aes f>)} |
  \times 2/3 {<bes bes,>( <aes f> <bes bes,>} \times 2/3 {<aes d,> <bes bes,> <aes d,>)} |
  \times 2/3 {<aes aes,>( <f d> <aes aes,>} \times 2/3 {<d, bes> <f f,> <d bes>} |
  \times 2/3 {<f f,> <d bes> <f f,>} \times 2/3 {<d bes> <ees ees,> <d bes>)} |
  \times 2/3 {<ees ees,>( <bes g> <ees ees,>} \times 2/3 {<bes g> <c ees,> <bes g>)} |
  \times 2/3 {<c ees,>( <bes f> <c ees,>} \times 2/3 {<a f> <bes ees,> <a f>} |
  \times 2/3 {<bes d,> <a f> <bes d,>} \times 2/3 {<aes f> d, bes)} |
  \clef bass
  \funkyPart

  %9/8
  \key des \major
  r8 ees( ees,) r <ges' ees>( ges,) r <f' des>( f,) |
  \clef treble
  r <f' des>( f,) r <aes' f>( aes,) r <ees' ces>( aes,) |
  r <ees' ces>( ges,) r <ces' ges ees>( ces,) r <bes' ges des>( aes,) |
  r <aes' f ces>( aes,) r <ges' des bes>( ges,) r <des' bes>( ges,) |
  r <ees' ces>( ges,) r <ges' ces,>( ges,) r <ges' des>( bes,) |
  r <f' ces>( aes,) r <des bes>( ges,) r <des' bes>( ges,) |
  r <des' bes>( f,) r <f' des>( bes,) r <des' bes>( f,) |
  r <des' bes>( ges,) r <bes ges>( bes,) r <ges' ees>( bes,) |
  r <f' c>( a,) r <aes' des,>( aes,) r <des' aes>( des,) |
  r <des' bes>( des,) r <bes' ges>( des,) r <bes' ges>( bes,) |
  r <bes' ges>( bes,) r <ges' ees>( bes,) r <ges' ees>( bes,) |
  r <f' c>( a,) r8 a'( <c c,> a < c c,> a) |

  %F
  <c c,>( <a ges> <c c,> <a ges> <c c,> <a ges> <bes bes,> <f d> <bes bes,>) |
  <eeses eeses,>( <aes, f> <eeses' eeses,> <aes, f> <eeses' eeses,> <aes, f> <d d,> <bes g> <d d,>) |
  <eis eis,>( <d b> <eis eis,> <d b> <fis fis,> <d b> <gis gis,> <d b> <gis gis,> |
  <d b> <gis gis,> <d b> <fis fis,> <cis a> <fis fis,>) <cis g>( <e e,> <cis g> |
  <e e,> <cis g> <e e,> <a, f> <d d,> <a f>) <c c,>( <a ees> <c c,> |
  <a ees> <c c,> <a ees> <bes bes,> <f des> <bes bes,>) <ges d>( <bes bes,> <ges ees> |
  <bes bes,> <f des> <bes bes,> <f des> <bes bes,> <f des> <a c,> f <a c,>) |
  bes( des, bes' c f, c' des f, <f' des>) |
  <f des>( ges, <f' des> ges, <f' des> ges, <ees' c> ges, <ees' c>) |
  f,( <des' bes> f, <des' bes> f, <des' bes> f, <des' bes> f,) |
  <c' a>( f, <c' a> f, <c' a> f, <c' a> f, <c' a>)

  %G
  <des bes>( f, <des' bes> <c a> f, <c' a> bes des, f) |
  ges'( ges, ges' ges, ges' ges, ges' ges, ges') |
  \repeat unfold 2
  {
    ges,( ges' ges, f' f, f' e, e' e, |
    f' f, f' e, e' e, f' f, f') |
  }
  R4.*3 |
  <des' des,>8( <ces aes> <des des,> <ces aes> <des des,> <ces aes> <des des,> <ces aes> <des des,>) |
  R4.*3 |
  \times 3/2 {<des, des,>8( <ces aes>}
  \times 3/2 {<des des,> <ces aes>}
  \times 3/2 {<des des,> <ces aes>)} |

  %2/4
  \key ges \major
  r4 <des aes ces,>^.( |
  r <ces aes des,>^.)
  r <des f, ces>^.( |
  r <aes f des>^.)
  r <des ges, des>^.( |
  r <bes ges des>^.)
  r <aes ges des> |
  r <aes f des> |
  r8 eeses4( des8) |
  r8 c4( des8) |
  r8 <eeses' eeses,>4( <des des,>8) |
  r8 c,4( des8) |
  r8 fes4( ees8) |
  r8 d4( ees8) |
  r8 <fes' fes,>4( <ees ees,>8) |
  r8 d,4( ees8) |
  r8 <ges' ges,>4( <f f,>8) |
  r8 e,4( f8) |
  r8 d4( ees8) |
  r8 c4( des8) |

  %H
  \times 2/3 {r8 des( <ces' f,>)} \times 2/3 {r8 des,( <ces' ges>)} |
  \times 2/3 {r8 des,( <ces' aes>)} \times 2/3 {r8 des,( <ces' ges>)} |
  \times 2/3 {r8 des,( <c' aes f>)} \times 2/3 {r8 des,( <des' aes f>)} |
  \times 2/3 {r8 des,( <ees' bes ges>)} \times 2/3 {r8 ges,( <fes' ces>)} |
  \times 2/3 {r8 fis,( <e' ais,>)} \times 2/3 {r8 fis,( <dis' a>)} |
  \times 2/3 {r8 fis,( <e' ais,>)} \times 2/3 {r8 fis,( <e' b>)} |
  \times 2/3 {r8 fis,( <eis' cis ais>)} \times 2/3 {r8 fis,( <fis' cis>)} |
  \times 2/3 {r8 a,( <fisis' b,>)} \times 2/3 {r8 a,( <gis' dis b>)} |
  \times 2/3 {r8 gis,( <gis' e b>)} \times 2/3 {r8 ais,( <ais' e>)} |
  \times 2/3 {r8 b,( <b' e,>)} \times 2/3 {r8 gis,( <gis' e>)} |
  \times 2/3 {r8 e,( <e' a,>)} \times 2/3 {r8 e,( <e' gis,>)} |
  \times 2/3 {r8 gis,( <gis' e b>)} \times 2/3 {r8 ais,( <ais' e>)} |
  \times 2/3 {r8 b,( <b' e,>)} \times 2/3 {r8 gis,( <gis' d>)} |
  \times 2/3 {r8 d,( <d' aes>)} \times 2/3 {r8 d,( <bes' aes>)} |

  \key ees \major
  \repeat unfold 2
  {
    \times 2/3 {d8( d' aes} \times 2/3 {bes, bes' f} |
    \times 2/3 {aes, aes' d,} \times 2/3 {f, f' bes,)} |
  }
  \repeat unfold 2
  {
    \times 2/3 {ees( ees' bes} \times 2/3 {des, des' g,} |
    \times 2/3 {bes, bes' ees,} \times 2/3 {g, g' des)} |
  }
  \times 2/3 {aes( aes' ees} \times 2/3 {c, c' ees,} |
  \times 2/3 {bes bes' ees,)} \times 2/3 {r ees( ees,)} |
  \times 2/3 {aes( aes' ees} \clef bass \times 2/3 {ces, ces' ees,} |

  %I
  \times 2/3 {bes bes' ees,)} \times 2/3 {r ees'( ees,)} |

  \times 2/3 {r fes'( fes,)} \times 2/3 {r ees'( ees,)}
  \times 2/3 {r d'( d,)} \times 2/3 {r ees'( ees,)}

  \repeat unfold 2
  {
    \times 2/3 {r fes( fes,)} \times 2/3 {r ees'( ees,)}
    \times 2/3 {r d'( d,)} \times 2/3 {r ees'( ees,)}
  }
  \times 2/3 {r fes'( fes,)} \times 2/3 {r ees'( ees,)}
  \times 2/3 {r e'( e,)} \times 2/3 {r f'( f,)}
  \times 2/3 {r fis'( fis,)} \times 2/3 {r g'( g,)}
  \times 2/3 {r aes'( aes,)} \times 2/3 {r a'( a,)}
  r4 \clef treble s |
  r s |
  R2 |
  r4 <bes''' d, aes>~ |
  <bes d, aes> r |
  r4 #(set-octavation 1) <bes' d, aes>~ |
  <bes d, aes> #(set-octavation 0) <bes, d, aes>~ |
  <bes d, aes> <bes, d, aes> |
  r <ees, g,> |
  r <ees'' bes g ees> |
  r <ees bes g ees>\fermata |
}

pianoLeftMvtI = \relative c
{
  %2/4
  \key ees \major
  \clef bass
  \partial 4 r4 |
  r <bes bes,> |
  r <d bes d,> |
  r <f bes, f> |
  r <aes bes, aes> |
  r <g bes, g> |
  r <ees bes ees,> |
  r <bes bes,> |
  r <bes bes,> |

  r <bes bes,> | %repeat of beginning chords
  r <d bes d,> |
  r <f bes, f> |
  r <aes bes, aes> |
  r <g bes, g> |
  r <ees bes ees,> |
  r <bes bes,> |
  r <bes bes,>( | <ces ces,> <bes bes,> | <a a,> <bes bes,>) |
  <ces ces,>( <bes bes,> | <a a,> <bes bes,>) |

  r <d bes d,> |
  r <f bes, f> |
  r <aes bes, aes> |
  r <g bes, g> |
  r <ges bes, ges> |
  r <ees bes ees,> |
  r <bes bes,> |
  r <bes bes,> |

  %A
  \times 2/3 {r8 ees,,( ees'} \times 2/3 {bes'_4 ees g)} |
  \times 2/3 {r8 aes,,( aes'} \times 2/3 {c ees aes)} |
  \times 2/3 {r8 bes,,( bes'} \times 2/3 {ees g bes)} |
  \times 2/3 {r8 bes,,( bes'} \times 2/3 {d f bes)} |
  \times 2/3 {r8 c,,( aes'} \times 2/3 {c ees aes)} |
  \times 2/3 {r8 d,,( bes'} \times 2/3 {d f bes)} |
  \times 2/3 {r8 ees,,( bes'} \times 2/3 {ees g bes)} |
  \times 2/3 {r8 a,,( a'} \times 2/3 {ees' ges c)} |
  \times 2/3 {r8 bes,,( f'} \times 2/3 {bes d f)} |
  \times 2/3 {r8 ces,( aes'} \times 2/3 {ces ees aes)} |
  \times 2/3 {r8 des,,( bes'} \times 2/3 {des ges des)} |
  \times 2/3 {r8 des,( aes'} \times 2/3 {des f aes)} |
  \times 2/3 {r8 ges,,( ges'} \times 2/3 {des' ges bes)} |
  \times 2/3 {r8 ces,,( ces'} \times 2/3 {ees ges aes)} |
  \times 2/3 {r8 des,,( des'} \times 2/3 {ges bes des)} |

  \times 2/3 {r8 d,,( bes'} \times 2/3 {d f bes)} |
  \times 2/3 {r8 ees,,( bes'} \times 2/3 {ees ges ees')} |
  \times 2/3 {r8 aes,,,( aes'} \times 2/3 {ees' aes ces)} |
  \times 2/3 {r8 bes,,( bes'} \times 2/3 {ges' bes bes,)} |
  \times 2/3 {r8 bes,( bes'} \times 2/3 {f' aes bes,)} |
  \times 2/3 {r8 bes,( bes'} \times 2/3 {ees ges bes,)} |
  \times 2/3 {r8 bes,( bes'} \times 2/3 {des f bes,)} |
  \times 2/3 {r8 bes,( bes'} \times 2/3 {ces ees bes)} |
  \times 2/3 {r8 bes,( bes'} \times 2/3 {des bes) r} |
  \repeat unfold 3 {\times 2/3 {r8 bes,( bes')} \times 2/3 {r bes'( bes,)} |}

  %B
  r4 bes,( | ces bes | a bes) |
  ces( bes | a bes) |
  r4 <d' bes d,> |
  r <f bes, f> |
  r <g ees g,> |
  r <des' ees, des> |
  r <c ees, c> |
  r <ces ees, ces> |
  r <aes ees aes,> |
  r <g ees g,> |
  r <ges bes, ges> |
  r <ees bes ees,> |
  r <bes bes,> |
  r <bes bes,> |
  r ees, |
  r ees |
  r <d' d,> |
  r <d d,> |

  %9/8
  \key bes \major
  r4. c,4 r8 g'4 r8 |
  r4. bes,4 r8 f'4 r8 |
  r4. aes,4 r8 ees'4 r8 |
  f4 r8 g4 r8 ees4 r8 |
  r4. c4 r8 ees4 r8 |
  f4 r8 g4 r8 ees4 r8 |
  r4. bes4 r8 bes'4 r8 |
  r4. c,4 r8 c'4 r8 |
  \repeat unfold 2
  {
    <<
      { d8( fis a) ees( g b d c g) | }
      \\
      { d4. ees2. | }
    >>
  }
  <<
    { f8( a c) fis,( a c f e c) | }
    \\
    { f,4. fis2. | }
  >>
  g8( bes d f ees bes g ees g) |
  \repeat unfold 2
  {
    <d d,>( fis a) <c, c,>( <g' ees> b d c g) |
  }
  <f f,>( a c) <d, d,>( <a' fis> c f ees c) |
  <bes, bes,>( bes' d g, bes ees, g c, ees) |
  aes( f aes d, f b, d g, b) |
  ees( c ees a, c fis, a d, f) |

  %C
  << {bes,( d g)} \\ bes,4. >> c8( ees g bes a fis) |
  << {bes,8( d g) c,( ees a c b f)} \\ {bes,4. c d} >> |
  << {ees8( g c) f,( aes c ees d b)} \\ {ees,4. f2.} >> |
  << {ees8( g c) f,( aes d <f g,> e bes)} \\ {ees,4. f g} >> |
  << {a8( c fis) bes,( d g <bes c,> a e)} \\ {a,4. bes c} >> |
  << {d8( f b) ees,( g c <d e,> cis g)} \\ {d4. ees e} >> |
  <ees' f,>8( \repeat unfold 3 {<d aes> <ees f,>} <d aes> <ees f,>) |
  <d fis,>( \repeat unfold 3 {<cis a> <d fis,>} <cis a> <d fis,>) |
  <cis a>( <bis fis> <cis a> <c fis,>[ <b g>])
  <f f,> <f f,>( <ees ees,> <d d,>) |
  <c c,>4-. r8 <d a d,>4-. r8 r4. |
  R4.*3 |
  c4. r bes |
  aes r g4 r8 |
  f4 r8 d4 r8 ees4 r8 |
  c4 r8 d4 r8 r4. |

  %D
  <c' c,>2.( <bes bes,>4. |
  <aes aes,>2. <g g,>4.) |
  <f f,>( <ees ees,> <d d,>) |
  <ees ees,>2. <fis fis,>4. |
  <b b,>2. d,4. |
  g2. <c c,>4. |
  <d d,>2. d4. |
  <g bes, g>4.( <a d,> <bes g>4 <d bes>8) |
  <d bes c,>2.~( <c a c,>4.) |
  <bes g d>2.~ <bes g d>4. |
  <a fis d>2.~ <a fis d>4. |
  <bes g>4.( <a d,> <g bes,>4 <d g,>8) |
  <c c,>2. c,4. |
  d2.~ d4. |
  d'2.~ d4. |
  d,2.~ d4. |
  d'2.~ d4. |
  d,8( bes' d f aes bes \change Staff=RH \stemDown d f aes) \stemNeutral |
  \change Staff=LH
  R4.*3 |
  \times 3/2 {d,,,8( bes'} \times 3/2 {d f} \times 3/2 {aes d)} |
  R4.*3 |

  %2/4 Tempo I
  \key ees \major
  \repeat unfold 2 {r8 bes,,[-.( bes'-. d]-.) |}
  r8 f,[-.( bes-. f']-.) |
  r8 aes,[-.( bes-. aes']-.) |
  r8 g,[-.( bes-. g']-.) |
  r8 ees,[-.( bes'-. ees]-.) |
  \repeat unfold 2 {r8 bes,[-.( bes'-. d]-.) |}

  %E
  r4 bes,8-.( bes'-. |
  bes'-. bes,-.) d,-.( d'-. |
  bes'-. bes,-.) f-.( f'-. |
  bes-. bes,-.) aes-.( aes'-. |
  bes-. bes,-.) g-.( g'-. |
  bes-. bes,-.) ees,-.( ees'-. |
  bes'-. bes,-.) bes,-.( bes'-. |
  bes'-. bes,-.) bes,-.( bes'-.) |
  \repeat unfold 2 {ces,4( bes | a bes) |}
  r4 <d' bes d,>-._( |
  r4 <f bes, f>-.) |
  r <g ees g,> |
  r <des' ees, des> |
  r <c ees, c> |
  r <ces ees, ces> |
  r <aes ees aes,> |
  r <g ees g,> |
  r <ges ges,> |
  r <ees bes ees,> |
  r <bes bes,> |
  r <bes bes,> |
  \repeat unfold 4 {r ees, |}

  %9/8
  \key ges \major
  r4. ees4 r8 bes'4 r8 |
  r4. des,4 r8 aes'4 r8 |
  r4. ces,4 r8 ges'4 r8 |
  aes4 r8 bes4 r8 ges4 r8 |
  r4. ees4 r8 ges4 r8 |
  aes4 r8 bes4 r8 ges4 r8 |
  r4. des4 r8 des'4 r8 |
  r4. ees,4 r8 ees'4 r8 |
  f,4 r8 f'4 r8 f,4 r8 |
  ges,4 r8 ges'4 r8 ges'4 r8 |
  ees,,4 r8 ees'4 r8 ees'4 r8 |
  f,,4 r8 f'4 r8 r4. |

  %F
  <ees' ees,>2.( <des des,>4. |
  <ces ces,>2. <bes bes,>4.) |
  <gis gis,>( <fis fis,> <eis eis,>) |
  <fis fis,>2. <a a,>4. |
  <d d,>2. f,4. |
  <bes bes,>2. ees,4. |
  f2. f'4. |
  <bes des, bes>4.( <c f,> <des bes>4 <f des>8) |
  <f des ees,>2.~( <ees c ees,>4.) |
  <des bes f>2.~ <des bes f>4. |
  <c a f>2.~ <c a f>4. |

  %G
  <des bes>4.( <c f,> <bes des,>4 <f bes,>8) |
  <ees ees,>2. ees,4. |
  f2.~ f4. |
  f'2.~ f4. |
  f,2.~ f4. |
  f'2.~ f4. |
  f,8( des' f aes ces des \change Staff=RH \stemDown f aes ces) \stemNeutral |
  \change Staff=LH
  R4.*3 |
  \times 3/2 {f,,,8( des'} \times 3/2 {f aes} \times 3/2 {ces f)} |
  R4.*3 |

  \key ges \major
  %2/4
  r4 <des, des,> |
  r <f des f,> |
  r <aes des, aes> |
  r <ces des, ces> |
  r <bes des, bes> |
  r <ges des ges,> |
  r <des des,> |
  r des( |
  eeses des) |
  <c c,>( <des des,>) |
  eeses( des) |
  <c c,>( <des des,>) |
  fes( ees) |
  <d d,>( <ees ees,>) |
  fes( ees) |
  <d d,>( <ees ees,>) |
  <ges ges,>( <f f,>) |
  <e e,>( <f f,>) |
  <d d,>( <ees ees,>) |
  <c c,>( <des des,>) |

  %H
  <aes' aes,>( <ges ges,> |
  <f f,> <ees ees,>) |
  <d d,>( <ces ces,> |
  <bes bes,> <aes aes,>) |
  <fis fis,>
  <<
    {bis'( | cis b | ais) ais | b b |}
    \\
    {fis | fis2 | fis4( e | dis b) |}
  >>
  <e e,> <cis' e,>( |
  <e e,> <d e,> |
  <cis e,> <b e,>) |

  <e, e,> <cis' e,>( |
  <d e,> <b e,> |
  <bes e,> <bes aes f>) |

  \key ees \major
  \times 2/3 {bes,,8( f' bes} \times 2/3 {d, bes' d} |
  \times 2/3 {f, bes f'} \times 2/3 {aes, bes aes')} |

  \times 2/3 {bes,( f' bes} \times 2/3 {d, bes' d} |
  \times 2/3 {f, bes f'} \times 2/3 {aes, bes aes')} |

  \times 2/3 {g,,,( ees' g} \times 2/3 {bes, ees bes'} |
  \times 2/3 {des, ees des'} \times 2/3 {ees, bes' ees)} |

  \times 2/3 {g,( ees' g} \times 2/3 {bes, ees bes'} |
  \times 2/3 {des, ees des'} \times 2/3 {ees, bes' ees)} |

  \times 2/3 {c,( aes' c} \times 2/3 {aes, ees' aes} |
  \times 2/3 {g, ees' g)} ees,4 |

  \times 2/3 {ces8( aes' ces} \times 2/3 {aes, ees' aes} |

  %I
  \times 2/3 {g, ees' g)} <ees ees,>4( |
  <fes fes,> <ees ees,> |
  <d d,> <ees ees,>) |
  \repeat unfold 2 {fes,( ees | d ees) |}
  fes( ees | e f) |
  fis( g | aes a) |

  <<
    {
      \times 2/3 {bes8( bes' ees}
      \change Staff=RH
      \times 2/3 {g ees' bes')} |
    }
    \\
    {
      s4 \change Staff=LH r4 |
    }
  >>
  <<
    {
      \times 2/3 {bes,,,8( bes' f'}
      \change Staff=RH
      \times 2/3 {aes d bes')} |
    }
    \\
    {
      s4 \change Staff=LH r4 |
    }
  >>

  r4 \times 2/3 {ees,,,8( bes' ees} |
  \times 2/3 {g bes ees)} <f bes, ees,>4~ |
  <f bes, ees,> \times 2/3 {ees,8( bes' ees} |
  \clef treble
  \times 2/3 {g bes ees)} <f bes,>4~ |
  <f bes,> \clef bass <f, bes, ees,>~ |
  <f bes, ees,> <f, bes, ees,> |
  r4 <ees bes ees,> |
  r <g' ees bes g> |
  r <ees,, ees,> \fermata |
}
