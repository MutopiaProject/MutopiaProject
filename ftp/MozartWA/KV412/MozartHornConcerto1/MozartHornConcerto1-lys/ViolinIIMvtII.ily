\include "defs.ily"

violinIIMvtII = \relative c'
{
  \key d \major
  r8
  <<
    {s2.*8\f | s2.*8\p |}
    {
      \repeat unfold 15 {fis16 a} \repeat unfold 3 {g a} |
      fis a e g d fis a cis e cis a g |
      \repeat unfold 15 {fis16 a} \repeat unfold 3 {g b} |
      fis a fis a g a fis4 r8 |
      \repeat unfold 15 {fis16 a} \repeat unfold 3 {g a} |
      fis a e g d fis a cis e cis a g |
      \repeat unfold 15 {fis16 a} \repeat unfold 3 {g b} |
      fis a fis a g a fis4 fis8\f |
    }
  >>

  e( fis) gis-. a( e) e-. |
  e-. fis16( e fis gis) a8 r cis, |
  cis( b) b-. b( a) a-. |
  gis16( b a cis e a) gis( a gis fis e d) |
  cis8( d) b-. cis( e) cis'-. |
  cis( d) b-. a-. e'-. cis-. |
  d( fis) e-. \grace e16 d8 cis b |
  cis16( b cis e d b) a8 r r |

  cis,8(\p d) b-. a( b) cis-. |
  cis( d) b-. a r a'\f |
  \repeat tremolo 6 gis16 \repeat tremolo 6 a16 |
  gis16( b a cis b a) gis( fis e fis e d) |
  cis8(\p d) b-. a( b) cis-. |
  cis( d) b-. a r a'\f |
  \repeat tremolo 6 gis16 \repeat tremolo 6 a16\p |
  a8( b) gis-. a4 r8 |
  r a r r cis r |
  R2. |
  r4. r4 e,16( fis) |
  g8 g g
  <<
    {\repeat unfold 16 {s16*5( s16)}}
    {
      fis16 g fis d e a, |
      \repeat unfold 3 {d a} \repeat unfold 3 {fis' d} |
      a d \repeat unfold 8 {fis d} \repeat unfold 3 {g e} |
      d fis cis e fis d a e' cis e d cis |
      a d \repeat unfold 5 {fis d} |
      a d \repeat unfold 8 {fis d} \repeat unfold 3 {g e} |
      d fis d fis e cis
    }
  >> d8 r r |

  r4. r4 a'8\f |
  a( d) d-. d4 a8 |
  a( fis') fis-. fis16( g a fis g e) |
  e16( d cis d cis d) a8 r cis16(\trill b32 cis) |
  d8 a a a a a |
  a( d) d-. d4 a8 |
  \repeat unfold 2 {fis'16( e fis a g e)} |
  <<
    {\repeat unfold 12 s16-. | s4. \repeat unfold 6 s16-. |}
    {
      fis e fis e d cis b a gis fis e d |
      cis8 fis eis fis16 eis fis gis a fis |
    }
  >>
  e8 e'\dolce e e e e |
  e e e d d d |
  d d d cis cis cis |
  \repeat unfold 3 <cis e,> \repeat unfold 3 <d e,> |
  <cis e,>4 r8 r4. |

  a8\p a a g g g |
  g f e f f f |
  f f f g4( f8 |
  g) f e d4 r8 |

  a'8\f a a cis cis cis |
  d d d e e e |
  f e ees d c bes |
  a( g f) e16( d c bes a g) |

  a8-.\p c-. f-. bes,-. c-. e-. |
  a,-. d-. f-. \grace c16 bes8( a bes) |
  \repeat unfold 6 a8-. |
  a8-. c-. f-. bes,-. c-. e-. |
  a,-. c-. f-. a,-. c-. f-. |
  g,-. bes-. d-. cis-. e-. a-. |
  bes,-. d-. f-. bes,-. d-. g-. |
  cis, e a a a a |
  \repeat unfold 6 fis |
  g g g d d d |
  c c c bes bes bes |
  a a a bes bes bes |
  \repeat unfold 6 a |

  g' g g e e e |
  a, a a a f' f |
  a16( g fis g fis g) g( f e d cis d) |
  e8-. e-. e-. e-. r r |

  r4. cis8-.\p d-. e-. |
  d4 r8 a'4( g8) |
  f8-. g-. d-. a-. bes-. b-. |
  a r r e'4.(\sf |
  f8) r r d4.(\p |
  cis8) r r << {\voiceOne bes'4.(} \new Voice {\voiceTwo g4.\sf} >> \oneVoice |
  a8) r r f4.(\p |
  e8) r f'(\sf e4\p f8\sf |
  e4\p f8\sf e4)\p r8 |
  r fis,\p fis fis4 r8 |
  r8 d d d4 r8 |
  r8 fis fis r g g |
  d8. e16 d8 cis4 r8 |
  r8 cis'16( d cis d) r4. |
  r8 gis,16( a gis a) r4. |
  fis4.( b4)( g8) |
  r8 a( cis,) d r r |
  <<
    {s2.\f}
    {\repeat unfold 15 {s16*5( s16)}}
    {
      \repeat unfold 15 {fis16 a} \repeat unfold 3 {g a} |
      \repeat unfold 3 {fis a} e a e a g e |
      \repeat unfold 15 {fis a} d, g d g e g |
      fis a fis a g a
    }
  >> fis4 r8 |

  R2. |
  a,4(\p b8) a4-. r8 |
  R2. |
  a4( b8) a r r |
  cis'16\f a cis a d a e' a, e' a, d a |
  b8 b b a cis cis |
  e,4(\p fis8 g4 fis8) |
  e8( fis d)
  <<
    {\repeat unfold 24 s16-.}
    {
      cis16-. a'\f gis a b cis |
      d cis d a fis d a a' gis a b cis |
      d cis d a fis d
    }
  >> a4 r8 |
  r8 fis''16(\p eis fis eis) fis8-. r r |
  r8 d16( cis d cis) d8-. r r |
  d,4.( g) | fis( e) |
  r8 fis16( g) gis( a) a8-. r r |
  r8 d,16( e) eis( fis) fis8-. r r |
  r a-. a-. r g-. g-. |
  r fis-. e-. d-. r r |
  <fis a,>8\f \repeat unfold 6 <fis a,> \repeat unfold 5 <d' d,> |
  a16 g fis e d fis cis d e cis d e |
  fis8-. a-. d,-. b-. e-. cis-. |

  d\p \repeat unfold 14 a8 d d e |
  d4( cis8) d8 r r |
  <g a,>4.( fis8) r r |
  e4.( fis8) r r |
  <g a,>4.( fis8) r r |
  <e cis>4.( d8) r r |
  <a' g'>\f \repeat unfold 5 <a g'> |
  \repeat unfold 3 <cis e,>8 <d d,>4 r8 |
  \repeat unfold 3 <fis a,>8 <fis a,>4 r8 |
}

