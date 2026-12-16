\version "2.26.0"

% Bars 1 to 4, also bars 9 to 12 and 100 to 103
lowerIIIA = {
  ees4 g8 |
  aes8 bes bes, |
  ees4 g8 |
  aes8 bes bes, |
}

% Bars 38 to 41, also bars 114 to 117
lowerIIIB = {
  bes,4 ees8 |
  d8 bes, ees |
  % 40
  bes,4 ees8 |
  d8 bes, ees |
}

% Bars 104 to 107, also bars 108 to 111
lowerIIIC = {
  ees4 g8 |
  aes8 f r |
  d8 ees r |
  c8 d bes, |
}

lowerIII = {
  \globalIII
  \clef bass
  \repeat volta 2 {
    \lowerIIIA
    ees4 aes8 |
    bes8 ees'16 bes g ees |
    bes8 ees'16 bes g ees |
    bes8 bes, bes |
    \lowerIIIA
    ees8 ees ees |
    d8 d d |
    c8 c c |
    bes,8 bes, bes, |
    aes,8 aes aes |
    g8 g g |
    f8 d ees |
    % 20
    bes,8 d bes, |
    ees8 c ees |
    f8 a f |
    bes8 bes bes |
    a8 a a |
    g8 g g |
    f8 f f |
    ees8 ees ees |
    d8 d d |
    c8 a, bes, |
    % 30
    ees8 ees ees |
    ees8 ees ees |
    f4 bes8 |
    a8 f bes |
    f4 bes8 |
    a8 f bes |
    f8 f, f, |
    f,8 f, f, |
    \lowerIIIB
    bes,8 bes, bes, |
    bes,8 bes bes, |
    ees8 c ees |
    f8 f, f |
    bes8 bes,16 c d ees |
    f8 f, f |
    bes,8 bes,16 c d ees |
    f8 f, f |
    % 50
    bes,8 c d |
    ees8 f g |
    ees8 f f, |
    bes,8 bes,16 c d ees |
    f8 f, f |
    bes,8 bes,16 c d ees |
    f8 f, f |
    bes,8 d bes, |
    ees8. f16 g8 |
    ees8 f f, |
    % 60
    bes,4. |
  }
  \repeat volta 2 {
    bes,4 d8 |
    ees8 f f, |
    bes,4 d8 |
    ees8 f f, |
    bes,4 ees8 |
    f8 bes16 f d bes, |
    f8 bes16 f d bes, |
    f8. ees16 d c |
    b,4. |
    % 70
    c16 b, c d ees c |
    f4. |
    g8 c'16 g ees c |
    g8 c'16 g ees c |
    g8 b g |
    c'8 c c' |
    f8 f, f |
    bes8 bes, bes |
    ees8 c c'~ |
    c'8 b4 |
    % 80
    c'8 c c'~ |
    c'8 b4 |
    c'8. bes16 a g |
    fis4. |
    g16 fis g a b g |
    c'8 c4 |
    d8 g16 d bes, g, |
    d8 g16 d bes, g, |
    d8 fis d |
    g8 g, g |
    % 90
    c8 c' c |
    f8 f, f |
    bes,8 g, g~ |
    g8 fis4 |
    g8 g, g~ |
    g8 fis4 |
    g8 g, c |
    d8 c bes, |
    c8 d d, |
    g,8 aes,16 bes, c d |
    % 100
    \lowerIIIA
    \lowerIIIC
    \lowerIIIC
    ees8 ees, ees |
    aes,8 aes, aes, |
    \lowerIIIB
    bes,8 bes bes, |
    bes,8 bes, bes, |
    % 120
    ees4 aes8 |
    g8 ees aes |
    ees4 aes8 |
    g8 ees aes |
    ees8 ees, ees |
    ees8 ees ees |
    aes8 aes aes |
    bes8 bes, bes, |
    ees8 ees16 f g aes |
    bes8 bes, bes |
    % 130
    ees8 ees16 f g aes |
    bes8 bes, bes |
    ees8 f g |
    aes8 bes c' |
    aes8 bes bes, |
    ees8 ees16 f g aes |
    bes8 bes, bes, |
    ees8 ees,16 f, g, aes, |
    bes,8 bes, bes, |
    ees8 g ees |
    % 140
    aes,8. bes,16 c8 |
    aes,8 bes, bes, |
  }
  \alternative {
    { ees16 g f ees d c | }
    { <ees, ees>4.\fermata | }
  }
  \fine
}
