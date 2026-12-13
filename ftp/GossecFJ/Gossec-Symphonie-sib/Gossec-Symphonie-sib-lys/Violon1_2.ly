\version "2.16.0"      %Gossec - Symphonie si bémol
%Violon1 - 2e mvt
\relative c''{
  \clef treble
  \key ees \major
  \time 6/8




  ees,16( bes g bes ees g) ees( bes g bes ees g)
  ees( g) bes8 r ees,16( g) bes8 r
  ees,16( bes g bes ees g) ees( bes g bes ees g)
  ees( g) bes8 r ees,16( g) bes8 r
  \set Score.skipBars = ##t R2. * 2
  %
  \appoggiatura {aes'16[ bes]} c4. bes8. c16 bes8
  \appoggiatura bes8 aes( g f) g g( bes)
  f4 r8 r4 r8
  bes,,4 ees'32( d c bes) a8-. a-. a-.
  a4-> f'32( ees d c) bes8-. bes-. bes-.
  bes-> r32 d( ees f ees d c bes) a8-. a-. a-.
  a-> r32 ees'( f g f ees d c) bes8-. bes-. bes-.
  bes4( b8) c16-.[ c-. c-. c-.] c( d32 ees)
  f16-.[ f-. f-. f-.] f( g32 a) bes8( bes, g')
  f f32( g f g f g f g) f16 bes, c4\prall
  bes f'8 bes8. c16 d8
  \appoggiatura d8 c8. bes16 a8 \appoggiatura a g8. f16 ees8
  ees4( d8) bes'8. c16 d8
  \appoggiatura d8 c8. bes16 a8 \appoggiatura a g8. f16 ees8
  ees4( d8) b16( c b c d ees)
  e( f fis g a bes) fis( g d ees b c)    % SIEBER: 10e double-croche, e bécarre
  bes!8.( d32 f bes8) c,4.\prall
  bes16( d, f d f d) bes'16( d, f d f d)
  bes'16( d, f d f d) bes'16( d, f d f d)
  bes'8 bes bes bes4 r8 \bar ":|:"
  bes'64\ff[ bes, bes bes bes bes bes bes] bes8:64 bes: \repeat unfold 3 {bes'64[ bes, bes bes bes bes bes bes]}
  bes'[ ces, ces ces ces ces ces ces] ces8:64 ces: \repeat unfold 3 {bes'64[ d, d d d d d d]}
  bes'[ ees, ees ees ees ees ees ees] ees8:64 ees: bes'64[ f f f f f f f] \repeat unfold 2 {bes[ f f f f f f f]}
  ges8:64 ges: ges: ges: f: ees:
  <f, d'>4 r64 bes( c d ees f g a) bes16-| f-| d-| bes-| f-| d-|    % SIEBER: r32 bes( c d ees f g a)
  bes8 r16. bes32 bes16. bes32 bes4 r8     % SIEBER: bes8. bes16 bes8. bes16 bes4 r8    COPIE RYTHME DES BASSES
  ees16\p( bes g bes ees g) ees( bes g bes ees g)
  ees( g) bes8 r ees,16( g) bes8 r
  ees,16( bes g bes ees g) ees( bes g bes ees g)
  ees( g) bes8 r ees,16( g) bes8 r
  ees,16( g) bes bes-. bes-. ees,-. c'8. d16 ees8
  bes8. g16 ees8 f8. g16 aes8
  aes4( g8) c8. d16 ees8
  bes8. g16 ees8 f8. g16 aes8
  aes( g16) aes( bes b) \appoggiatura d8 c8 bes16( aes g f)
  ees4.( d4) aes''32( g f ees)
  d8-. d-. d-. d-> r32 aes'( bes c bes aes g f)
  ees8-. ees-. ees-. ees-> r32 g( aes bes aes g f ees)
  d8-. d-. d-. d-> r32 aes'( bes c bes aes g f)
  ees8-. ees-. ees-. ees4( e8)
  f16-. f-. f-. f-. f( g32 aes) bes16. c32 ees,8 \appoggiatura g f
  ees4 r8 r4 r8
  R2.
  r4 r8 \appoggiatura {aes16[ bes]} c4.
  bes8. c16 bes8 \appoggiatura bes aes g f
  ees16( g, bes g bes g) ees'16( g, bes g bes g)
  ees'16( g, bes g bes g) ees'16( g, bes g bes g)
  ees'8 ees, ees ees4 r8 \bar ":|"
}
