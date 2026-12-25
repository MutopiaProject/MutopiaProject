\version "2.26.0"

\header {
  dedication = "Au Comte H. de San Martino et Valperga"
  title = "Hymne au soleil"

  mutopiacomposer = "BoulangerL"
  poet = "Casimir Delavigne"
  mutopiainstrument = "Voice (Contralto), Choir (SATB), Piano"
  date = "1912"
  source = "G. Ricordi, New York, 1918 (plate 116511)"
  style = "Modern"
  maintainer = "Yiyu Zhou"

  license = "CC0-1.0"
}

% Page and system numbers in the comments refer to the source edition

global = {
  % Page 1, system 1: bars 1-3
  \key e \minor
  \time 6/4
  \tempo "Modéré - très marqué"
  s1. |                                   % 1
  s1. |                                   % 2
  \tempo "Allarg."
  s1. |                                   % 3
  % Page 1, system 2: bars 4-6
  s1. |                                   % 4
  % "a tempo" over the choir and "a tempo, quarter = 135" over the piano
  \tempo "a tempo" 4 = 135
  s1. |                                   % 5
  s1. |                                   % 6
  % Page 2, system 1: bars 7-9
  s1. |                                   % 7
  s1. |                                   % 8
  s1. |                                   % 9
  % Page 2, system 2: bars 10-12
  s1. |                                   % 10
  s1. |                                   % 11
  s1. |                                   % 12
  % Page 3, system 1: bars 13-15
  \mark 1
  s1. |                                   % 13
  s1. |                                   % 14
  s1. |                                   % 15
  % Page 3, system 2: bars 16-18
  s1. |                                   % 16
  \mark 2
  s1. |                                   % 17
  s1. |                                   % 18
  % Page 4, system 1: bars 19-21
  % Printed over the choir and over the piano, without a full stop
  \tempo "rall"
  s1. |                                   % 19
  \tempo "a tempo"
  s1. |                                   % 20
  s1. |                                   % 21
  % Page 4, system 2: bars 22-25
  % Printed over the choir and over the piano
  \tempo "Plus lent"
  \time 2/4
  s2 |                                    % 22
  \time 3/4
  s2. |                                   % 23
  \time 2/4
  s2 |                                    % 24
  \time 3/4
  s2. |                                   % 25
  % Page 5, system 1: bars 26-28
  % "rall" printed without a full stop over the choir and over the
  % piano, from the first chord of the bar
  \tempo "rall"
  s2. |                                   % 26
  \mark 3
  \key e \major
  \tempo "Plus vite"
  s2. |                                   % 27
  \time 4/4
  s1 |                                    % 28
  % Page 5, system 2: bars 29-31
  \time 3/4
  s2. |                                   % 29
  s2. |                                   % 30
  s2. |                                   % 31
  % Page 6, system 1: bars 32-34
  s2. |                                   % 32
  s2. |                                   % 33
  s2. |                                   % 34
  % Page 6, system 2: bars 35-37
  s2. |                                   % 35
  \mark 4
  s2. |                                   % 36
  % "Lent" over the choir, "Lent" with the metronome mark over the piano
  \time 4/4
  \tempo "Lent" 4 = 60
  s1 |                                    % 37
  % Page 7, system 1: bars 38-40
  s1 |                                    % 38
  \time 2/4
  s2 |                                    % 39
  \time 2/2
  \tempo "Assez vite"
  s1 |                                    % 40
  % Page 7, system 2: bars 41-43
  \time 6/4
  \tempo "Sans lenteur"
  s1. |                                   % 41
  s1. |                                   % 42
  s1. |                                   % 43
  % Page 7, system 3: bars 44-46
  s1. |                                   % 44
  s1. |                                   % 45
  \tempo "Large"
  s1. |                                   % 46
  % Page 8, system 1: bars 47-48
  s1. |                                   % 47
  s1. |                                   % 48
  % Page 8, system 2: bars 49-50
  s1. |                                   % 49
  s1. |                                   % 50
  % Page 8, system 3: bars 51-52
  s1. |                                   % 51
  s1. |                                   % 52
  % Page 9, system 1: bars 53-54
  s1. |                                   % 53
  s1. |                                   % 54
  % Page 9, system 2: bars 55-56
  s1. |                                   % 55
  s1. |                                   % 56
  % Page 10, system 1: bars 57-58
  s1. |                                   % 57
  s4 \tempo "rall" s4*5 |                 % 58
  % Page 10, system 2: bars 59-62
  \key e \minor
  \time 6/4
  \tempo "a tempo"
  s1. |                                   % 59
  s2. \tempo "Allarg." s2. |              % 60
  s1. |                                   % 61
  s1. |                                   % 62
  % Page 10, system 3: bars 63-66
  \mark 5
  \tempo "a tempo"
  s1. |                                   % 63
  s1. |                                   % 64
  s1. |                                   % 65
  s1. |                                   % 66
  % Page 11, system 1: bars 67-69
  s1. |                                   % 67
  s1. |                                   % 68
  s1. |                                   % 69
  % Page 11, system 2: bars 70-72
  \mark 6
  s1. |                                   % 70
  s1. |                                   % 71
  s1. |                                   % 72
  % Page 12, system 1: bars 73-76
  s1. |                                   % 73
  \mark 7
  \tempo "Très puissant"
  s1. |                                   % 74
  s1. |                                   % 75
  s1. |                                   % 76
  % Page 12, system 2: bars 77-80
  s1. |                                   % 77
  s1. |                                   % 78
  s1. |                                   % 79
  s1. |                                   % 80
  \fine
}

soprano = {
  % Page 1, system 1: bars 1-3
  R1.*3 | % 1-3
  % Page 1, system 2: bars 4-6
  R1. |                                   % 4
  r4 e'4\mf e' e' d' fis' |               % 5
  e'4\< g' g' a' a' b'\! |                % 6
  % Page 2, system 1: bars 7-9
  e''1.\f\( |                             % 7
  e''4\) r4 r4 r2. |                      % 8
  r4 g'4\mf e' a' a' cis'' |              % 9
  % Page 2, system 2: bars 10-12
  b'4 d''\< fis'' e'' e'' gis''\! |       % 10
  fis''1.\f ~ |                           % 11
  fis''4 r4 r4 r2. |                      % 12
  % Page 3, system 1: bars 13-15
  r4 gis'4\p gis' gis' fis' ais' |        % 13
  gis'4 bis'\< dis'' ais' cis'' eis''\! | % 14
  % Divisi printed as two heads together, with a slur for each part;
  % written as a chord
  <fis'' b''>1.\ff\( |                    % 15
  % Page 3, system 2: bars 16-18
  % The divisi is printed on two stems, both down, in the same rhythm; it
  % is written as a chord, as in bar 15.
  <fis'' b''>4\) r4 r4 r2. |                % 16
  r4 g'4\mf g' g' f' a' |                 % 17
  g'1.\( |                               % 18
  % Page 4, system 1: bars 19-21
  g'4\) b\< d' f' aes' c''\! |              % 19
  \after 1 \< e''1.\f ~ |                 % 20
  e''1. ~ |                               % 21
  % Page 4, system 2: bars 22-25
  e''4\! r4 |                             % 22
  R2. |                                   % 23
  R2 |                                    % 24
  R2. |                                   % 25
  % Page 5, system 1: bars 26-28
  R2. |                                   % 26
  % Instruction printed over the choir only, above the soprano staff
  R2.-"(chaque entrée doit être bien marquée)" |  % 27
  R1 |                                    % 28
  % Page 5, system 2: bars 29-31
  b'4\f fis''4 gis''4 ~ |                 % 29
  gis''4 gis'8\mf fis'8 gis'8 gis'8 |     % 30
  cis''4. cis''8 b'8 a'8 |                % 31
  % Page 6, system 1: bars 32-34
  b'2 b'8 b'8 |                           % 32
  dis''4.\< dis''8 cis''8 dis''8\! |      % 33
  f''4.\< f'8 g'8 f'8\! |                 % 34
  % Page 6, system 2: bars 35-37
  a'8 g'8 a'4. a'8 |                      % 35
  R2. |                                   % 36
  r4 a'8.\ff a'16 a'8 a'8 a'4 |           % 37
  % Page 7, system 1: bars 38-40
  b'4.\< b'8 cis''2\!~ |                  % 38
  cis''4 r4 |                             % 39
  R1 |                                    % 40
  % Page 7, system 2: bars 41-43
  R1.*3 | % 41-43
  % Page 7, system 3: bars 44-46
  R1.*3 | % 44-46
  % Page 8, system 1: bars 47-48
  R1.*2 | % 47-48
  % Page 8, system 2: bars 49-50
  R1.*2 | % 49-50
  % Page 8, system 3: bars 51-52
  R1.-"Dans la coulisse" |                % 51
  r4 bes'4\pp bes'4 bes'4 aes'4 c''4 |    % 52
  % Page 9, system 1: bars 53-54
  % The source prints a small A sharp in parentheses after the tied B flat,
  % as in the contralto (D sharp) and tenor (A sharp): an enharmonic
  % reminder before the sharps of bar 54, not encoded
  bes'2.~ bes'4 r4 r4 |                   % 53
  r4 cis''4\pp cis'' cis'' dis'' b'\> |   % 54
  % Page 9, system 2: bars 55-56
  g''1.\ppp\( |                           % 55
  g''4\) r4 r4 r2. |                      % 56
  % Page 10, system 1: bars 57-58
  R1.*2 | % 57-58
  % Page 10, system 2: bars 59-62
  R1.*4 | % 59-62
  % Page 10, system 3: bars 63-66
  r4 e'4\mf e' e' d' fis' |               % 63
  e'4\< g' g' a' a' b'\! |                % 64
  e''1.\f\( |                             % 65
  e''8\) r8 g'4\mf e' a' a' cis'' |       % 66
  % Page 11, system 1: bars 67-69
  b'4\< d'' fis'' e'' e'' gis''\! |       % 67
  fis''1.\f~ |                            % 68
  fis''4 r4 r4 r2. |                      % 69
  % Page 11, system 2: bars 70-72
  R1. |                                   % 70
  r4 e'4\p\< g' d' f' aes' |              % 71
  ees'4 fis' a' e' g' ais'\! |            % 72
  % Page 12, system 1: bars 73-76
  fis''2.\f\( fis''4\) r4 r4 |            % 73
  r4 gis'4\ff gis' a' a' cis'' |          % 74
  e''2.-"de plus en plus f"\( e''4\) r4 r4 |  % 75
  r4 gis'4 gis' a' a' cis'' |             % 76
  % Page 12, system 2: bars 77-80
  e''1.~ |                                % 77
  e''1.~\< |                              % 78
  e''4\! r4 r4 r2. |                      % 79
  R1. |                                   % 80
  % Place and date of composition, printed under the last system
  \textEndMark "Gargenville 1912"
}

