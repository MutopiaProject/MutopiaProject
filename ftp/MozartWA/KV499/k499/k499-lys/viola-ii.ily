\version "2.26.0"

% First part of the Menuetto from bar 1
violaMenuettoA = {
  % 1
  fis2.\f |
  c''2.( |
  b'2. |
  bes'2.) |
  a'2.~ |
  a'4( fis' d') |
  b'4 b cis'8.(\trill b32 cis') |
  d'4 r4
}

% Second part of the Menuetto
violaMenuettoB = {
  r4 |
  % 9
  r4 r4 fis'8( eis' |
  % 10
  g'8 fis') fis'4 r4 |
  r4 r4 e'8( dis' |
  fis'8 e') e'4 r4 |
  R2.*2 |
  \barNumberCheck 15
  e'4-.\f d'-. gis8( b) |
  d'4( cis') r4 |
  dis'2(\p fis'4) |
  cis'2 g'8( e') |
  d'4( gis b) |
  % 20
  e4 r4 r4 |
  fis2\f d''4 |
  % Keeps the slur off the natural of bar 22
  b'8-\tweak details.accidental-collision #1000 ( c'' d'' c'') c''4 |
  b'4. c''8 d''4 |
  e''4( bes') bes' |
  a'4( e' cis'') |
  d''4( a') a |
  d'4( b') cis''8.(\trill b'32 cis'') |
  d''4 r4
}

violaII = {
  \clef alto
  % Menuetto
  \repeat volta 2 {
    r4 |
    \violaMenuettoA
  }
  \repeat volta 2 {
    \violaMenuettoB
  }
  % Trio
  \repeat volta 2 {
    cis'4\sf( |
    % 29
    d'4\p) r4 e'4( |
    % 30
    f'4) r4 cis'4( |
    d'4) r4 bes4( |
    a4) a'4 e'4\sf( |
    d'4\p) r4 g'4( |
    f'4) r4 g'4( |
    a'4) r4 e'4( |
    d'4) r4
  }
  \repeat volta 2 {
    a4\sf( |
    % 37
    % Keeps the slur off the sharp of bar 37
    bes4-.\p) r4 a8.-\tweak details.accidental-collision #1000 (\sf fis16) |
    d'4\p r4 \tuplet 3/2 { bes'8(\sf g' e') } |
    c'4\p r4 g8.(\sf e16) |
    % 40
    c'4\p r4 f'4( |
    e'8.) f'16 g'4 \tuplet 3/2 { g'8( e' cis') } |
    cis''4(\cresc e'') d'4~ |
    \tuplet 3/2 { d'8\f e' fis' } g'2~ |
    g'8.( f'16 e'4) e'4 |
    f'4-. f'-. g'8.(\trill f'32 g' |
    a'4) r4 a4\sf~( |
    % Keeps the slur off the sharp of bar 47
    \tuplet 3/2 { a8\p bes) a-. } \tuplet 3/2 { g8 f e } \tuplet 3/2 { d8-\tweak details.accidental-collision #1000 ( cis) e-. } |
    d4-. d-. e8.(\trill d32 e |
    f4-.) f-. g8.(\trill f32 g |
    % 50
    % Keeps the slur off the natural of bar 50
    a4)\cresc a'4-\tweak details.accidental-collision #1000 ( b') |
    \tuplet 3/2 { a'8\f a' a' } \tuplet 3/2 { a8 a a } \tuplet 3/2 { e'8 e' e' } |
  }
  \alternative {
    {
      % 52
      d'4 r4
    }
    {
      % 52 second ending
      \tuplet 3/2 { d'8\p d' d' } \tuplet 3/2 { d'8 d' d' } \tuplet 3/2 { d'8 d' d' } |
    }
  }
  \tuplet 3/2 { d'8 d' d' } \tuplet 3/2 { a8 a a } \tuplet 3/2 { g8 g g } |
  % Keeps the pp off the bar line
  \tuplet 3/2 { f8-\tweak extra-spacing-width #'(-0.5 . 0) \pp f f } \tuplet 3/2 { f8 f f } \tuplet 3/2 { <d b>8 q q } |
  \tuplet 3/2 { <d a>8 q q } \tuplet 3/2 { q8 q q } \tuplet 3/2 { <e g>8\f q q } |
  % Return to the Menuetto from the segno, for the MIDI score
  \tag #'midi {
    \violaMenuettoA
    \violaMenuettoB
  }
}
