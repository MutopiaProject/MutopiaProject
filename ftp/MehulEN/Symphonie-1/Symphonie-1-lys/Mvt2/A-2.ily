\version "2.26.0"      %Méhul - Symphonie 1 solm  %Violon1 - 2e mvt

\relative c'{
  \clef alto




  \Btime \BAkey \BstringTempo
  \partial 8 r8
  R2 * 2
  %
  r4 r8 f,(\p
  g a bes) r
  R2 * 2
  %
  r8 f( ees4)
  d8 f d \bar "||" \mark #1 r          %%% A 8
  r f'( e) c-.
  r d( cis) a-.
  bes8.a16 g8 d'
  c4. r8
  r a16.( b32 c8) r
  r f,16.( g32) a8 b16.( cis32)
  d4. e8
  e4( f8) f
  ees! d c bes
  a g f ees
  d ees16( f) g( b c ees)
  d4( c8) r
  R2 * 4
  %
  %
  %
  r8 f,( fis g)
  r a( bes c)
  r d( ees c)
  bes bes bes \bar "||" \mark #2 r                %%% B 28
  R2 * 4
  %
  %
  %
  r8 a16.( b32) c8 d16.( e32)
  f8 f,16.( g32) a8 b16.( cis32)
  d8. c!16 bes8 g
  g4( f8) ees'(-> ~
  ees d ees) c(-> ~
  c b c) ees(-> ~
  ees d ees) c(-> ~
  c b c) f
  d(\< c ees d)\!
  c4(\> bes8 a)\!
  bes4. ees8(
  d) bes bes \bar "||" \mark #3 \BBkey r \BBstringTempo      %%% C 44
  r8 f'4.-> ~
  f8 f4.-> ~
  f2 ~                    %%% SOURCE: pas de liaison
  f ~
  f8 f4.-> ~
  f8 f4.-> ~
  f8 ees des c
  c4( bes8 \bar "||" \mark #4 r                   %%% D 52
  r des(-> c) f,(->
  g) des'(-> c) f,(->
  g a bes b)
  c4. c8(
  aes) c( g) c(
  f,) r r4
  R2
  r8 c''( f,) bes(
  ees,) r r4
  R2 * 2
  %
  r4 r8 \bar "||" \mark #5 r                %%% E 64
  r8 f4-> f8~
  f8 f4-> f8 ~
  f2 ~
  f ~
  f8 ges16( f) f8 ges16( f)
  f8 ges16( f) f8 ges16( f)
  f8 ees des c
  c4( bes8) \bar "||" \mark #6 r               %%% F 72
  r des(-> c) f,(->
  g) des'(-> c) f,_(->
  g a bes b
  c4.) r8
  R2
  r8 f( ees f,)
  aes r r4
  r8 c'( bes d,)
  ees r r4
  r8 g f a,
  bes4 r8 bes( ~
  bes16 a bes c) a8 \bar "||" \mark #7 r      %%% G 84
  r8 f'4-> f8~
  f8 f4-> f8 ~
  f2 ~
  f ~
  f8 f4 f8 ~
  f f4 f8 ~
  f8. ees16 des8 c
  c4( bes8) \bar "||" \mark #8 r      %%% H 92
  \BAkey \BAstringTempo R2
  r4 r8 bes(_\markup{\italic "dol."}
  f' e g f)
  bes4( a8) r
  R2
  r16 f,( g a bes c d bes)
  a( bes c d e f g a)
  g4( f8) r
  R2 * 3
  %
  %
  r4 r16 g f ees
  d f c f ees f d f
  g f g a bes f ees f
  d bes c d ees g f ees
  d f d f d8 \bar "||" \mark #9 \tuplet 3/2 {f16\ff f f}             %%% I 108
  f,8 \tuplet 3/2 {f'16 f f} g,8 \tuplet 3/2 {f'16 f f}
  a,4 r8 \tuplet 3/2 {f'16 f f}
  f,8 \tuplet 3/2 {f'16 f f} g,8 \tuplet 3/2 {f'16 f f}
  a,4 r8 \tuplet 3/2 {f'16 f f}
  a,4 r8 \tuplet 3/2 {f'16 f f}
  a,4 r8 f(
  bes a c bes
  des c ees) r
  R2
  r4 r8 f,(
  bes a c bes
  des c ees des
  f ees ges f
  d! c ees) r
  R2 * 2
  %
  r4 r8 f(
  d c ees) r
  r4 r8 ees(
  d f ees4)
  d8 f d \bar "||" \mark #11 f         %%% K 129
  ees d c bes
  a g f ees
  \tuplet 6/4 {d16( c d ees e f)} \tuplet 6/4 {g( a bes b c ees)}
  d4( c8) r
  R2 * 3
  %
  \tag #'partie \pageTurn
  \tuplet 6/4 {r16 a( bes c d e} f8) e(\fp ~                      %%%%%%%%% VOIR mi bécarre ou bémol
  e d e) c(\fp ~
  c b c) ees(\fp ~
  ees d ees) c(\fp ~
  c b c) r
  r16 f,32(\mf g a bes c d ees8) d
  c4 bes8 r
  r16 f32( g a bes c d ees8) d
  c4 bes8 r
  r16 f32( g a bes c d ees8) d
  c4 bes8 r
  r16 f32( g a bes c d ees8) c
  bes8 r r \bar "||" \mark #12 r         %%% L 149
  r4 r16 b32(\> c cis d dis e\!
  f8) r r16 gis,32(\> a bes! b c cis\!
  d8) r r16 bes32(\> c d e f g)\!
  c,4. r8
  r4 r16 b32(\> c cis d dis e\!
  f8) r r16 gis,32(\> a bes! b c cis\!
  d8) r r16 g,!32(\> a bes c d e)\!
  g4( f8) \bar "||" \mark #13 e32(\ff f g f)         %%% M 157
  f,8 e'32(f g f) g,8 e'32(f g f)
  a,8 e'32(f g f) e32(f g f) e32(f g f)
  f,8 e'32(f g f) g,8 e'32(f g f)
  a,8 e'32(f g f) \repeat unfold 10 {e32(f g f)}
  %
  %
  e(\p f g f) \repeat unfold 15 {e32(f g f)}
  %
  %
  %
  bes,8\ff a c bes
  ees4 d8 c
  bes a g f
  ees f16. ees32 d8 f
  bes a c bes
  ees4 d8 c
  bes a g a
  bes4. \bar "||" \mark #14 r8        %%% N 175
  r f'( e) c-.
  r d( cis) a-.
  R2 * 2
  %
  r8 f'( e) c-.
  r d( cis) a-.
  r4 d8 bes'
  g4( f8) r
  R2 * 4
  %
  %
  %
  r32 bes c d ees d c bes a g f ees d c bes a
  g f ees d ees f g a bes c d ees f g f ees
  d c d ees f bes, c d ees d ees g f ees d c
  bes8 r r f'\p
  ees d c bes
  a g f ees
  d( ees16 f) g( b c ees)
  d4( c8) ees(\fp ~
  ees d ees) c(\fp ~            %%% SOURCE: \f
  c b c) r
  r bes'16.( a32) a4 ~
  a8 bes16. a32 a4 ~
  a32 bes( a bes c bes a bes) a4 ~
  a32 bes( a bes c bes a bes) a4 ~
  a8 a16.( g32) g8_\markup{\italic "cresc."} g16.( fis32)
  fis2 ~
  fis32 fis( g fis) fis8 ~ fis32 fis( g fis) fis8
  fis\ff fis r fis\p
  f!4 r8 ges
  f4 r
  r r8 ees16.( c32)
  a8 r r4
  r8 ees'16.( c32) a8 r
  r4 r8 f(
  bes a c) f16.( ees32)
  d8 ees16.( c32) a8 r
  R2 * 2
  % \pageBreak
  r4 r8 f16.(\mf ees32)
  d8 ees16. d32 c8 f'16.\ff ees32
  d( f ees d) c( bes c d) ees( e f ees) d( ees f fis)
  g( f! ees f) g( f g a) bes( a g f) ees( c f ees)
  d( f ees d) c( bes c d) ees( d ees g) f( ees d c)
  <<
    \voiceOne {
      bes4( f'\p | ees c | d f |
      ees c | d)
    }
    \\
    \voiceTwo {
      bes4( aes | g a! | bes aes |
      g a! | bes)
    }
  >> r8 f'\ff
  <d f> r r <c f>
  <d f> r r f
  <d f> r r <c f>
  <d f>4 r
  R2
  r4 r8 f(\p
  <d bes'>) r r4
  R2
  ees(->
  d4) r
  ees2->
  d
  bes4 bes
  bes2
  bes4 bes
  bes r \bar "|."
}
