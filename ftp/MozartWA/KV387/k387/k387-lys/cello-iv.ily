\version "2.16.0"
celloFourthMov = \relative g {
  \clef bass

  \repeat volta 2 {
    R1*8
    | g1(\p
    % 10
    | b
    | e
    |  cis)
    | d2 r4 d( ~
    | d  c!) r b( ~
    | b  a) r e'( ~
    | e  d) r c( ~
    | c  b) r2
    | r d,4 r
    | g r r2
    % 20
    | r d4 r
    | g r e r
    | c r d r
    | g, r r2
    | r d'4 r
    | g r r2
    | r d4 r
    | g r e r
    | c r d r
    | g r e r
    % 30
    | c r d r
    | g,4 r  g'8[(\f  fis) e-. d-.]
    |  e[(  d) c-. b-.] a4 d
    | g,2  b'8[(  a) g-. fis-.]
    |  g[(  fis) e-. d-.] cis4 fis
    | b,2  d'8[(  cis) b-. a-.]
    |  b[(  a) g-. fis-.] e4 a
    |  d,8[ e fis g]  a[ b cis d]
    | g,2 gis
    | a r
    % 40
    | R1*2
    | r4 d4\f a d
    | a2 r
    | R1*2
    | r4 d,\f a d
    | a r r2
    | r4 d'\f a d
    | a r r2
    % 50
    | r4 d,\f a d
    | a2 a' ~
    | a4 d, g2 ~
    | g4 a b2 ~
    | b4 e, a g
    | fis g fis e
    | d e d cis
    | b cis b a
    | gis1
    | a4 e' a g
    % 60
    | fis g e fis
    | g fis e d
    | cis b a cis
    | d2 r
    | R1*5
    | d1
    % 70
    | fis
    | b
    | gis
    | a ~
    | a ~
    | a ~
    | a
    | d,4 a d2 ~
    | d4 a d2 ~
    | d4 e fis2 ~
    % 80
    % Maybe is this a `d' instead of `dis'?
    | fis4 b, e dis
    | cis1
    | b
    | a ~
    | a2 a'(
    % Maybe is this a `cis' instead of `c'?
    |  ais4)( c b  a)
    | g1 ~
    | g2( fis
    | e\p  d)
    | cis d
    % 90
    | g, a
    | d,4 r r2
    | d'4 r r2
    | d4 r r2
    | a4 r r2
    | d,4 r r2
    | d'4 r r2
    | d4 r r2
    | a4 r r2
    | d,4 r r2
    % 100
    | d'1 ~
    | d
    | a
    | d,
    | d' ~
    | d
    | a
    | d4\f  e8[ fis]  g[ a b cis]
    | d4 d cis cis
    | b2. fis4
    % 110
    | a a a a
    | d,  e8[ fis]  g[ a b cis]
    | d4 d cis cis
    | b2. fis4
    | a a a a
    | b2( fis\p
    | g  a)
    | b4 r fis, r
    | g r a r
    | d, r r2
    % 120
    | R1
    | d''1\p ~
    | d ~
    | d4 r r2
    | R1
  }

  \repeat volta 2 {
    R1*4
    | r2 r4 cis,(
    % 130
    | d dis e eis
    |  fis2) r
    | R1
    | r2 r4 es(
    | e f ges g
    |  as2) r
    | R1
    | r2 r4 f(
    | ges g as a
    |  bes2) r
    % 140
    | R1
    | f4-. f-. f-. f-.
    | f-. r r2
    | R1*4
    | f,1(
    | as
    | des
    % 150
    |  b!)
    | c2 r
    | R1*3
    | g1(
    | bes
    | es
    |  cis)
    | d ~
    % 160
    | d
    | g, ~
    | g
    | c! ~
    | c
    | f,^\f ~
    | f
    | r4 e'(  e') e-.
    | e e e e
    | e(  dis) dis-. dis-.
    % 170
    | dis(  d) d-. d-.
    | d2( c
    | b a!
    |  g4)  r r2
    | R1
    | c4\f r r2
    | r g4 r
    | c r r2
    | r g4 r
    | c r a r
    % 180
    | f r g r
    | c, r r2
    | r g4 r
    | c r r2
    | r g4 r
    | c r a' r
    | f r g r
    | c, r a r
    | f r g r
    | c, r  c'8[(\f  b) a-. g-.]
    % 190
    |  a[(  g) f-. e-.] d4 g
    | c,2  e'8[(  d) c-. b-.]
    |  c[(  b) a-. g-.] fis4 b
    | e,2  g'8[(  fis) e-. d-.]
    |  e[(  d) c-. b-.] a4 d
    |  g,8[ a b c]  d[ e fis g]
    | c,2 cis
    | d2 r
    | R1*2
    % 200
    | r4 g\f d g
    | d2 r
    | R1*2
    | r4 g\f d g
    % The `d' does not appear in the Breitkopf & Haertel edition,
    % but I suspect this is a typo.
    | d r r2
    | r4 g, d g
    | d r r2
    | r4 g'\f d g
    | d1
    % 210
    | e
    | a
    | fis
    | g4 a b a
    | g a g fis
    | e d cis b
    | a1
    | d ~
    | d ~
    | d ~
    % 220
    | d
    | es,4  es'8[ es] es4 es
    | es,  es'8[ es] es4 es
    | es,  es'8[ es] es4 es
    | e,!  e'!8[ e] e4 e
    | f r r2
    | fis!4 r r2
    | g4 r r2
    | dis4 r r2
    | e4 r r2
    % 230
    | cis4\p r r2
    | d4 r r2
    | d4 r r2
    | g,4 r r2
    | R1
    | g4 r r2
    | g4 r r2
    | d'4 r r2
    | g,4 r r2
    | g4 r r2
    % 240
    | g4 r r2
    | d'4 r r2
    | g,4 r r2
    | g1 ~
    | g
    | d
    | g ~
    | g ~
    | g
    | d
    % 250
    | g4\f  a8[ b]  c[ d e fis]
    | g4 g fis fis
    | e2. b4
    | d d d d
    | g,  a8[ b]  c[ d e fis]
    | g4 g fis fis
    | e2 r
    | e4 e d d
    | c2 r
    | c4 c b b
    % 260
    | a- \markup{\italic "decresc."} r g r
    | fis r e r
    | d2\p r
    | R1
    | d''1\p ~
    | d ~
    | d4 r r2
    | R1
  }

  | R1*2
  | r2 r4 a(
  | bes b c  cis)
  | d1 ~
  | d2(  c!)
  | b2. g4(
  | as a bes b
  |  c2.) e,4(
  | f fis g gis
  |  a2.) d,4(
  | es e f fis
  |  g2) e
  | c(  d)
  | g4 r r2
  | R1
  | g1\f
  | a
  | d \afterGrace b\trill {a32[ b]}
  | c4 r a r
  | fis r g r
  | c, r d r
  | g, r r2
  | R1*2
  | cis1(\p
  |  e)
  | d(
  |  d,)
  | g4 r r2
}
