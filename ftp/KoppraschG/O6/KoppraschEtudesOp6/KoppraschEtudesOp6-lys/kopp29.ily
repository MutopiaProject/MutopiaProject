koppTwentyNine = \relative c''
{
  \transposition f
  \key c \major
  \time 4/4

  \partial 8*3 g8\f\< a b |
  c-.\! e,[\p d c] b-. g'[\f b c] |
  d-. f,[\p e d] c-. g'[\f c d] |
  e-. g,[\p f e] d-. a'[\f d c] |
  b-. g[\p d b] g-. g[\f a b] |
  c-. e'[\p d c] b-. g,[\f b c] |
  d-. f'[\p e d] c-. g,[\f c d] |
  e-. g'[\p f e] d-. f,,[\f g a] |
  b-. d'[\p b g] c4 r |
  r2 r8 e[_\markup{\dynamic p dolce} d cis] |
  d d,[ fis g] a e'[ d cis] |
  d d,[ g a] b d[ c b] |
  a c,[ d e] fis c'[ b a] |
  g g[ d b] g4 r |
  r2 r8 \clef bass g,[\f a b] |
  c \clef treble e''[\p c g] e \clef bass c,[\f d e] |
  f \clef treble f''[\p c a] f f,[\f g a] |
  b f''[\p d b] g g,[\f a b] |
  c c'[\p g e] c4 r\fermata | \bar ".|:-||" \break
  \once \override Score.RehearsalMark.break-visibility = #begin-of-line-invisible
  \once \override Score.RehearsalMark.direction = #DOWN
  \once \override Score.RehearsalMark.font-size = 0
  \once \override Score.RehearsalMark.self-alignment-X = #right
  \mark \markup{\bold {Fine} }

  \repeat volta 2
  {
    \partial 4 \tuplet 3/2 {e8( fis gis)} |
    \tuplet 3/2 {a( e) a} \tuplet 3/2 {c( b) a} \tuplet 3/2 {b( e,) b'} \tuplet 3/2 {d( c) b} |
    \tuplet 3/2 {c( e) a,-.} \tuplet 3/2 {c( e) a,-.} \tuplet 3/2 {b( e) e,-.} \tuplet 3/2 {b'( e) e,-.} |
    \tuplet 3/2 {a( e) a} \tuplet 3/2 {c( b) a} \tuplet 3/2 {b( e,) b'} \tuplet 3/2 {d( c) b} |
    \tuplet 3/2 {c( e) a,-.} \tuplet 3/2 {b( e) e,-.} a4
  } \break
  \repeat volta 2
  {
    \tuplet 3/2 {a8(_\markup{\italic "cresc."} b) cis} |
    \tuplet 3/2 {d( a) d-.} \tuplet 3/2 {e( a,) e'-.} \tuplet 3/2 {f( a,) f'-.} \tuplet 3/2 {e( a,) e'-.} |
    \tuplet 3/2 {d( a) d-.} \tuplet 3/2 {c( a) c-.} \tuplet 3/2 {b( e,) e'-.} \tuplet 3/2 {b( e,) e'-.} |
    \tuplet 3/2 {a,( e) a-.} \tuplet 3/2 {c( b) a-.} \tuplet 3/2 {b( e,) b'-.} \tuplet 3/2 {d( c) b-.} |
    \tuplet 3/2 {c( e) e,-.} \tuplet 3/2 {b'( e) e,-.} a4
  }
  \partial 8*5 r2\fermata r8 \bar "|."
  \once \override Score.RehearsalMark.break-visibility = #begin-of-line-invisible
  \once \override Score.RehearsalMark.direction = #DOWN
  \once \override Score.RehearsalMark.font-size = 0
  \once \override Score.RehearsalMark.self-alignment-X = #right
  \mark \markup{\bold {Da Capo al Fine.} }
}
