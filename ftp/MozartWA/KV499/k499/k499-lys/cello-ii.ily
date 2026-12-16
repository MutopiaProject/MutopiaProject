\version "2.26.0"

% Bars 1 to 7, also bars 21 to 27
celloIIA = {
  d,4\f d d |
  d4 d d |
  d4 d d |
  d4 d, d, |
  d,4 d d |
  d2 fis4 |
  g4 e a |
}

% First part of the Menuetto from bar 1
celloMenuettoA = {
  % 1
  \celloIIA
  d4 d'
}

% Second part of the Menuetto
celloMenuettoB = {
  r4 |
  % 9
  b,4 d fis |
  % 10
  b4 b, r4 |
  gis,4 b, e, |
  a,4 a r4 |
  R2.*2 |
  \barNumberCheck 15
  cis4\f d e |
  % Keeps the slur off the sharp of bar 16
  a,2 a,8-\tweak details.accidental-collision #1000 (\p gis, |
  % Keeps the slur off the sharp of bar 17
  b,8 a,) a,4 a,8-\tweak details.accidental-collision #1000 ( gis, |
  b,8 a,) a,4 a, |
  a,2.~ |
  % 20
  a,4 r4 r4 |
  \celloIIA
  d4\fermata d'
}

celloII = {
  \clef bass
  % Menuetto
  \repeat volta 2 {
    r4 |
    \celloMenuettoA
  }
  \repeat volta 2 {
    \celloMenuettoB
  }
  % Trio
  \repeat volta 2 {
    r4 |
    % 29
    R2.*3 |
    \barNumberCheck 32
    r4 r4 cis4\sf( |
    d4\p) r4 e4( |
    f4) r4 bes4( |
    a4) r4 a,4( |
    d,4) d4
  }
  \repeat volta 2 {
    fis4\sf( |
    % 37
    g4-.\p) r4 d4\sf( |
    g,4-.\p) r4 g4\sf( |
    a4-.\p) r4 c4\sf( |
    % 40
    f,4-.\p) \tuplet 3/2 { f8-. g-. a-. } bes4 |
    e4~ \tuplet 3/2 { e8 f-. g-. } a4 |
    d4.\cresc e8 fis4 |
    g4.\f a8 bes4 |
    a4. b8 cis'4 |
    d'4-. d'-. e'8.(\trill d'32 e' |
    f'4) r4 r4 |
    r4 r4 a,4\f~( |
    % Keeps the slur off the sharp of bar 48
    \tuplet 3/2 { a,8 bes,) a,-. } \tuplet 3/2 { g,8 f, e, } \tuplet 3/2 { d,8-\tweak details.accidental-collision #1000 ( cis,) e,-. } |
    d,4-. d,-. e,8.(\trill d,32 e,) |
    % 50
    % Keeps the slur off the sharp of bar 50
    f,4-.\cresc f,-. gis,8.-\tweak details.accidental-collision #1000 (\trill fis,32 gis,) |
    a,4\f a, a, |
  }
  \alternative {
    {
      % 52
      d,4 d4
    }
    {
      % 52 second ending
      bes,4\p r4 bes4( |
    }
  }
  a4) r4 a,4( |
  bes,4\pp) r4 gis,4( |
  a,4) r4 a,4\f |
  % Return to the Menuetto from the segno, for the MIDI score
  \tag #'midi {
    \celloMenuettoA
    \celloMenuettoB
  }
}