sopranoWords = \lyricmode {
  % Page 1, system 2
  Du so -- leil qui re --
  naît bé -- nis -- sons la puis --
  % Page 2, system 1
  san -- ce;
  A -- vec tout l'u -- ni --
  % Page 2, system 2
  vers cé -- lé -- brons son re --
  tour. __
  % Page 3, system 1
  Cou -- ron -- né de splen --
  deur, il se lève il s'é --
  lan --
  % Page 3, system 2
  ce.
  Le ré -- veil de la
  ter --
  % Page 4, system 1
  re,
  est un hym -- ne d'a --
  mour. __
  % Page 5, system 2
  Sept cour -- siers __
  Qu'en par -- tant le
  Dieu con -- tient à
  % Page 6, system 1
  pei -- ne En --
  flam -- ment l'ho -- ri --
  zon de leur brû --
  % Page 6, system 2
  lante ha -- lei -- ne.
  O So -- leil fé -- cond,
  % Page 7, system 1
  tu pa -- rais! __
  % Page 8, system 3
  Du so -- leil qui re --
  % Page 9, system 1
  naît __
  Cé -- lé -- brons la puis --
  % Page 9, system 2
  san -- ce
  % Page 10, system 3
  Du so -- leil qui re --
  naît bé -- nis -- sons la puis --
  san --
  ce, A -- vec tout l'u -- ni --
  % Page 11, system 1
  vers cé -- lé -- brons son re --
  tour. __
  % Page 11, system 2
  Cou -- ron -- né de splen --
  deur, il se lève il s'é --
  % Page 12, system 1
  lan -- ce!
  Le ré -- veil de la
  ter -- re,
  est un hym -- ne d'a --
  % Page 12, system 2
  mour. __
}

alto = {
  % Page 1, system 1: bars 1-3
  R1.*3 | % 1-3
  % Page 1, system 2: bars 4-6
  R1. |                                   % 4
  r4 b4\mf b b a cis' |                   % 5
  b4\< d' d' e' e' fis'\! |               % 6
  % Page 2, system 1: bars 7-9
  g'1.\f\( |                              % 7
  g'4\) r4 r4 r2. |                       % 8
  r4 d'4\mf b e' e' gis' |                % 9
  % Page 2, system 2: bars 10-12
  % Fifth note: head partly white (plate defect, also in the user's
  % copy); a quarter by the bar's arithmetic, G sharp carried from note 4
  fis'4 fis'\< a' gis' gis' b'\! |        % 10
  a'1.\f ~ |                              % 11
  a'4 r4 r4 r2. |                         % 12
  % Page 3, system 1: bars 13-15
  r4 dis'4\p dis' dis' cis' eis' |        % 13
  gis'4 bis'\< dis'' ais' cis'' eis''\! | % 14
  d''1.\ff\( |                            % 15
  % Page 3, system 2: bars 16-18
  d''4\) r4 r4 r2. |                        % 16
  r4 d'4\mf d' d' c' e' |                 % 17
  d'1.\( |                               % 18
  % Page 4, system 1: bars 19-21
  d'4\) b\< d' f' aes' c''\! |              % 19
  \after 1 \< b'1.\f ~ |                  % 20
  b'1. ~ |                                % 21
  % Page 4, system 2: bars 22-25
  b'4\! r4 |                              % 22
  R2. |                                   % 23
  R2 |                                    % 24
  R2. |                                   % 25
  % Page 5, system 1: bars 26-28
  R2.*2 |                                 % 26-27
  r2 e'4\f b'4 |                          % 28
  % Page 5, system 2: bars 29-31
  cis''2 b'8 a'8 |                        % 29
  gis'8 gis'8 cis'4. cis'8 |              % 30
  gis'8 fis'8 a'4 e'8 r8 |                % 31
  % Page 6, system 1: bars 32-34
  r8 d'8 e'4. d'8 |                       % 32
  gis'8 fis'8 gis'4 ~ gis'8 r8 |          % 33
  a'4 a'4. a'8 |                          % 34
  % Page 6, system 2: bars 35-37
  fis'8 e'8 fis'2\( |                     % 35
  fis'4\) r4 r4 |                         % 36
  r4 fis'8.\ff fis'16 fis'8 fis'8 fis'4 | % 37
  % Page 7, system 1: bars 38-40
  gis'4.\< gis'8 cis'2\!~ |               % 38
  cis'4 r4 |                              % 39
  R1 |                                    % 40
  % Page 7, system 2: bars 41-43
  R1.*3 | % 41-43
  % Page 7, system 3: bars 44-46
  R1.*3 | % 44-46
  % Page 8, system 1: bars 47-48
  R1.*2 | % 47-48
  % Page 8, system 2: bars 49-50
  R1.*2 | % 49-50
  % Page 8, system 3: bars 51-52
  R1. |                                   % 51
  r4 ees'4\pp ees'4 ees'4 des'4 f'4 |     % 52
  % Page 9, system 1: bars 53-54
  ees'2.~ ees'4 r4 r4 |                   % 53
  r4 gis'4\pp gis' gis' ais' fis'\> |     % 54
  % Page 9, system 2: bars 55-56
  c''1.\ppp\( |                           % 55
  c''4\) r4 r4 r2. |                      % 56
  % Page 10, system 1: bars 57-58
  R1.*2 | % 57-58
  % Page 10, system 2: bars 59-62
  R1.*4 | % 59-62
  % Page 10, system 3: bars 63-66
  r4 b4\mf b b a cis' |                   % 63
  b4\< d' d' e' e' fis'\! |               % 64
  g'1.\f\( |                              % 65
  g'8\) r8 d'4\mf b e' e' gis' |          % 66
  % Page 11, system 1: bars 67-69
  fis'4\< fis' a' gis' gis' b'\! |        % 67
  a'1.\f~ |                               % 68
  a'4 r4 r4 r2. |                         % 69
  % Page 11, system 2: bars 70-72
  R1. |                                   % 70
  r4 e'4\p\< g' d' f' aes' |              % 71
  ees'4 fis' a' e' g' ais'\! |            % 72
  % Page 12, system 1: bars 73-76
  dis''2.\f\( dis''4\) r4 r4 |            % 73
  r4 dis'4\ff dis' e' e' fis' |           % 74
  g'2.\( g'4\) r4 r4 |                    % 75
  r4 eis'4 eis' fis' fis' a' |            % 76
  % Page 12, system 2: bars 77-80
  b'1.~ |                                 % 77
  b'1.~\< |                               % 78
  b'4\! r4 r4 r2. |                       % 79
  R1. |                                   % 80
}

