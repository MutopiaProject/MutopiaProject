\version "2.26.0"

\include "defs.ily"

bassMvtII = \relative c,
{
  \key ees \major
  \clef "bass_8"
  r8
  \appoggiatura {g32[ a b]} c8-.\pp r8 r4 |
  \appoggiatura {g32[ a b]} c8-. r8 r4 |
  \appoggiatura {g32[ a b]} c8-. r16 c32( d ees8-.) r16 ees32( f |
  g4.) r16 f32( g |
  aes4) r8 f32( ees d c) |
  b4\sf r8. \tuplet 3/2 {g32( a b)} |
  c8-. r16 \tuplet 3/2 {f,32 f f} g8-. r16 \tuplet 3/2 {g32 g g} |
  c8 f16. f32 c8 r16 \tuplet 3/2 {c32 c c} |
  \repeat unfold 2 {c8 r r8. \tuplet 3/2 {c32 c c}} |
  c8 r16 \tuplet 3/2 {c32 c c} ees8 r16 \tuplet 3/2 {ees32 ees ees} |
  g8\< r16 \tuplet 3/2 {g32 g g} g8\> r16 \tuplet 3/2 {g32\! g g} |
  f8 r r8. \tuplet 3/2 {b,32 b b} |
  \override DynamicTextSpanner.style = #'none
  \crescTextCresc
  b8 r r8. \tuplet 3/2 {b32\< b b} |
  \crescHairpin
  \dimTextDecresc
  bes8 r16 \tuplet 3/2 {bes32\> bes bes} bes8 r16 \tuplet 3/2 {bes32 bes bes} |
  \dimHairpin
  ees8\p r r4 |
  g4(\p f8 ees) |
  d r r4 |
  \crescTextCresc
  c4(\< bes8 aes) |
  \crescHairpin
  g8 r16. e'32\f e4 |
  r f8(\p g) |
  aes4( aes,)\sf\> |
  g2\p |
  g |
  g\< |
  g\> |
  g8\! r r4 |
  R2*2 |
  r4 c\sf |
  f,4\p r8. f'32( ees
  des4) r8. des32( c |
  \crescTextCresc
  b8)\< r16 \tuplet 3/2 {b32 b b} f'8 r16 \tuplet 3/2 {f32 f f} |
  ees8-.\f f-. r aes,~\p\< |
  aes g4\sf\> g8 |
  c8-.\p aes'16.-. aes32-. d,8-. bes'16.-. bes32-. |
  ees,8 r r8. \tuplet 3/2 {ees32 ees ees} |
  bes8 r r8. \tuplet 3/2 {bes32 bes bes} |
  c8\< r16 \tuplet 3/2 {c32 c c} bes8 r16 \tuplet 3/2 {aes32 aes aes} |
  \crescHairpin
  g8 r16 \tuplet 3/2 {e'32 e e} e8\f r16 \tuplet 3/2 {e32 e e} |
  e8\p r16 \tuplet 3/2 {e32 e e} f8 r16 \tuplet 3/2 {g32 g g} |
  aes8 r16 \tuplet 3/2 {aes,32 aes aes} aes8-> r16 \tuplet 3/2 {aes32 aes aes} |
  g8 r r8. \tuplet 3/2 {g32 g g} |
  g8 r r8. \tuplet 3/2 {g32 g g} |
  g8\< r r8. \tuplet 3/2 {g32 g g} |
  g8\> r16 \tuplet 3/2 {g32 g g} g8 r16 \tuplet 3/2 {g32 g g} |
  g8\! r r4 |
  R2*2 |
  r4 r8. \tuplet 3/2 {c32\sf c c} |
  f8\p r r8. \tuplet 3/2 {f32 f f} |
  des8 r8 r8. \tuplet 3/2 {des32 des des} |
  \crescTextCresc
  b8\< r16 \tuplet 3/2 {b32 b b} f'8 r16 \tuplet 3/2 {f32 f f} |
  \crescHairpin
  ees8-.\f f-. r8. \tuplet 3/2 {aes32\p aes aes} |
  aes8\< r16 \tuplet 3/2 {g32 g g} g8\> r16 \tuplet 3/2 {g,32 g g} |
  c8\p r r4 |
  R2*4 |
  r4 r8. \tuplet 3/2 {fis32\p fis fis} |
  g8 r16 \tuplet 3/2 {g32 g g} g,8 r16 \tuplet 3/2 {g32 g g} |
  c8 r r4 |
  g'8 r16 \tuplet 3/2 {g32 g g} g,8 r16 \tuplet 3/2 {g32 g g} |
  c8 aes'(\sf g ees\sf |
  c8) aes16.\sf f'32 d8-. g-. |
  c,-.\p r c-. r |
  c-. g-. a-. b-. |

  %Maggiore
  \key c \major
  c2~\p |
  c8 c-. d-. e-. |
  f2~ |
  f8 d-. e-. f-. |
  g2 |
  \crescTextCresc
  gis8-. d'-.\< b-. gis-. |
  \crescHairpin
  a-. c,-. d-. d-. |
  \tuplet 6/4 {g,32\ff g g g g g} \tuplet 6/4 {\repeat tremolo 6 g32} g8-. r |
  \tuplet 6/4 {\repeat tremolo 6 g32} \tuplet 6/4 {\repeat tremolo 6 g32} g8-. r |
  g8-. r g-. r |
  g8-. r r4 |
  c8\p r r4 |
  r8 g'-. e-. c-. |
  \crescTextCresc
  f-.\< r c-. r |
  \crescHairpin
  f-. r c-. r |
  f-.\p cis-. d-. e-. |
  f-. e-. f-. fis-. |
  g-. f-. e-. c-. |
  g'-. f-. e-. c-. |
  g r r \tuplet 3/2 {g''16-. fis-. g-.} |
  \tuplet 3/2 {f-. e-. f-.}
  \tuplet 3/2 {d-. cis-. d-.}
  \tuplet 3/2 {b-. ais-. b-.}
  \tuplet 3/2 {f-. e-. f-.} |
  e8\p r r4 |
  c8 r r4 |
  \crescTextCresc
  a8\< r r4 |
  \crescHairpin
  f8 r r4 |
  g'8 r f r |
  e r f r |
  \tuplet 3/2 {g,16\f g' g}
  \once \override Staff.DynamicText.self-alignment-X = #LEFT
  \tuplet 3/2 {g\semprePiuF g g} \tuplet 6/4 {\repeat tremolo 6 g16} |
  \repeat unfold 2 {\tuplet 6/4 {\repeat tremolo 6 g,16}} |
  <<
    \repeat unfold 2
    {
      \tuplet 6/4 {c32 c' c c c c} \tuplet 6/4 {\repeat tremolo 6 c32} c8-. r |
    }
    {s8\ff}
  >> |
  c,8-. r c-. r |
  c'2(\fp |
  aes4. f8) |
  \crescTextCresc
  des8(\< aes'16. f32) des8-. c-. |
  \crescHairpin
  b8\p r r4 |

  %Minore
  \key c \minor
  \appoggiatura {g32[\p a b]} c8-. r r4 |
  \appoggiatura {g32[ a b]} c8-. r r8. \tuplet 3/2 {g32( a b} |
  c8[) r16 c32( d] ees8[) r16 ees32( f] |
  g4.) r16 f32( g |
  aes4) r8 f32( ees d c |
  b8) r r8. bes'32( c |
  des8-.) r r bes32( aes g f |
  e8)\sf\> r8 r8. \tuplet 3/2 {c32( d ees} |
  f8)\p r16 \tuplet 3/2 {bes,32 bes bes} c8 r16 \tuplet 3/2 {c32 c c} |
  f,8\f r r4 |
  R2*11 |
  c'4(\f d8 ees) |
  f4.\sf ees8 |
  d( aes' g f) |
  e( des' c bes) |
  aes16-.\ff c-. des-. c-. bes-. aes-. g-. f-. |
  bes-. bes,-. c-. bes-. bes'-. bes,-. bes'-. bes,-. |
  bes'-. c,-. bes'-. c,-. aes'-. c,-. g'-. c,-. |
  f8 r r4 |
  bes,16-. bes'-. aes-. bes-. g-. bes-. f-. bes-. |
  ees,-. f-. ees-. d-. c-. bes-. aes-. g-. |
  f8 r r4 |
  r16 g'16-. f-. ees-. d-. c-. bes-. aes-. |
  g8 r r4 |
  r c~\f |
  c( d8 ees) |
  f4.(\sf ees8) |
  d4( ees8 f) |
  g4.(\sf f8) |
  ees2\sf\trill |
  d2~\sf | d~ | d~ | d |
  d8( e16 fis g8 ees16 d) |
  cis8-. r cis4~\sf |
  cis8 cis-. cis-. cis-. |
  \dimTextDecresc
  d2~\> |
  \dimHairpin
  d\p |
  g,4 r |
  g' r |
  f r |
  R2 |
  aes,2\ff |
  aes\sf |
  \repeat unfold 4
  {
    \tuplet 3/2 {aes16-. g-. aes-.} \tuplet 3/2 {c-. b-. c-.}
  } |
  \repeat unfold 4
  {
    \tuplet 3/2 {g16-. fis-. g-.} \tuplet 3/2 {c-. b-. c-.}
  } |
  \tuplet 3/2 {fis,16-. a-. c-.} \tuplet 3/2 {ees-. fis-. a-.} c8-. r |
  R2 |
  \tuplet 3/2 {f,,16-. aes-. b-.} \tuplet 3/2 {d-. f-. aes-.} b8-. r |
  R2 |
  g,8 r r4 |
  R2 |
  g8\p r r4 |
  g8( aes g b->) |
  g( d'-> g, g'->) |
  \repeat unfold 2
  {
    g,( aes-> g c->) |
    g( ees'-> g, g'->) |
  }
  f,( b-> f d'->) |
  \crescTextCresc
  b( f'\< d b)
  \crescHairpin
  \dimTextDecresc
  bes\> bes' bes, bes' |
  \dimHairpin
  ees,\p aes
  \tuplet 3/2 {ees16 c' bes} \tuplet 3/2 {aes g f} | %In the B&H part the c does not go up an octave
  ees2 |
  \crescTextCresc
  bes2\< |
  \crescHairpin
  c4(\> bes8 aes) |
  g8\! r16. e'32-.\f e4 |
  r4 f8(\p g) |
  \crescTextCresc
  aes4(\< aes,\sf)\> |
  \crescHairpin
  g2\p | g | g\< | g\> |
  g8\! r r4 |
  R2*2 |
  r4 c\sf |
  f,8-.\p aes-. f-. f'-. |
  des-. f-. des-. des'-. |
  \crescTextCresc
  b,-.\< b'-. f,-. f'-. |
  \crescHairpin
  ees-.\f f-. r aes~\p
  \crescTextCresc
  aes\<( g)\> g,\p g' |
  \crescHairpin
  c, r r4 |
  R2*3 |
  f,4\f r |
  fis\sf\> r |
  g8\p r g r |
  c r r4 |
  \crescTextCresc
  g8\< g' g, g' |
  \crescHairpin
  aes,8\f r r4 |
  R2*13 |
  c2~\pp | c |
  \crescTextCresc
  c4(\< e8( g) |
  \crescHairpin
  f4( g8 aes) |
  g8( f e f)
  c8\p r r4 |
  c8\p r r4 |
  c8 r r4 |
  \repeat unfold 2
  {
    << {g2(} {s4\< s\>} >> |
    c8)\! r r4 |
  }
  g2~ |
  \crescTextCresc
  g\< |
  \crescHairpin
  \dimTextDecresc
  g\> |
  \dimHairpin
  r4\! c8^\pizz r |
  g r ees' r |
  c r r4 |
  g8 r r4 |
  g8 r r4 |
  R2 |
  g8 r r4 |
  R2 |
  r8. \tuplet 3/2 {g32(\f^\arco a b} c8) r16 \tuplet 3/2 {g32(\> a b} |
  c4.)\fermata\p
}
