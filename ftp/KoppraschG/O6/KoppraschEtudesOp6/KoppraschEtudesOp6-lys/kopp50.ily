koppFifty = \relative c''
{
  \time 4/4
  \key f \major
  \transposition f
  \tupletSpan 4
  \override TupletNumber.transparent = ##t
  \override TupletBracket.transparent = ##t
  \repeat volta 2
  {
    \tuplet 3/2 {c8(\f b) c-. a( g) a-. f( e) f-. c d e} |
    \tuplet 3/2 {f g a bes c d c d e f( e) d} |
    \tuplet 3/2 {c( b) c a( g) a f( e) f d( fis) g} |
    \tuplet 3/2 {c, c'( a) bes( g) e } f4 r4 |
    \tuplet 3/2 {f8(\p e) f g e c a'( g) a bes g e} |
    \tuplet 3/2 {f f' e d c b d( c) a c( bes) g } |
    f8 r \tuplet 3/2 {g8( e) c a'( g) a g( e) c} |
    \tuplet 3/2 {c'(_\markup{\italic cresc.} g) e d'( b) g e'( c) g f'( d) b} |
    \tuplet 3/2 {c\f c,-. e-. g-. c-. e-.} g4 r8 bes, |
    \tuplet 3/2 {a8-. c,-. f-. a-. c-. f-.} a4 r8 c,8 |
    \tuplet 3/2 {b8 d g, aes(-> g) b d g, cis d f b, } |
    \tuplet 3/2 {c e g, aes(-> g) b c g dis' e g cis,} |
    \tuplet 3/2 {d( cis) d f e d c b a g a b} |
    \tuplet 3/2 {c e g, c e, g} c,4 r |
  }
  \tuplet 3/2 {g'8(\p fis) g e( dis) e c( b) c g a b} |
  \tuplet 3/2 {c d e f g a g a b c b a} |
  \tuplet 3/2 {gis_\markup{\italic cresc.} b c d c b a c d e d c} |
  \tuplet 3/2 {b d e f b, c d( cis) d} f8 r |
  \tuplet 3/2 {e8(\f dis) e-. b( ais) b-. gis(\> fis) gis-. e( dis) e-.} |
  \tuplet 3/2 {e'(\f dis) e-. c( b) c-. a( gis) a-. e( dis) e-.} |
  \tuplet 3/2 {f'(\f e) f-. c( b) c a( g) a f( e) f} |
  \tuplet 3/2 {e f g a bes c d e f e d cis} |
  d8 r \tuplet 3/2 {f,8 g a bes c d c( bes) a} |
  \tuplet 3/2 {bes( a) bes g( fis) g e( d) e c( b) c} |
  \tuplet 3/2 {f(\p e) f-. a( g) a-.} c4 r |
  \tuplet 3/2 {g8( fis) g bes( a) bes} d4 r |
  \tuplet 3/2 {c8(\f b) c-. a( g) a-. f( e) f-. c d e} |
  \tuplet 3/2 {f g a bes c d c d e f e d} |
  \tuplet 3/2 {c bes a g f e d e f g a bes} |
  \tuplet 3/2 {a( f) a} c8 r \tuplet 3/2 {g8 e g} c8 r |
  \tuplet 3/2 {f,8 e f c d e} f4 r |
  \tuplet 3/2 {e8 g c, des(-> c) fis g c, e g bes e,} |
  \tuplet 3/2 {f a c, des(-> c) e f c g' a c f,} |
  \tuplet 3/2 {g( fis) g bes a g f e d c( d) e} |
  \tuplet 3/2 {f c'-. a-. f-. c-. a-.} f4 r | \bar "|."
}