altoWords = \lyricmode {
  % Page 1, system 2
  Du so -- leil qui re --
  naît bé -- nis -- sons la puis --
  % Page 2, system 1
  san -- ce;
  A -- vec tout l'u -- ni --
  % Page 2, system 2
  vers cé -- lé -- brons son re --
  tour. __
  % Page 3, system 1
  Cou -- ron -- né de splen --
  deur, il se lève il s'é --
  lan --
  % Page 3, system 2
  ce.
  Le ré -- veil de la
  ter --
  % Page 4, system 1
  re,
  est un hym -- ne d'a --
  mour. __
  % Page 5, system 1
  Sept cour --
  % Page 5, system 2
  siers Qu'en par --
  tant le Dieu con --
  tient à pei -- ne,
  % Page 6, system 1
  En -- flam -- ment
  l'ho -- ri -- zon __
  de leur brû --
  % Page 6, system 2
  lante ha -- lei --
  ne.
  O So -- leil fé -- cond,
  % Page 7, system 1
  tu pa -- rais! __
  % Page 8, system 3
  Du so -- leil qui re --
  % Page 9, system 1
  naît __
  Cé -- lé -- brons la puis --
  % Page 9, system 2
  san -- ce
  % Page 10, system 3
  Du so -- leil qui re --
  naît bé -- nis -- sons la puis --
  san --
  ce, A -- vec tout l'u -- ni --
  % Page 11, system 1
  vers cé -- lé -- brons son re --
  tour. __
  % Page 11, system 2
  Cou -- ron -- né de splen --
  deur, il se lève il s'é --
  % Page 12, system 1
  lan -- ce!
  Le ré -- veil de la
  ter -- re,
  est un hym -- ne d'a --
  % Page 12, system 2
  mour. __
}

tenor = {
  % Page 1, system 1: bars 1-3
  R1.*3 | % 1-3
  % Page 1, system 2: bars 4-6
  R1. |                                   % 4
  r4 g4\mf g g fis a |                    % 5
  g4\< b b cis' cis' d'\! |               % 6
  % Page 2, system 1: bars 7-9
  b1.\f\( |                               % 7
  b4\) r4 r4 r2. |                        % 8
  r4 b4\mf g cis' cis' e' |               % 9
  % Page 2, system 2: bars 10-12
  d'4 a\< cis' b b dis'\! |               % 10
  cis'1.\f ~ |                            % 11
  cis'4 r4 r4 r2. |                       % 12
  % Page 3, system 1: bars 13-15
  r4 b4\p b b ais cis' |                  % 13
  gis4 bis\< dis' ais cis' eis'\! |       % 14
  fis'1.\ff\( |                           % 15
  % Page 3, system 2: bars 16-18
  fis'4\) r4 r4 r2. |                       % 16
  r4 b4\mf b b aes c' |                   % 17
  b1.\( |                                % 18
  % Page 4, system 1: bars 19-21
  b4\) b\< d' f aes c'\! |                  % 19
  \after 1 \< g'1.\f ~ |                  % 20
  g'1. ~ |                                % 21
  % Page 4, system 2: bars 22-25
  g'4\! r4 |                              % 22
  R2. |                                   % 23
  R2 |                                    % 24
  R2. |                                   % 25
  % Page 5, system 1: bars 26-28
  R2.*2 |                                 % 26-27
  b4\f fis'4 gis'4. fis'8 |               % 28
  % Page 5, system 2: bars 29-31
  e'4( dis'8) cis'8 dis'8 e'8 |           % 29
  % mf on the entry "En" from the Paris print; the New York print has
  % none here
  eis'4 r4 r8 gis8\mf |                   % 30
  cis'2 ~ cis'8 e'8 |                     % 31
  % Page 6, system 1: bars 32-34
  d'8 g'8 g'4 ~ g'8 r8 |                  % 32
  r4 r4 aes4 |                            % 33
  c'2 c'4 |                               % 34
  % Page 6, system 2: bars 35-37
  a8 b8 a2\( |                            % 35
  a4\) r4 r4 |                            % 36
  r4 d'8.\ff d'16 d'8 d'8 d'4 |           % 37
  % Page 7, system 1: bars 38-40
  e'4.\< e'8 eis'2\!~ |                   % 38
  eis'4 r4 |                              % 39
  R1 |                                    % 40
  % Page 7, system 2: bars 41-43
  R1.*3 | % 41-43
  % Page 7, system 3: bars 44-46
  R1.*3 | % 44-46
  % Page 8, system 1: bars 47-48
  R1.*2 | % 47-48
  % Page 8, system 2: bars 49-50
  R1.*2 | % 49-50
  % Page 8, system 3: bars 51-52
  R1. |                                   % 51
  r4 bes4\pp bes4 bes4 aes4 c'4 |         % 52
  % Page 9, system 1: bars 53-54
  bes2.~ bes4 r4 r4 |                     % 53
  r4 cis'4\pp cis' cis' dis' b\> |        % 54
  % Page 9, system 2: bars 55-56
  g'1.\ppp\( |                            % 55
  g'4\) r4 r4 r2. |                       % 56
  % Page 10, system 1: bars 57-58
  R1.*2 | % 57-58
  % Page 10, system 2: bars 59-62
  R1.*4 | % 59-62
  % Page 10, system 3: bars 63-66
  r4 g4\mf g g fis a |                    % 63
  g4\< b b cis' cis' d'\! |               % 64
  b1.\f\( |                               % 65
  b8\) r8 b4\mf g cis' cis' e' |          % 66
  % Page 11, system 1: bars 67-69
  d'4\< a cis' b b dis'\! |               % 67
  cis'1.\f~ |                             % 68
  cis'4 r4 r4 r2. |                       % 69
  % Page 11, system 2: bars 70-72
  r4 <g c'>4\p <g c'> <g c'> <f bes> <a d'> |  % 70
  <g c'>4 e\< g d f aes |                 % 71
  ees4 fis a e g ais\! |                  % 72
  % Page 12, system 1: bars 73-76
  fis'2.\f\( fis'4\) r4 r4 |              % 73
  r4 bis4\ff bis cis' cis' e' |           % 74
  b2.\( b4\) r4 r4 |                      % 75
  r4 cis'4 cis' e' e' fis' |              % 76
  % Page 12, system 2: bars 77-80
  % Bars 77-79: G sharp, and the E major close of the piano, as in the New
  % York print; the Paris first edition and the autograph have G natural
  gis'1.~ |                               % 77
  gis'1.~\< |                             % 78
  gis'4\! r4 r4 r2. |                     % 79
  R1. |                                   % 80
}

tenorWords = \lyricmode {
  % Page 1, system 2
  Du so -- leil qui re --
  naît bé -- nis -- sons la puis --
  % Page 2, system 1
  san -- ce;
  A -- vec tout l'u -- ni --
  % Page 2, system 2
  vers cé -- lé -- brons son re --
  tour. __
  % Page 3, system 1
  Cou -- ron -- né de splen --
  deur, il se lève il s'é --
  lan --
  % Page 3, system 2
  ce.
  Le ré -- veil de la
  ter --
  % Page 4, system 1
  re,
  est un hym -- ne d'a --
  mour. __
  % Page 5, system 1
  Sept cour -- siers, En --
  % Page 5, system 2
  flam -- ment l'ho -- ri --
  zon En --
  flam -- ment
  % Page 6, system 1
  l'ho -- ri -- zon __
  de
  leur brû --
  % Page 6, system 2
  lante ha -- lei --
  ne.
  O So -- leil fé -- cond,
  % Page 7, system 1
  tu pa -- rais! __
  % Page 8, system 3
  Du so -- leil qui re --
  % Page 9, system 1
  naît __
  Cé -- lé -- brons la puis --
  % Page 9, system 2
  san -- ce
  % Page 10, system 3
  Du so -- leil qui re --
  naît bé -- nis -- sons la puis --
  san --
  ce, A -- vec tout l'u -- ni --
  % Page 11, system 1
  vers cé -- lé -- brons son re --
  tour. __
  % Page 11, system 2
  Cou -- ron -- né de splen --
  deur, il se lève il s'é -- lance,
  il se lève il s'é --
  % Page 12, system 1
  lan -- ce!
  Le ré -- veil de la
  ter -- re,
  est un hym -- ne d'a --
  % Page 12, system 2
  mour. __
}

