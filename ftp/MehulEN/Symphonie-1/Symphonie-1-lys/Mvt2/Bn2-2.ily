\version "2.26.0"      %Méhul - Symphonie 1 solm %Basson2 - 2e mvt

\relative c{
  \clef bass




  \Btime \BAkey \BstringTempo
  \partial 8 r8
  R2 * 7

  r4 r8 \bar "||" \mark #1 r          %%% A 8
  R2 * 3	%% +1
  <<
    \tag #'partie <<
      {
        \set fontSize = #-4 \transpose c c \relative c'''
        {\clef treble r4^"Flûte 1" r8 d( | c)} \unset fontSize \clef bass
      } \\ {R2 | r8}
    >>
    \tag #'score {R2 | r8}
  >>
  f'(\p e) r
  r d( cis) r
  R2
  r4 r8 d\p
  c bes a g
  f ees d c
  bes( c16 d ees4)
  f4. r8
  R2 * 4

  r8 f( fis g)
  r a( bes c)
  r d( ees c)
  bes4 r8 \bar "||" \mark #2 r                %%% B 28
  R2 * 9
  %
  r4 r8 ees!(\fp ~
  ees d ees) c(\fp ~
  c b c) r
  R2 * 3

  r4 r8 \bar "||" \mark #3 \BBkey r \BBstringTempo      %%% C 44
  R2 * 7

  r4 r8 \bar "||" \mark #4 r                   %%% D 52
  R2 * 11

  \tag #'partie \pageTurn
  r4 r8 \bar "||" \mark #5 r                %%% E 64
  R2 * 7

  r4 r8 \bar "||" \mark #6 r               %%% F 72
  r des(-> c) r
  r des(-> c) f,(
  e ees d des
  c4.) r8
  R2 * 7

  r4 r8 \bar "||" \mark #7 r      %%% G 84
  R2 * 7

  r4 r8 \bar "||" \mark #8 r      %%% H 92
  \BAkey \BAstringTempo R2
  R2 * 8


  r4 r8 f(\p
  bes) f( a) f(
  bes) f( c') r
  R2 * 3

  r4 r8 \bar "||" \mark #9 r             %%% I 108
  R2 * 20


  r4 r8 \bar "||" \mark #11 d         %%% K 129
  c bes a g
  f ees d c
  \tuplet 3/2 {bes16( a bes} \tuplet 3/2 {c cis d} ees4)
  f4. r8
  R2 * 15
  %
  <<
    \tag #'partie <<
      {
        \set fontSize = #-4 \transpose c c \relative c
        {bes16^"Basses" c32 d ees f g a bes8 \bar "||" \mark #12 r8 } \unset fontSize
      } \\ {r4. \bar "||" \mark #12 r8 }
    >>
    \tag #'score {r4. \bar "||" \mark #12 r8 }
  >>
%%% r4 r8 \bar "||" \mark #12 r         %%% L 149
  \clef tenor r4 r16 b32(\> c cis d dis e)\!
  f8 r r16 gis,32(\> a bes b c cis)\!
  d8 r8 r16 bes32(\> c d e f g)\!
  c,4. r8
  r4 r16 b32(\> c cis d dis e)\!
  f8 r r16 gis,32(\> a bes b c cis)\!
  d8 r r16 g,!32(\> a bes c d e)\!
  g4( f8) \bar "||" \mark #13 r         %%% M 157
  \clef bass f,\ff r g r
  a4 r
  f8 r g r
  a4 r
  a r
  a r8 e32(\mf f g f)
  des8( c) r e32( f g f)
  bes8( a) r4
  R2
  r4 r8 e32(\ff f g f)
  bes8 a c bes
  ees4 d8 c
  bes a g f
  ees f16. ees32 d8 f
  bes a c bes
  ees4 d8 c
  bes a g a
  bes4. \bar "||" \mark #14 r8        %%% N 175
  r f( e) c-.
  r d( cis) a-.
  bes8. a16 g8 bes
  c4. r8
  r f( e) c-.
  r d( cis) a-.
  bes8. a16 g8 c
  f,4 r32 e' f g f ees d c
  bes bes' c d ees d c bes a g f ees d c bes a
  g f ees d ees f g a bes c d ees f g f ees
  d c d ees f bes, c d ees g f ees d bes c d
  c b c bes a f g a bes bes' a g f g f ees
  d bes' c d ees d c bes a g f ees d c bes a
  g f ees d ees f g a bes c d ees f g f ees
  d c d ees f bes, c d ees d ees g f ees d c
  bes bes' a g f ees d c bes8 d'
  c bes a g
  f ees d c
  bes( c16 d) ees4
  f4. ees'8(\fp ~
  ees d ees) c(\fp ~
  c b c) r
  R2 * 2

  r32 bes(\p a bes c bes a bes) a8 r
  r32 bes( a bes c bes a bes) a8 r
  r fis16.( g32) g8_\markup{\italic "cresc."} g16.( a32)
  a8 a16.( bes32) bes8 bes16.( c32)
  c8 c16.( d32) d8 d16.( ees32)
  ees8\ff ees r4
  R2 * 9


  r4 r8 f,(
  bes) f( a) f(
  bes) f( c') r
  R2 * 3

  r4 aes(
  g a!
  bes aes
  g a!
  bes) r
  r8 d( bes) r
  R2
  r8 d( bes) r
  R2 * 4
  %
  r4 bes,,\fp
  bes2 ~
  bes4 bes\fp ~
  bes2 ~
  bes8\noBeam d''_\markup{\italic "dol."} bes f
  d bes f d
  bes4 r
  R2 * 2
  \bar "|."
}
