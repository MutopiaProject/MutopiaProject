\version "2.26.0"

violinTwoII = {
  \clef treble
  % Menuetto
  \repeat volta 2 {
    r4 |
    % 1
    d'8(\f fis' a' fis' a' fis') |
    d'8( fis' a' fis' a' fis') |
    d'8( g' d'' g' d'' g') |
    d'8( g' d'' g' d'' g') |
    e'8( g' cis'' g' cis'' g') |
    fis'8( a' d'' a' d'' a') |
    fis'8( g' a' g' e' g') |
    fis'4 r4
  }
  \repeat volta 2 {
    r4 |
    % 9
    b'8( ais' cis'' b') ais'4 |
    % 10
    cis''4( b') r4 |
    e'8( cis' fis' e') gis'4 |
    gis''4( a'') cis''\p |
    d''4 b' cis'' |
    a'4 b' gis' |
    a'4-.\f fis'-. b8( d') |
    gis'4( a') r4 |
    c''4(\p b' a') |
    e'8( g' bes'4 a') |
    gis'4( f' e'8 d') |
    % 20
    cis'4 r4 r4 |
    d'8(\f fis' a' fis' a' fis') |
    d'8( fis' a' fis' a' fis') |
    d'8( g' b' g' b' g') |
    d'8( g' e'' g' e'' g') |
    e'8( g' cis'' g' e'' g') |
    fis'8( a' d'' a' d' a') |
    a'8( g') fis'( g' e' g') |
    fis'4 r4
  }
  % Trio
  \repeat volta 2 {
    e'4\sf( |
    % 29
    f'4\p) r4 g'4( |
    % 30
    \tuplet 3/2 { a'8) a' a' } \tuplet 3/2 { a'8 a' a' } \tuplet 3/2 { a'8 a' a' } |
    \tuplet 3/2 { a'8 a' a' } \tuplet 3/2 { a'8 a' a' } \tuplet 3/2 { d''8 d'' d'' } |
    cis''4 r4 g'4\sf( |
    f'4\p) r4 bes'4( |
    \tuplet 3/2 { a'8) d'' d'' } \tuplet 3/2 { d''8 d'' d'' } \tuplet 3/2 { d''8 d'' d'' } |
    \tuplet 3/2 { d''8 d'' d'' } \tuplet 3/2 { d'8 d' d' } \tuplet 3/2 { g'8 g' g' } |
    f'4 r4
  }
  \repeat volta 2 {
    d''4\sf~( |
    % 37
    \tuplet 3/2 { d''8\p ees'') d''-. } \tuplet 3/2 { c''8 bes' a' } \tuplet 3/2 { g'8( fis') a'-. } |
    g'4 r4 c''4\sf~( |
    \tuplet 3/2 { c''8\p d'') c''-. } \tuplet 3/2 { bes'8 a' g' } \tuplet 3/2 { f'8( e') g'-. } |
    % 40
    f'4 c''4~ \tuplet 3/2 { c''8 bes'-. a'-. } |
    \tuplet 3/2 { fis'8( g') a'-. } bes'4 \tuplet 3/2 { bes'8( a') g'-. } |
    \tuplet 3/2 { e'8( f') e'-. } d'4 r4 |
    r4 r4 d''4\f~ |
    \tuplet 3/2 { d''8 e''-. d''-. } \tuplet 3/2 { cis''8 b' a' } \tuplet 3/2 { g'8 f' e' } |
    d'4 r4 a'4\sf~( |
    \tuplet 3/2 { a'8\p bes') a' } \tuplet 3/2 { g'8 f' e' } \tuplet 3/2 { d'8( cis') e'-. } |
    d'4-. d'-. e'8.(\trill d'32 e' |
    f'4-.) f'-. g'8.(\trill f'32 g' |
    \tuplet 3/2 { a'8) a' a' } \tuplet 3/2 { a'8 a' a' } \tuplet 3/2 { a'8 a' a' } |
    % 50
    \tuplet 3/2 { a'8\cresc d' d'' } \tuplet 3/2 { d''8 d' d'' } \tuplet 3/2 { d''8 d' d'' } |
    \tuplet 3/2 { d''8\f d'' d'' } \tuplet 3/2 { d'8 d' d' } \tuplet 3/2 { g'8 g' g' } |
  }
  \alternative {
    {
      % 52
      f'4 r4
    }
    {
      % 52 second ending
      \tuplet 3/2 { f'8\p f' f' } \tuplet 3/2 { g'8 g' g' } \tuplet 3/2 { gis'8 gis' gis' } |
    }
  }
  \tuplet 3/2 { a'8 a' a' } \tuplet 3/2 { f'8 f' f' } \tuplet 3/2 { e'8 e' e' } |
  d'4\pp d' e'8.(\trill d'32 e' |
  f'4) f' cis'8.(\f\trill b32 cis') |
}