bass = {
  % Page 1, system 1: bars 1-3
  R1.*3 | % 1-3
  % Page 1, system 2: bars 4-6
  R1. |                                   % 4
  r4 e4\mf e e d fis |                    % 5
  e4\< g g a a b\! |                      % 6
  % Page 2, system 1: bars 7-9
  e1.\f\( |                               % 7
  e4\) r4 r4 r2. |                        % 8
  r4 g4\mf e a a cis' |                   % 9
  % Page 2, system 2: bars 10-12
  b4 d\< fis e e gis\! |                  % 10
  fis1.\f ~ |                             % 11
  fis4 r4 r4 r2. |                        % 12
  % Page 3, system 1: bars 13-15
  r4 gis4\p gis gis fis ais |             % 13
  gis4 bis,\< dis ais, cis eis\! |        % 14
  b1.\ff\( |                              % 15
  % Page 3, system 2: bars 16-18
  b4\) r4 r4 r2. |                          % 16
  r4 g4\mf g g f a |                      % 17
  g1.\( |                                % 18
  % Page 4, system 1: bars 19-21
  g4\) b\< d' f aes c'\! |                  % 19
  \after 1 \< e'1.\f ~ |                  % 20
  e'1. ~ |                                % 21
  % Page 4, system 2: bars 22-25
  e'4\! r4 |                              % 22
  R2. |                                   % 23
  R2 |                                    % 24
  R2. |                                   % 25
  % Page 5, system 1: bars 26-28
  R2. |                                   % 26
  r4 e4\f b4 |                            % 27
  cis'2. b8 a8 |                          % 28
  % Page 5, system 2: bars 29-31
  gis2 ~ gis8 fis8 |                      % 29
  % Solid slur over two syllables ("flam -- ment"): phrasing slur
  cis'8\( cis8\) dis4. eis8 |             % 30
  % mf on the entry "En" from the Paris print; the New York print has
  % none here
  a2 ~ a8 fis8\mf |                       % 31
  % Page 6, system 1: bars 32-34
  g2. |                                   % 32
  c4 c8 bes,8 c4 |                        % 33
  r8 a8\< a,8 a,8 b,8 \after 8 \! c8 |    % 34
  % Page 6, system 2: bars 35-37
  d2.\( |                                 % 35
  d4\) r4 r4 |                            % 36
  r4 d'8.\ff d'16 d'8 d'8 d'4 |           % 37
  % Page 7, system 1: bars 38-40
  b4.\< b8 gis2\!~ |                      % 38
  gis4 r4 |                               % 39
  R1 |                                    % 40
  % Page 7, system 2: bars 41-43
  R1.*3 | % 41-43
  % Page 7, system 3: bars 44-46
  R1.*3 | % 44-46
  % Page 8, system 1: bars 47-48
  R1.*2 | % 47-48
  % Page 8, system 2: bars 49-50
  R1.*2 | % 49-50
  % Page 8, system 3: bars 51-52
  R1.*2 | % 51-52
  % Page 9, system 1: bars 53-54
  R1.*2 | % 53-54
  % Page 9, system 2: bars 55-56
  R1.*2 | % 55-56
  % Page 10, system 1: bars 57-58
  R1.*2 | % 57-58
  % Page 10, system 2: bars 59-62
  R1.*4 | % 59-62
  % Page 10, system 3: bars 63-66
  r4 e4\mf e e d fis |                    % 63
  e4\< g g a a b\! |                      % 64
  e1.\f\( |                               % 65
  e8\) r8 g4\mf e a a cis' |              % 66
  % Page 11, system 1: bars 67-69
  b4\< d fis e e gis\! |                  % 67
  fis1.\f~ |                              % 68
  fis4 r4 r4 r2. |                        % 69
  % Page 11, system 2: bars 70-72
  % p on the entry "Cou" from the Paris print; the New York print has
  % none here
  r4 <c e>4\p <c e> <c e> <bes, d> <d f> |  % 70
  <c e>4 e\< g d f aes |                  % 71
  ees4 fis a e g ais\! |                  % 72
  % Page 12, system 1: bars 73-76
  b2.\f\( b4\) r4 r4 |                    % 73
  r4 gis4\ff gis fis fis a |              % 74
  e2.\( e4\) r4 r4 |                      % 75
  r4 cis'4 cis' b b e' |                  % 76
  % Page 12, system 2: bars 77-80
  e'1.~ |                                 % 77
  e'1.~\< |                               % 78
  e'4\! r4 r4 r2. |                       % 79
  R1. |                                   % 80
}

bassWords = \lyricmode {
  % Page 1, system 2
  Du so -- leil qui re --
  naît bé -- nis -- sons la puis --
  % Page 2, system 1
  san -- ce;
  A -- vec tout l'u -- ni --
  % Page 2, system 2
  vers cé -- lé -- brons son re --
  tour. __
  % Page 3, system 1
  Cou -- ron -- né de splen --
  deur, il se lève il s'é --
  lan --
  % Page 3, system 2
  ce.
  Le ré -- veil de la
  ter --
  % Page 4, system 1
  re,
  est un hym -- ne d'a --
  mour. __
  % Page 5, system 1
  Sept cour -- siers, Sept cour --
  % Page 5, system 2
  siers __ En --
  flam -- ment l'ho -- ri --
  zon __ En --
  % Page 6, system 1
  flam --
  ment l'ho -- ri -- zon
  de leur brû -- lante ha --
  % Page 6, system 2
  lei --
  ne.
  O So -- leil fé -- cond,
  % Page 7, system 1
  tu pa -- rais! __
  % Page 10, system 3
  Du so -- leil qui re --
  naît bé -- nis -- sons la puis --
  san --
  ce, A -- vec tout l'u -- ni --
  % Page 11, system 1
  vers cé -- lé -- brons son re --
  tour. __
  % Page 11, system 2
  Cou -- ron -- né de splen --
  deur, il se lève il s'é -- lance,
  il se lève il s'é --
  % Page 12, system 1
  lan -- ce!
  Le ré -- veil de la
  ter -- re,
  est un hym -- ne d'a --
  % Page 12, system 2
  mour. __
}

% soloA: from bar 41
soloA = {
  % Page 7, system 2: bars 41-43
  r2. r4 r4 cis''4\mf-"grave et doux"\>\( |  % 41
  b'2 gis'4\! fis'2 ais'4 |               % 42
  % Phrasing slur continues into the next system
  gis'2.\)~ gis'4 r4 b'4\( |              % 43
  % Page 7, system 3: bars 44-46
  % Phrasing slur continues from the previous system
  cis''2. cis''4 b'4 dis''4 |             % 44
  cis''2.~ cis''4\) r4 r4 |               % 45
  % Phrasing slur continues into the next system
  r2. fis'4\( dis'4 gis'4 |               % 46
  % Page 8, system 1: bars 47-48
  % Phrasing slur continues from the previous system
  fis'4\< dis'4 fis'4 gis'4 fis'4 gis'4\! |  % 47
  b'2.~ b'2 b'4\) |                       % 48
  % Page 8, system 2: bars 49-50
  R1. |                                   % 49
  % Tied on into the next system
  r4 r4 ees'8\f ees'8 bes'2.~ |           % 50
  % Page 8, system 3: bars 51-52
  bes'2 aes'4\( f'4-"adouci" ees'4 c'4 |  % 51
  ees'1.\)\>~ |                           % 52
  % Page 9, system 1: bars 53-54
  ees'4\! f'4\mf\>\( aes' bes' aes' bes' |  % 53
  des''2.\!\)~ des''4 des'4\p\( ees' |    % 54
  % Page 9, system 2: bars 55-56
  e'4 d' fis' e'2.\)~ |                   % 55
  e'1.~\> |                               % 56
  % Page 10, system 1: bars 57-58
  e'1.~ |                                 % 57
  e'4\! r4 r4 r2. |                       % 58
}

soloWords = \lyricmode {
  % Page 7, system 2
  % The New York print has a hyphen between "vec" and "ses"; the
  % Paris print has none
  A -- vec ses champs en fleurs, __
  ses
  % Page 7, system 3
  monts, ses bois é -- pais __
  La vas -- te
  % Page 8, system 1
  mer de tes feux em -- bra -- sé -- e,
  % Page 8, system 2
  L'u -- ni -- vers, __
  % Page 8, system 3
  plus jeune et plus frais, __
  % Page 9, system 1
  Des va -- peurs du ma --
  tin __ sont bril --
  % Page 9, system 2
  lants de ro -- sée. __
}

% thirdA: from bar 1
thirdA = {
  % Page 1, system 1: bars 1-3
  \clef treble
  r2. \grace fis''16( e''2.)\f ~ |        % 1
  e''4 r4 r4 \grace fis''16( e''2--)\f ~ e''8 r8 |  % 2
  % One crescendo from the first main chord to the second eighth chord of
  % bar 4, carried over the system break (it starts open in bar 4), as in
  % bars 61-62
  \grace <fis'' fis'''>16( <e'' e'''>2--)\< ~ <e'' e'''>8 r8
  \grace <fis'' fis'''>16( <e'' e'''>2) ~ <e'' e'''>8 r8 |  % 3
  % Page 1, system 2: bars 4-6
  \clef treble
  \grace <fis'' fis'''>16( <e'' e'''>2--) ~ <e'' e'''>8 r8
  \grace <fis'' fis'''>16( <e'' e'''>2--) ~ <e'' e'''>8\! r8 |  % 4
  \grace <fis'' fis'''>16( <e'' e'''>4->)\fff r4 r4 r2. |  % 5
  R1. |                                   % 6
}

