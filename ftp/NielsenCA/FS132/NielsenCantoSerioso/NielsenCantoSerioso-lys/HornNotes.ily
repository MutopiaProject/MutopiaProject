\include "defs.ily"

horn = \relative c'
{
  \set subdivideBeams = ##t
  \set Score.beatLength = \musicLength 8
  \transposition f
  R1*2 |
  g2.(^\p a4 |
  c4. e8 g4 \breathe a |
  g4. e8 c4 d |
  e) g2 \breathe f4( |
  e c g4. a8 |
  \clef bass
  \set Staff.middleCPosition = #-1
  e2~ e8) \breathe ees( d c |
  g'1^\< |
  g,~)^\f^\> |
  \dimTextDim
  g4\mf r \clef treble c''8-- e16-- c-- g8--^\> c16-- g-- |
  f2 e8-- g16-- e-- c8-- e16-- c-- |
  ees2( aes,~\! |
  aes~^\rall aes8) r r4 |

  R1
  aes8(\p c ees f ges16 aes bes8 \tuplet 3/2 {aes16 ges aes} \tuplet 3/2 {ges f ges} |
  f8) r r4 c8( f \tuplet 3/2 {bes,16 aes bes} \tuplet 3/2 {aes g aes} |
  g8) r \tuplet 3/2 {f'16( e f} \tuplet 3/2 {ees d ees} d4 g8) r |
  \tuplet 3/2 {r16 e'-.\< cis-.} \tuplet 3/2 {a-. e-. cis-.}
  \tuplet 3/2 {r16 fis'-. d-.} \tuplet 3/2 {a-. fis-. d-.}
  \tuplet 3/2 {r16 ees'-.\f\> bes-.} \tuplet 3/2 {ges-. ees-. bes-.}
  \tuplet 3/2 {ees16 ges-. bes-.} \tuplet 3/2 {bes-. bes-. bes-.\!} |
  \tuplet 3/2 {r16 c,-.\< e-.} \tuplet 3/2 {g-. c-. e-.}
  \tuplet 3/2 {r16 c,-. f-.} \tuplet 3/2 {a-. c-. f-.}
  \tuplet 3/2 {r16 a,,-.\f\> cis-.} \tuplet 3/2 {fis-. a-. cis-.}
  \tuplet 3/2 {a fis-. cis-.} \tuplet 3/2 {cis-. cis-. cis-.\!} |
  \tuplet 3/2 {cis-.\< cis-. cis-.} \repeat unfold 5 { \tuplet 3/2 {cis-. cis-. cis-.} } cis4(\f |
  \tuplet 3/2 {d16-.) d-. ees-.} \tuplet 3/2 {d-. ees-. d-.}
  \tuplet 3/2 {c16-. bes-. bes-.} \repeat unfold 3 { \tuplet 3/2 {bes-. bes-. bes-.} }
  \tuplet 3/2 {bes-. bes'-. bes-.} \tuplet 3/2 {bes-. bes-. bes-.} |
  \override TextSpanner.edge-text = #'("poco rall. " . "")
  \tuplet 3/2 {bes-.\fz bes-. bes-.} \tuplet 3/2 {bes-.-\mdim bes-. bes-.} \tuplet 3/2 {bes-.\startTextSpan bes-. bes-.}
  bes16 bes~( bes8 a) r4\stopTextSpan |
  r2 r8 \tuplet 3/2 {r16 f'->\f d->} \tuplet 3/2 {bes-> f-> d->} \tuplet 3/2 {d-> d-> d->} |
  \tuplet 3/2 {d-> d-> d->} d8~->( d8.. d'32) d4.( \breathe c32 b a g) |
  f'2~ f16 \breathe e8-> ees16-> des( ees des ces |
  bes aes ges aes ges f8 \breathe fes16-\mdim ees fes ees fes ees des8 ees16 |
  c4 d g,~ g8)^\rall r |

  R1 |
  c2\p \acciaccatura e8 d4( c8 e |
  g4. \breathe a8 g b d4~ |
  d4. e8 d4 cis~ |
  cis8) \breathe a( d2 d,8 fis |
  a2. \breathe g8 fis |
  f1~ |
  f8 ees d ees d4. g8 |

  c,4) r r2 |
  r4 r8 d'8(\f bes g c d |
  bes g c4~ c8-\rall d bes g |
  c2.)-\mdim r4 |
  g1~\fz |
  g2. g4~-> |
  g g2.~->(^\rall |
  g8-\mdim a e d g2) |
  \clef bass
  \set Staff.middleCPosition = #-1
  \breathe c,1~\f | c \breathe |
  c,~-\mdim^\pocorall | c~ | c\fermata-\mdim |
}