% thirdB: from bar 59
thirdB = {
  % Page 10, system 2: bars 59-62
  \clef treble
  r2. \grace fis''16( e''2.)--\f~ |       % 59
  e''4 r4 r4 \grace fis''16( e''2)--~ e''8 r8 |  % 60
  \grace <fis'' fis'''>16( <e'' e'''>2)--\<~ <e'' e'''>8 r8
  \grace <fis'' fis'''>16( <e'' e'''>2)--~ <e'' e'''>8 r8 |  % 61
  \grace <fis'' fis'''>16( <e'' e'''>2)--~ <e'' e'''>8 r8
  \grace <fis'' fis'''>16( <e'' e'''>2)--~ <e'' e'''>8 r8\! |  % 62
}

upper = {
  % Page 1, system 1: bars 1-3
  \clef bass
  R1.*2 |                                 % 1-2
  fis4\f-- fis fis <fis b>-- <fis b> <fis b> |  % 3
  % Page 1, system 2: bars 4-6
  \clef bass
  <b e'>4\ff-- <b e'> <b e'>
  \clef treble
  <b e' a'>4-- <b e' a'> <b e' a'> |      % 4
  <e' g' b' e''>4\fff <e' g' b' e''>\mf <e' g' b' e''> <e' g' b' e''>
  <d' fis' a' d''> <fis' a' cis'' fis''> |  % 5
  <e' g' b' e''>4\< <g' b' d'' g''> <g' b' d'' g''> <a' cis'' e'' a''>
  <a' cis'' e'' a''> <b' d'' fis'' b''>\! |  % 6
  % Page 2, system 1: bars 7-9
  \clef treble
  % Third chord: ink defect around its middle heads (same in the user's
  % copy); read as D major, as in bar 8 and in the lower staff
  <e' g' b' e''>4\f <e' g' b' e''> <d' fis' a' d''> <e' g' b' e''>
  <g' b' d'' g''> <a' cis'' e'' a''> |    % 7
  <e' g' b' e''>4\< <e' g' b' e''> <d' fis' a' d''> <e' g' b' e''>
  <g' b' d'' g''> <a' cis'' e'' a''>\! |  % 8
  <e' g' b' e''>4\ff <g' b' d'' g''>\mf <e' g' b' e''> <a' cis'' e'' a''>
  <a' cis'' e'' a''> <cis'' e'' gis'' cis'''> |  % 9
  % Page 2, system 2: bars 10-12
  \clef treble
  % Sixth chord: the source prints no sharp on the top G6, only on D6;
  % G sharp from the G-sharp minor harmony (gis'' in the same chord and
  % in the soprano)
  <b' d'' fis'' b''>4\< <d'' fis'' a'' d'''> <fis'' a'' cis''' fis'''>
  <e'' gis'' b'' e'''> <e'' gis'' b'' e'''> <gis'' b'' dis''' gis'''>\! |  % 10
  <fis'' a'' cis''' fis'''>4\f <fis'' a'' cis''' fis'''> <fis'' a'' cis''' fis'''>
  <cis'' e'' gis'' cis'''> <cis'' e'' gis'' cis'''> <e'' gis'' b'' e'''> |  % 11
  % Hairpin runs past the last chord to the bar line: it continues to the
  % ff at bar 13, in the next system
  <fis'' a'' cis''' fis'''>4 <fis'' a'' cis''' fis'''>\< <fis'' a'' cis''' fis'''>
  <cis'' e'' gis'' cis'''> <cis'' e'' gis'' cis'''> <e'' gis'' b'' e'''> |  % 12
  % Page 3, system 1: bars 13-15
  \clef treble
  <aes'' ces''' ees''' aes'''>4\ff <aes' ces'' ees'' aes''>\p q q
  <ges' bes' des'' ges''> <bes' des'' f'' bes''> |  % 13
  % Hairpin runs to the bar line and ends at the ff of bar 15
  <aes' ces'' ees'' aes''>4 <c'' ees'' g'' c'''>\< <ees'' ges'' bes'' ees'''>
  <bes' des'' f'' bes''> <des'' fes'' aes'' des'''> <f'' aes'' c''' f'''> |  % 14
  % Ottava over the first chord only
  \ottava #1 <b'' d''' fis''' b'''>4\ff \ottava #0 <b' d'' fis'' b''> q q
  <a' cis'' e'' a''> <cis'' e'' gis'' cis'''> |  % 15
  % Page 3, system 2: bars 16-18
  \clef treble
  <b' d'' fis'' b''>4\< <d'' fis'' a'' d'''> <e'' gis'' b'' e'''>
  <b' d'' fis'' b''> <d'' fis'' a'' d'''> <fis'' a'' cis''' fis'''>\! |  % 16
  % Ottava over the first chord only
  \ottava #1 <b'' d''' g''' b'''>4\fff \ottava #0 <g' b' d'' g''>\mf q q
  <f' aes' c'' f''> <a' c'' e'' a''> |  % 17
  <g' b' d'' g''>4 q q q <f' aes' c'' f''> <a' c'' e'' a''> |  % 18
  % Page 4, system 1: bars 19-21
  \clef treble
  % Ottava from the fourth chord of bar 19 to the first chord of bar 20
  % Fourth chord: the natural on its lower F is forced.  LilyPond tracks
  % accidentals by sounding pitch, so the F natural of the third chord,
  % outside the ottava, would leave the written F4 without the natural
  % that the source prints, and it would read as F sharp.
  <g' b' d'' g''>4\< <b' d'' fis'' b''> <d'' f'' a'' d'''>
  \ottava #1
  <f''! aes'' c''' f'''> <aes'' ces''' ees''' aes'''> <c''' ees''' g''' c''''> |  % 19
  % Hairpin from the fifth chord runs to the ff of bar 22 (next system)
  <e''' g''' b''' e''''>4\f
  \ottava #0
  <e' g' b' e''> q q <d' fis' a' d''>\< <fis' a' cis'' fis''> |  % 20
  <e' g' b' e''>4 <g' b' d'' g''> <a' cis'' e'' a''>
  <e' g' b' e''> <g' b' d'' g''> <a' cis'' e'' a''> |  % 21
  % Page 4, system 2: bars 22-25
  \clef treble
  <e' b' e''>2\ff ~ |                     % 22
  <e' b' e''>4 r4 r4 |                    % 23
  <gis cis' fis'>8.-> <b e' gis'>16 <b e' gis'>4-> |  % 24
  r8. <a cis' e'>16 <a cis' e'>4-> ~ <a cis' e'>8. <cis' fis' b'>16 |  % 25
  % Page 5, system 1: bars 26-28
  \clef treble
  <cis' fis' b'>8.-> <e' fis' a' cis''>16 <e' fis' a' cis''>8.->
  <fis' a' cis'' e''>16 <fis' a' cis'' e''>8.-> <a' cis'' e'' fis''>16
  \clef bass |                            % 26
  % Forte printed between the staves at the first beat, over the rest
  << r8. s8.\f >> e16-"marqué" e8. b16 b8. cis'16
  \clef treble |                          % 27
  % Lower line printed with downward stems and "m.g." (left hand)
  <<
    { \voiceOne cis'8. fis'16 fis'8. gis'16 gis'8. b'16 b'8. cis''16 }
    \new Voice { \voiceTwo b2->-"m.g." e'2->-"m.g." }
  >> \oneVoice |  % 28
  % Page 5, system 2: bars 29-31
  \clef treble
  % Lower line printed with downward stems and "m.g." (left hand)
  <<
    { \voiceOne cis''8. fis''16 fis''8. gis''16 gis''4 ~ }
    \new Voice { \voiceTwo b'2.->-"m.g." }
  >> \oneVoice |  % 29
  << { \voiceOne gis''4 } \new Voice { \voiceTwo <gis cis' eis' gis'>4 } >>
  \oneVoice <eis' gis' cis'' eis''>4 <gis' cis'' eis'' gis''>4 |  % 30
  <cis' e' gis' cis''>4 <e' gis' cis'' e''>4 <gis' cis'' e'' gis''>4 |  % 31
  % Page 6, system 1: bars 32-34
  \clef treble
  % Crescendo printed between the staves from the second chord to the
  % end of bar 33
  <d' g' b' d''>4 <g' b' d'' g''>4\< <b' d'' g'' b''>4 |  % 32
  <dis' gis' bis' dis''>4 <gis' bis' dis'' gis''>4 <bis' dis'' gis'' bis''>4 |  % 33
  <a' c'' f'' a''>4\! <c'' f'' a'' c'''>4 <f'' a'' c''' f'''>4 |  % 34
  % Page 6, system 2: bars 35-37
  \clef treble
  % Crescendo printed between the staves from the first chord to the end
  % of bar 36, ended by the ff of bar 37
  <a' d'' fis'' a''>4\< <d'' fis'' a'' d'''>4 <fis'' a'' d''' fis'''>4 |  % 35
  % Printed as the chords of bar 35 under "8- - -", which ends after the
  % first chord of bar 37
  \ottava #1
  <a'' d''' fis''' a'''>4 <d''' fis''' a''' d''''>4 <fis''' a''' d'''' fis''''>4 |  % 36
  % First chord printed A5 D6 F6 A6
  <a''' d'''' fis'''' a''''>8\ff \ottava #0 r8
  <d' fis' a'>8.\ff-"éclatant" <d' fis' a'>16 <d' fis' a'>8 <d' fis' a'>8
  <d' fis' a'>4 |                         % 37
  % Page 7, system 1: bars 38-40
  \clef treble
  <gis' b'>4.\< q8 <eis' cis''>2->~ |     % 38
  <eis' cis''>4\! r4 |                    % 39
  \tuplet 3/2 { cis'''8\mf-"souple"( gis'' cis'' } \tuplet 3/2 { cis'' gis' cis') }
  \tuplet 3/2 { cis'( gis' cis'' } \tuplet 3/2 { cis'' gis'' cis''') } |  % 40
  % Page 7, system 2: bars 41-43
  \clef treble
  cis'''8\>( gis'' cis'' cis'' gis' cis') cis'( gis' cis'' cis''\! gis'' cis''') |  % 41
  cis'''8( gis'' cis'' cis'' gis' cis') cis'( gis' cis'' cis'' gis'' cis''') |  % 42
  cis'''8( gis'' cis'' cis'' gis' cis') cis'( gis' cis'' cis'' gis'' cis''') |  % 43
  % Page 7, system 3: bars 44-46
  \clef treble
  cis'''8( gis'' cis'' cis'' gis' cis') cis'( gis' cis'' cis'' gis'' cis''') |  % 44
  cis'''8( gis'' cis'' cis'' gis' cis') cis'( gis' cis'' cis'' gis'' cis''') |  % 45
  cis'''8( fis'' cis'' cis'' fis' cis') cis'( fis' cis'' cis'' fis'' cis''') |  % 46
  % Page 8, system 1: bars 47-48
  \clef treble
  cis'''8( fis'' cis'' cis'' fis' cis') cis'( fis' cis'' cis'' fis'' cis''') |  % 47
  % Chord tied on into the next system
  <<
    { \voiceTwo <dis' fis' gis'>1.~ }
    \new Voice { \voiceOne cis'''8( fis'' cis'' cis'' fis' cis') cis'( fis' cis'' cis'' fis'' cis''') }
  >> \oneVoice |  % 48
  % Page 8, system 2: bars 49-50
  \clef treble
  % Three layers: held chord tied in from the previous system, figure,
  % and a left-hand line marked "m.g." with stems down.  Two figures "3"
  % printed near the left-hand line (under "marque" and under the tenuto
  % of beat 5) are not encoded.  Source prints "marque" without an accent.
  <<
    { \voiceTwo <dis' fis' gis'>1. }
    \new Voice { \voiceOne cis'''8\f\<( fis'' cis'' cis'' fis' cis') cis'( fis' cis'' cis'' fis'' cis'''\!) }
    \new Voice { \voiceFour fis'2---"m.g."-"marqué"( dis'4--) gis'4-- fis'4-- gis'4-- }
  >> \oneVoice |  % 49
  % Chord tied on into the next system
  <<
    { \voiceTwo <ees' f' bes'>1.~ }
    \new Voice { \voiceOne ees'''8( bes'' ees'' ees'' bes' ees') ees'( bes' ees'' ees'' bes'' ees''') }
  >> \oneVoice |  % 50
  % Page 8, system 3: bars 51-52
  \clef treble
  % Chord tied in from the previous system
  <<
    { \voiceTwo <ees' f' bes'>1.~ }
    \new Voice { \voiceOne ees'''8( bes'' ees'' ees'' bes' ees') ees'( bes' ees'' ees'' bes'' ees''') }
  >> \oneVoice |  % 51
  % Decrescendo to the end of the bar, continuing into bar 53
  <<
    { \voiceTwo <ees' f' bes'>1.\> }
    \new Voice { \voiceOne ees'''8( bes'' ees'' ees'' bes' ees') ees'( bes' ees'' ees'' bes'' ees''') }
  >> \oneVoice |  % 52
  % Page 9, system 1: bars 53-54
  \clef treble
  <<
    {
      \voiceOne
      ees'''8\mf( bes'' ees'' ees'' bes' ees') ees'( bes' ees'' ees'' bes'' ees''') |  % 53
      ees'''8( bes'' ees''\> ees'' bes' ees') ees'( bes' ees'' ees'' bes'' ees''') |  % 54
    }
    \new Voice {
      \voiceTwo
      <f' aes' bes'>1.~ |                 % 53
      <f' aes' bes'>1. |                  % 54
    }
  >> \oneVoice
  % Page 9, system 2: bars 55-56
  \clef treble
  <<
    {
      \voiceOne
      g'''8\p( c''' g'' g'' c'' g') g'( c'' g'' g'' c''' g''') |  % 55
      g'''8( c''' g'' g'' c'' g') g'( c'' g'' g'' c''' g''') |    % 56
    }
    \new Voice {
      \voiceTwo
      <e' g' a'>1.~ |                     % 55
      <e' g' a'>1. |                      % 56
    }
  >> \oneVoice
  % Page 10, system 1: bars 57-58
  \clef treble
  <<
    {
      \voiceOne
      a'''8\pp( e''' a'' a'' e'' a') a'( e'' a'' a'' e''' a''') |  % 57
      a'''8( e''' a'' a'' e'' a') a'( e'' a'' \ottava #1 e''' a''' e''''\fermata) \ottava #0 |  % 58
    }
    \new Voice {
      \voiceTwo
      <e' a'>1.~ |                        % 57
      <e' a'>1. |                         % 58
    }
  >> \oneVoice
  % Page 10, system 2: bars 59-62
  \clef bass
  R1.*2 |                                 % 59-60
  fis4--\f fis fis <fis b>-- <fis b> <fis b> |  % 61
  <b e'>4--\< <b e'> <b e'> \clef treble <b e' a'>-- <b e' a'> <b e' a'> |  % 62
  % Page 10, system 3: bars 63-66
  \clef treble
  \grace <fis'' fis'''>16( <e'' g'' b'' e'''>4)\fff <e' g' b' e''>4\mf <e' g' b' e''> <e' g' b' e''> <d' fis' a' d''> <fis' a' cis'' fis''> |  % 63
  <e' g' b' e''>4\< <g' b' d'' g''> <g' b' d'' g''> <a' cis'' e'' a''> <a' cis'' e'' a''> <b' d'' fis'' b''>\! |  % 64
  <e' g' b' e''>4\f <e' g' b' e''> <d' fis' a' d''> <e' g' b' e''> <g' b' d'' g''> <a' cis'' e'' a''> |  % 65
  <e' g' b' e''>4 <g' b' d'' g''>\mf <e' g' b' e''> <a' cis'' e'' a''> <a' cis'' e'' a''> <cis'' e'' gis'' cis'''> |  % 66
  % Page 11, system 1: bars 67-69
  \clef treble
  <b' d'' fis'' b''>4\< <d'' fis'' a'' d'''> <fis'' a'' cis''' fis'''> <e'' gis'' b'' e'''> <e'' gis'' b'' e'''> <gis'' b'' dis''' gis'''>\! |  % 67
  <fis'' a'' cis''' fis'''>4\f <fis'' a'' cis''' fis'''> <e'' gis'' b'' e'''> <cis'' e'' gis'' cis'''> <e'' gis'' b'' e'''> <gis'' b'' dis''' gis'''> |  % 68
  % Chords 1 and 2: the New York and Paris prints have no sharp on the
  % top C6; C sharp as in bar 68, the lower staff, the tenor and the
  % F-sharp minor harmony
  <fis'' a'' cis''' fis'''>4 <fis'' a'' cis''' fis'''> <e'' gis'' b'' e'''> <cis'' e'' gis'' cis'''> <e'' gis'' b'' e'''> <cis'' e'' gis'' cis'''> |  % 69
  % Page 11, system 2: bars 70-72
  \clef treble
  <g'' c''' e''' g'''>4\f <c' e' g' c''>\mf <c' e' g' c''> <c' e' g' c''> <bes d' f' bes'> <d' f' a' d''> |  % 70
  <c' e' g' c''>4\< <e' g' b' e''> <g' bes' d'' g''> <d' f' a' d''> <f' aes' c'' f''> <aes' ces'' ees'' aes''> |  % 71
  <ees' ges' bes' ees''>4 <fis' a' cis'' fis''> <a' c'' e'' a''> <e' g' b' e''> <g' bes' d'' g''> <bes' des'' f'' bes''>\! |  % 72
  % Page 12, system 1: bars 73-76
  \clef treble
  <b' dis'' fis'' b''>4\f <b dis' fis' b'>\f <b dis' fis' b'> <b dis' fis' b'> <a cis' e' a'> <b dis' fis' b'> |  % 73
  <c' ees' aes' c''>2.--\ff <cis' e' a' cis''>2.--\ff |  % 74
  <e' g' b' e''>4-"de plus en plus" <e' g' b' e''>\ff <e' g' b' e''> <e' g' b' e''> <d' fis' a' d''> <fis' a' cis'' fis''> |  % 75
  <aes' des'' f'' aes''>2.--\ff <a' b' e'' fis'' b''>2.--\ff |  % 76
  % Page 12, system 2: bars 77-80
  \clef treble
  <e' gis' b' e''>4\ff \clef bass <e gis b e'>\ff <d fis a d'> <e gis b e'> <gis b dis' gis'> <a cis' e' a'> \clef treble |  % 77
  <e' gis' b' e''>4\< <gis' b' dis'' gis''> <a' cis'' e'' a''> \ottava #1 <e'' gis'' b'' e'''> <gis'' b'' dis''' gis'''> <a'' cis''' e''' a'''> |  % 78
  <e''' gis''' b''' e''''>4\! \ottava #0 r4 r4 \clef bass <e b e'>2.\ff |  % 79
  <e b e'>4 r4 r4 r2. |                   % 80
}

lower = {
  % Page 1, system 1: bars 1-3
  \clef bass
  % First chord: E2 on the first ledger line and E1 below the fourth
  <e,, e,>4\p-"lourdement" e, e, e, e, e, |  % 1
  <e, c>4\mf-- <e, c> <e, c> <e, c> <e, c> <e, c> |  % 2
  <e, c>4 <e, c> <e, c> <e, c> <e, c> <e, c> |  % 3
  % Page 1, system 2: bars 4-6
  \clef bass
  <e, c fis>4 <e, c fis> <e, c fis> <e, c fis> <e, c fis> <e, c fis> |  % 4
  <e, b, g>4 <e g b> <e g b> <e g b> <d fis a> <fis a cis'> |  % 5
  <e g b>4 <g b d'> <g b d'> <a cis' e'> <a cis' e'> <b d' fis'> |  % 6
  % Page 2, system 1: bars 7-9
  \clef bass
  <e g b>4 <e g b> <d fis a> <e g b> <g b d'> <a cis' e'> |  % 7
  <e g b>4 <e g b> <d fis a> <e g b> <g b d'> <a cis' e'> |  % 8
  <e g b>4 <g b d'> <e g b> <a cis' e'> <a cis' e'> <cis' e' gis'> |  % 9
  % Page 2, system 2: bars 10-12
  \clef bass
  <b d' fis'>4
  \clef treble
  <d' fis' a'> <fis' a' cis''> <e' gis' b'> <e' gis' b'> <gis' b' dis''> |  % 10
  <fis' a' cis''>4 <fis' a' cis''> <fis' a' cis''>
  <cis' e' gis'> <cis' e' gis'> <e' gis' b'> |  % 11
  % Bass clef printed at the end of the system
  <fis' a' cis''>4 <fis' a' cis''> <fis' a' cis''>
  <cis' e' gis'> <cis' e' gis'> <e' gis' b'>
  \clef bass |                            % 12
  % Page 3, system 1: bars 13-15
  \clef bass
  <aes, ces ees aes>4 <aes ces' ees'> q q <ges bes des'> <bes des' f'> |  % 13
  <aes ces' ees'>4
  \clef treble
  <c' ees' g'> <ees' ges' bes'> <bes des' f'> <des' fes' aes'> <f' aes' c''>
  \clef bass |                            % 14
  <b, d fis b>4
  \clef treble
  <b d' fis'> q q <a cis' e'> <cis' e' gis'> |  % 15
  % Page 3, system 2: bars 16-18
  \clef treble
  <b d' fis'>4 <d' fis' a'> <e' gis' b'> <b d' fis'> <d' fis' a'> <fis' a' cis''>
  \clef bass |                            % 16
  <g, b, d g>4 <g b d'> q q <f aes c'> <a c' e'> |  % 17
  <g b d'>4 q q q <f aes c'> <a c' e'> |  % 18
  % Page 4, system 1: bars 19-21
  \clef bass
  <g b d'>4
  \clef treble
  <b d' fis'> <d' f' a'> <f' aes' c''> <aes' ces'' ees''> <c'' ees'' g''>
  \clef bass |                            % 19
  <e, g, b, e>4 <e g b> q q <d fis a> <fis a cis'> |  % 20
  <e g b>4 <g b d'> <a cis' e'> <e g b> <g b d'> <a cis' e'> |  % 21
  % Page 4, system 2: bars 22-25
  \clef bass
  <e, b, e>2 ~ |                          % 22
  <<
    { \voiceTwo <e, b, e>2. ~ }
    \new Voice {
      \voiceOne
      r8. <e gis b>16\f-"sonore" <e gis b>4-> ~ <e gis b>8. <gis cis' fis'>16
    }
  >>
  \oneVoice |                             % 23
  <e, b, e>2 |                            % 24
  % Tied into bar 26 (next page)
  <a,, e, a,>2. ~ |                       % 25
  % Page 5, system 1: bars 26-28
  \clef bass
  % Chord tied in from bar 25 (previous system)
  <a,, e, a,>2. |                         % 26
  % Printed E3 B2 E2 under "8" with a dashed line: sounds an octave
  % lower; tied on into bar 29 (next system), where the ottava ends
  \ottava #-1 <e,, b,, e,>2. ~ |          % 27
  <e,, b,, e,>1 ~ |                       % 28
  % Page 5, system 2: bars 29-31
  \clef bass
  % Tied in from bar 28 (previous system) under the ottava begun there;
  % printed E3 B2 E2.  The New York print has no dots on this chord; the
  % Paris print has them.
  \ottava #-1 <e,, b,, e,>2. \ottava #0 |  % 29
  <<
    { \voiceOne <gis, cis eis>4 <cis eis gis cis'>4 <eis gis cis' eis'>4 }
    \new Voice { \voiceTwo cis,2. }
  >> \oneVoice |  % 30
  <<
    { \voiceOne <cis e a>4 <cis e a cis'>4 <e a cis' e'>4 }
    \new Voice { \voiceTwo fis,2. }
  >> \oneVoice |  % 31
  % Page 6, system 1: bars 32-34
  \clef bass
  <<
    { \voiceOne <d g b>4 <d g b d'>4 <g b d' g'>4 }
    \new Voice { \voiceTwo b,2. }
  >> \oneVoice |  % 32
  <<
    { \voiceOne <dis bis>4 <gis bis dis'>4 <bis dis' gis'>4 }
    \new Voice { \voiceTwo gis,2. }
  >> \oneVoice |  % 33
  <<
    { \voiceOne <c a>4 <a c' f'>4 <c' f' a'>4 }
    \new Voice { \voiceTwo f,2. }
  >> \oneVoice |  % 34
  % Page 6, system 2: bars 35-37
  \clef bass
  <<
    { \voiceOne <a, fis>4 <a d' fis'>4 <d' fis' a'>4 }
    \new Voice { \voiceTwo d,2. }
  >> \oneVoice |  % 35
  % Two dotted halves (D1, D2) joined by three beams
  \repeat tremolo 12 { d,,32 d,32 } |     % 36
  d,,2. ~ d,,8 r8 |                       % 37
  % Page 7, system 1: bars 38-40
  \clef bass
  <<
    { \voiceOne <b e'>4. q8 <gis cis'>2->~ }
    \new Voice { \voiceTwo s2 r4 \repeat tremolo 4 { cis,,32\ff cis,32 } }
  >> \oneVoice |  % 38
  <<
    { \voiceOne <gis cis'>4 r4 }
    \new Voice { \voiceTwo \repeat tremolo 8 { cis,,32 cis,32 } }
  >> \oneVoice |  % 39
  \repeat tremolo 16 { cis,,32 cis,32 } |  % 40
  % Page 7, system 2: bars 41-43
  \clef bass
  \repeat tremolo 24 { cis,,32 cis,32 } |  % 41
  % Bars 42-47 and 50-52: the source prints the tremolo an octave higher,
  % under "le tremolo 8va" and its line (bars 42-47) and under "8" (bars
  % 50-52), for the tremolo and not the held chords; written at sounding
  % pitch, as printed in bars 38-41.  Bars 48-49 are printed without the
  % line and sound as printed.
  <<
    { \voiceOne <fis gis b dis'>1.-"doux"~ }
    \new Voice { \voiceTwo \repeat tremolo 24 { cis,,32 cis,32 } }
  >> \oneVoice |  % 42
  % Chord tied on into the next system
  <<
    { \voiceOne <fis gis b dis'>1.~ }
    \new Voice { \voiceTwo \repeat tremolo 24 { cis,,32 cis,32 } }
  >> \oneVoice |  % 43
  % Page 7, system 3: bars 44-46
  \clef bass
  % Chord tied in from the previous system
  <<
    { \voiceOne <fis gis b dis'>1.~ }
    \new Voice { \voiceTwo \repeat tremolo 24 { cis,,32 cis,32 } }
  >> \oneVoice |  % 44
  <<
    { \voiceOne <fis gis b dis'>1. }
    \new Voice { \voiceTwo \repeat tremolo 24 { cis,,32 cis,32 } }
  >> \oneVoice |  % 45
  % Chord tied on into the next system
  <<
    { \voiceOne <fis gis b dis' fis'>1.~ }
    \new Voice { \voiceTwo \repeat tremolo 24 { b,,,32 b,,32 } }
  >> \oneVoice |  % 46
  % Page 8, system 1: bars 47-48
  \clef bass
  % Chord tied in from the previous system
  <<
    { \voiceOne <fis gis b dis' fis'>1. }
    \new Voice { \voiceTwo \repeat tremolo 24 { b,,,32 b,,32 } }
  >> \oneVoice |  % 47
  % Chord tied on into the next system
  <<
    { \voiceOne <fis gis b>1.~ }
    \new Voice { \voiceTwo \repeat tremolo 24 { gis,,32 gis,32 } }
  >> \oneVoice |  % 48
  % Page 8, system 2: bars 49-50
  \clef bass
  % Chord tied in from the previous system
  <<
    { \voiceOne <fis gis b>1. }
    \new Voice { \voiceTwo \repeat tremolo 24 { gis,,32 gis,32 } }
  >> \oneVoice |  % 49
  % Chord tied on into the next system
  <<
    { \voiceOne <aes bes c'>1.~ }
    \new Voice { \voiceTwo \repeat tremolo 24 { ees,,32 ees,32 } }
  >> \oneVoice |  % 50
  % Page 8, system 3: bars 51-52
  \clef bass
  % Chord tied in from the previous system
  <<
    { \voiceOne <aes bes c'>1. }
    \new Voice { \voiceTwo \repeat tremolo 24 { ees,,32 ees,32 } }
  >> \oneVoice |  % 51
  <<
    { \voiceOne <aes bes c'>1. }
    \new Voice { \voiceTwo \repeat tremolo 24 { ees,,32 ees,32 } }
  >> \oneVoice |  % 52
  % Page 9, system 1: bars 53-54
  \clef bass
  <des,, des, des aes bes des'>1.~ |      % 53
  <des,, des, des aes bes des'>1. |       % 54
  % Page 9, system 2: bars 55-56
  \clef bass
  <c, g, e g c'>1.~ |                     % 55
  <c, g, e g c'>1. |                      % 56
  % Page 10, system 1: bars 57-58
  \clef bass
  <a,, a, a cis'>1.~ |                    % 57
  <a,, a, a cis'>1. |                     % 58
  % Page 10, system 2: bars 59-62
  \clef bass
  r4 e,4\p e, e,-- e, e, |                % 59
  <e, c>4->\mf <e, c> <e, c> <e, c> <e, c> <e, c> |  % 60
  <e, c>4 <e, c> <e, c> <e, c> <e, c> <e, c> |  % 61
  <e, c fis>4 <e, c fis> <e, c fis> <e, c fis> <e, c fis> <e, c fis> |  % 62
  % Page 10, system 3: bars 63-66
  \clef bass
  <e, b, g>4 <e g b> <e g b> <e g b> <d fis a> <fis a cis'> |  % 63
  <e g b>4 <g b d'> <g b d'> <a cis' e'> <a cis' e'> <b d' fis'> |  % 64
  <e g b>4 <e g b> <d fis a> <e g b> <g b d'> <a cis' e'> |  % 65
  <e g b>4 <g b d'> <e g b> <a cis' e'> <a cis' e'> <cis' e' gis'> |  % 66
  % Page 11, system 1: bars 67-69
  \clef bass
  <b d' fis'>4 \clef treble <d' fis' a'> <fis' a' cis''> <e' gis' b'> <e' gis' b'> <gis' b' dis''> |  % 67
  <fis' a' cis''>4 <fis' a' cis''> <e' gis' b'> <cis' e' gis'> <e' gis' b'> <gis' b' dis''> |  % 68
  <fis' a' cis''>4 <fis' a' cis''> <e' gis' b'> <cis' e' gis'> <e' gis' b'> <cis' e' gis'> \clef bass |  % 69
  % Page 11, system 2: bars 70-72
  \clef bass
  <c, e, g, c>4 <c e g> <c e g> <c e g> <bes, d f> <d f a> |  % 70
  <c e g>4 <e g b> <g bes d'> <d f a> <f aes c'> <aes ces' ees'> |  % 71
  <ees ges bes>4 <fis a cis'> <a c' e'> <e g b> <g bes d'> <bes des' f'> |  % 72
  % Page 12, system 1: bars 73-76
  \clef bass
  <b,, dis, fis, b,>4 <b, dis fis> <b, dis fis> <b, dis fis> <a, cis e> <b, dis fis> |  % 73
  \acciaccatura aes,,8 <aes, ees aes>2. \acciaccatura fis,,8 <fis, cis e a>2. |  % 74
  <e, b, g>4 <e g b> <e g b> <e g b> <d fis a> <fis a cis'> |  % 75
  \acciaccatura des,,8 <des, aes, f>2.-- \acciaccatura b,,,8 <b,, e, fis, b,>2.-- |  % 76
  % Page 12, system 2: bars 77-80
  \clef bass
  <e, b, gis>4 <e, gis, b,> <d, fis, a,> <e, gis, b,> <gis, b, dis> <a, cis e> |  % 77
  % Chords 4 and 5 (treble clef): the source prints no sharp on G4 and
  % D5; the sharps of chords 1 and 2 stand an octave lower in the bass
  % clef.  G sharp and D sharp as in the upper staff and the tenor's held
  % G sharp
  <e gis b>4 <gis b dis'> <a cis' e'> \clef treble <e' gis' b'> <gis' b' dis''> <a' cis'' e''> |  % 78
  <e'' gis'' b''>4 r4 r4 \clef bass \ottava #-1 \repeat tremolo 12 { <e,, b,,>32 e,32 } |  % 79
  <e,, b,, e,>4 \ottava #0 r4 r4 r2. |    % 80
}

% The contralto solo has a staff of its own from bar 41 to bar 58, above
% the choir
soloStaff = {
  \skip 4*184
  \barNumberCheck #41
  <<
    \new Staff = "solo" \with {
      alignAboveContext = "soprano"
      instrumentName = "Contralto solo"
      shortInstrumentName = "Solo"
      midiInstrument = "choir aahs"
    } <<
      \key e \major
      \new Voice = "solo" \soloA
    >>
    \new Lyrics \with { alignBelowContext = "solo" } \lyricsto "solo" \soloWords
  >>
}

% The 3e main (third hand) of the piano has a staff of its own in bars
% 1-6 and 59-62
thirdStaffA = \new Staff = "third" \with {
  instrumentName = "3e main"
  shortInstrumentName = "3e m."
} <<
  \key e \minor
  \thirdA
>>

thirdStaffB = {
  \skip 4*292
  \barNumberCheck #59
  \new Staff = "thirdB" \with {
    alignAboveContext = "upper"
    instrumentName = "3e main"
    shortInstrumentName = "3e m."
  } <<
    \key e \minor
    \thirdB
  >>
}

music = <<
  \new ChoirStaff <<
    \soloStaff
    \new Staff = "soprano" \with {
      instrumentName = "Soprano"
      shortInstrumentName = "S."
      midiInstrument = "choir aahs"
    } <<
      \global
      \new Voice = "soprano" \soprano
    >>
    \new Lyrics \lyricsto "soprano" \sopranoWords
    \new Staff = "alto" \with {
      instrumentName = "Contralto"
      shortInstrumentName = "C."
      midiInstrument = "choir aahs"
    } <<
      \global
      \new Voice = "alto" \alto
    >>
    \new Lyrics \lyricsto "alto" \altoWords
    \new Staff = "tenor" \with {
      instrumentName = "Tenor"
      shortInstrumentName = "T."
      midiInstrument = "choir aahs"
    } <<
      \global
      \clef "treble_8"
      \new Voice = "tenor" \tenor
    >>
    \new Lyrics \lyricsto "tenor" \tenorWords
    \new Staff = "bass" \with {
      instrumentName = "Bass"
      shortInstrumentName = "B."
      midiInstrument = "choir aahs"
    } <<
      \global
      \clef bass
      \new Voice = "bass" \bass
    >>
    \new Lyrics \lyricsto "bass" \bassWords
  >>
  \new PianoStaff \with {
    instrumentName = "Piano"
    shortInstrumentName = "Pno."
  } <<
    \thirdStaffA
    \thirdStaffB
    \new Staff = "upper" << \global \upper >>
    \new Staff = "lower" << \global \lower >>
  >>
>>

\score {
  \music
  \layout {
    \context {
      \Score
      % The source numbers its rehearsal marks
      rehearsalMarkFormatter = #format-mark-numbers
    }
  }
}

\score {
  \music
  \midi {
    % Bar 5 returns "a tempo" with this metronome mark
    \tempo 4 = 135
    % Each piano dynamic applies to every staff of the piano
    \context {
      \PianoStaff
      \consists "Dynamic_performer"
    }
  }
}
