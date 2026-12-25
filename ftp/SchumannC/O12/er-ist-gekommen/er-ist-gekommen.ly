\version "2.26.0"

\header {
  title = "Er ist gekommen in Sturm und Regen"
  poet = "Friedrich Rückert"
  opus = "Op. 12, No. 2"

  mutopiacomposer = "SchumannC"
  mutopiapoet = "F. Rückert (1788-1866)"
  mutopiainstrument = "Voice and Piano"
  date = "1841"
  source = "Robert Schumanns Werke, Serie XIII, Leipzig: Breitkopf & Härtel, 1879-1912 (plate R.S. 126)"
  style = "Romantic"
  maintainer = "Yiyu Zhou"
  moreInfo = "No. 2 of Zwölf Gedichte aus F. Rückerts Liebesfrühling, Op. 37/12, which Robert and Clara Schumann published together in 1841.  Clara Schumann wrote Nos. 2, 4, and 11, her Op. 12."

  license = "CC0-1.0"
}

% Key, time, tempo words, repeats, and the final bar line, shared by
% every staff
global = {
  \key f \minor
  \time 4/4
  \tempo "Leidenschaftlich."
  s1*4 |                        % 1-4
  \repeat volta 2 {
    s1*8 |                      % 5-12
    \time 2/4
    s2 |                        % 13
    \time 4/4
    s1*4 |                      % 14-17
  }
  s1*6 |                        % 18-23
  \tempo "Ruhig."
  s1 |                          % 24
  s1*21 |                       % 25-45
  \fine
}

melody = {
  R1*4 |                                                  % 1-4
  \repeat volta 2 {
    r8 c''8\f\< des''8. des''16 des''4\> c''4\! |         % 5
    r8 c''8\< des''8. des''16 des''4\> c''4\! |           % 6
    r8 c''8\< des''8. f''16 f''4\> e''4\! |               % 7
    r8 f''8\< as''8 g''8 f''4\> e''4\! |                  % 8
    R1*2 |                                                % 9-10
    c''4\p as'8 f'8 f'4 es'4 |                            % 11
    r8 c''8 as'8 f'8 f'4 es'4 |                           % 12
    r4 r8 es'8 |                                          % 13
    f'4 g'4 as'8\< as'8 bes'8 c''8\! |                    % 14
    es''4.( des''8)\> c''4\! r4 |                         % 15
    R1*2 |                                                % 16-17
  }
  r8 c''8\f\< des''8. des''16 des''4\> c''4\! |           % 18
  r8 c''8\< des''8. des''16 des''4\> c''4\! |             % 19
  r8 c''8\< des''8. f''16 f''4\> e''4\! |                 % 20
  r8 f''8\< as''8 g''8 f''4\> e''4\! |                    % 21
  R1*2 |                                                  % 22-23
  r2 r8 es'8\p as'8. as'16 |                              % 24
  as'2\< g'4\! ges'4 |                                    % 25
  f'2. bes'4 |                                            % 26
  % Stray dot after bes'2 in the source ignored; the bar is full without it
  bes'2 a'4 r8 des''8 |                                   % 27
  \after 4 \< des''4. c''8 bes'4\! c''8 c''8 |            % 28
  des''4. des''8 des''4 c''8 c''8 |                       % 29
  % Alternative notes for the singer: f'' (stem up) or f' (stem down)
  << { \voiceOne f''4 } \new Voice { \voiceTwo f'4 } >> \oneVoice
  g'4 g'8\< as'8 bes'8 c''8\! |                           % 30
  es''4.\>( des''8)\! c''4 r8 c''8 |                      % 31
  c''4 c''4\< c''8 des''8 es''8 f''8\! |                  % 32
  as''4.\sf\>( ges''8)\! f''4 f''4\p |                    % 33
  f''4. f''8 f''4 es''8 d''8 |                            % 34
  d''4. d''8 d''4 des''8 des''8 |                         % 35
  des''4. des''8 des''4 c''8 bes'8 |                      % 36
  as'4. bes'8 c''4 bes'8 bes'8 |                          % 37
  as'4. bes'8 c''8-"animato" bes'8\< c''8 des''8\! |      % 38
  es''1\> |                                               % 39
  as'4\! r4 r2 |                                          % 40
  R1*5 |                                                  % 41-45
}

% Verse 1, which continues after the repeat
verseOne = \lyricmode {
  Er ist ge -- kom -- men in Sturm und Re -- gen,
  ihm schlug be -- klom -- men mein Herz ent -- ge -- gen.
  Wie konnt' ich ah -- nen, dass sei -- ne Bah -- nen
  sich ei -- nen soll -- ten mei -- nen We -- gen?
  Er ist ge -- kom -- men in Sturm und Re -- gen,
  er ist ge -- kom -- men in Sturm und Re -- gen.
  Nun ist ge -- kom -- men des Früh -- lings Se -- gen.
  Der Freund zieht wei -- ter, ich seh' es hei -- ter,
  denn er bleibt mein auf al -- len We -- gen,
  denn er bleibt mein auf al -- len We -- gen.
  Nun ist ge -- kom -- men des Früh -- lings Se -- gen,
  der Freund zieht wei -- ter, ich seh' es hei -- ter,
  denn er bleibt mein auf al -- len We -- gen.
}

% Verse 2, inside the repeat only
verseTwo = \lyricmode {
  Er ist ge -- kom -- men in Sturm und Re -- gen,
  er hat ge -- nom -- men mein Herz ver -- we -- gen.
  Nahm er das mei -- ne? nahm ich das sei -- ne?
  die bei -- den ka -- men sich ent -- ge -- gen.
}

upper = {
  r16\p-"Sehr schnell." f16\< as16 c'16 des'16 f'16 as'16 des''16
  <<
    { \voiceTwo des''16\f\> des'16 <g' bes'>16 des''16 c''16 c'16 <g' bes'>16 c''16 }
    \new Voice { \voiceOne des''8. des''16 c''16 }
  >> \oneVoice |                                                        % 1
  r16\! f16\< as16 c'16 des'16 f'16 as'16 des''16
  <<
    { \voiceTwo des''16\> des'16 <g' bes'>16 des''16 c''16 c'16 <g' bes'>16 c''16 }
    \new Voice { \voiceOne des''8. des''16 c''16 }
  >> \oneVoice |                                                        % 2
  r16\f f16\< as16 c'16 des'16 f'16 as'16 f''16
  <<
    { \voiceTwo f''16\> f'16 <bes' des''>16 f''16 e''16 e'16 <bes' des''>16 e''16 }
    \new Voice { \voiceOne f''8. f''16 e''16 }
  >> \oneVoice |                                                        % 3
  <<
    {
      \voiceTwo f''16\! f'16 c''16 f''16 as''16 as'16 des''16 g'16
      f''16 f'16 c''16 f''16 e''16 e'16 c''16 e''16
    }
    \new Voice { \voiceOne f''4 as''8. <g' g''>16 f''4 e''16 }
  >> \oneVoice |                                                        % 4
  \repeat volta 2 {
    r16\f f16\< as16 c'16 des'16 f'16 as'16 des''16
    <<
      { \voiceTwo des''16\> des'16 <g' bes'>16 des''16 c''16 c'16 <g' bes'>16 c''16 }
      \new Voice { \voiceOne des''8. des''16 c''16 }
    >> \oneVoice |                                                      % 5
    r16\! f16\< as16 c'16 des'16 f'16 as'16 des''16
    <<
      { \voiceTwo des''16\> des'16 <g' bes'>16 des''16 c''16 c'16 <g' bes'>16 c''16 }
      \new Voice { \voiceOne des''8. des''16 c''16 }
    >> \oneVoice |                                                      % 6
    r16\! f16\< as16 c'16 des'16 f'16 as'16 f''16
    <<
      { \voiceTwo f''16\> f'16 <bes' des''>16 f''16 e''16 e'16 <bes' des''>16 e''16 }
      \new Voice { \voiceOne f''8. f''16 e''16 }
    >> \oneVoice |                                                      % 7
    <<
      {
        \voiceTwo f''16\f f'16 c''16 f''16 as''16 as'16 des''16 g'16
        f''16 f'16 c''16 f''16 e''16 e'16 c''16 e''16
      }
      \new Voice { \voiceOne f''4 as''8. <g' g''>16 f''4 e''16 }
    >> \oneVoice |                                                      % 8
    <<
      { \voiceOne es''8.(\p c''16 des''8. fes''16 }
      \new Voice { \voiceTwo es''16 es'16 g'16 c''16 des''16 es'16 as'16 fes''16 }
    >>
    \oneVoice fes''16 es'16 es''16 des''16 bes'16 g'16 es'16 d'16 |     % 9
    des'16) r8 des'16( fes'16 as'16 des''16 fes''16
    fes''16 es'16 es''16 des''16 bes'16 g'16 es'16 des'16 |             % 10
    c'16)-"legato e dolce" r16 r8 r16 des'16( d'16 f'16
    f'8. es'16 bes'16 es''16 d''16 des''16 |                            % 11
    c''16) r16 r8 r16 des'16( d'16 f'16
    f'8. es'16 bes'16 es''16 d''16 des''16 |                            % 12
    c''16) r16 r8
    <<
      { \voiceOne es'16 \change Staff = "lower" es16 as16 \change Staff = "upper" es'16 }
      \new Voice { \voiceTwo es'4 }
    >> \oneVoice |                                                      % 13
    <<
      { f'4 g'4 as'8 as'8 bes'8 c''8 }
      \\ {
        f'16 f16 as16 f'16 g'16 g16 es'16 g'16
        as'16\< as16 es'16 as16 es'16 bes16 es'16 c'16\!
      }
    >> |                                                                % 14
    r16 es'16( <c'' es''>16 es'16) r16 es'16( <bes' des''>16 es'16)\>
    r16 es'16( <as' c''>16 es'16) r16 es'16( <as' c''>16 es'16)\! |     % 15
    r16 e'16( <bes' des''>16 e'16) r16 f'16(\cresc <bes' des''>16 f'16)
    r16 g'16( <des'' g''>16 c''16 bes'16 g'16 e'16 c'16) |              % 16
    r16 e'16( <bes' des''>16 e'16) r16 f'16( <bes' des''>16 f'16)
    r16 g'16( <des'' g''>16 c''16 bes'16 g'16 e'16 c'16) |              % 17
  }
  r16\f f16\< as16 c'16 des'16 f'16 as'16 des''16
  <<
    { \voiceTwo des''16\> des'16 <g' bes'>16 des''16 c''16 c'16 <g' bes'>16 c''16 }
    \new Voice { \voiceOne des''8. des''16 c''16 }
  >> \oneVoice |                                                        % 18
  r16\! f16\< as16 c'16 des'16 f'16 as'16 des''16
  <<
    { \voiceTwo des''16\> des'16 <g' bes'>16 des''16 c''16 c'16 <g' bes'>16 c''16 }
    \new Voice { \voiceOne des''8. des''16 c''16 }
  >> \oneVoice |                                                        % 19
  r16\! f16\< as16 c'16 des'16 f'16 as'16 f''16
  <<
    { \voiceTwo f''16\> f'16 <bes' des''>16 f''16 e''16 e'16 <bes' des''>16 e''16 }
    \new Voice { \voiceOne f''8. f''16 e''16 }
  >> \oneVoice |                                                        % 20
  <<
    {
      \voiceTwo f''16\! f'16 c''16 f''16 as''16 as'16 des''16 g'16
      f''16 f'16 c''16 f''16 e''16 e'16 c''16 e''16
    }
    \new Voice { \voiceOne f''4 as''8. <g' g''>16 f''4 e''16 }
  >> \oneVoice |                                                        % 21
  <<
    { \voiceOne es''8.(\p c''16 des''8. fes''16 }
    \new Voice { \voiceTwo es''16 es'16 g'16 c''16 des''16 es'16 as'16 fes''16 }
  >>
  \oneVoice fes''16 es'16 es''16 des''16 bes'16 g'16 es'16 d'16 |       % 22
  des'16) r8 des'16( fes'16 as'16 des''16 fes''16
  fes''16 es'16 es''16 des''16 bes'16 g'16 es'16 des'16) |              % 23
  <c' es' c''>4\p <des' es' g'>4 <c' es' as'>4 <as ces' f' as'>4 |      % 24
  <as ces' d' f' as'>2( <g bes es' g'>4) <ges bes es' ges'>4 |          % 25
  << { f'2. } \\ { <f bes>4 <f a es'>4 <f bes des'>4 } >>
  <bes es' ges' bes'>4 |                                                % 26
  <des' e' g' bes'>2( <c' f' a'>4) <f' bes' des''>4 |                   % 27
  <es' g' des''>4 <es' as' c''>4 <es' g' bes'>4 <es' as' c''>4 |        % 28
  <es' g' des''>4 <es' as' des''>4 <es' bes' des''>4 <es' as' c''>4 |   % 29
  r16\mf as16( des'16 f'16) r16 bes16( es'16 g'16)
  <<
    { g'8 as'8 bes'8 c''8 }
    \\ { es'16\< bes16 es'16 as16 es'16 bes16 es'16 c'16\! }
  >> |                                                                  % 30
  r16 es'16(\> <c'' es''>16 es'16) r16 es'16( <bes' des''>16 es'16)\!
  r16 es'16( <as' c''>16 es'16) r16 es'16( <as' c''>16 es'16) |         % 31
  <<
    { r8 c''4 c''8 c''8 des''8 es''8 f''8 }
    \\ {
      r16\mf es'16 as'16 es'16 as'16 es'16 as'16 es'16
      as'16 es'16 as'16 des'16 as'16 es'16 as'16 f'16
    }
  >> |                                                                  % 32
  r16\< as'16 <f'' as''>16 as'16 r16 as'16 <es'' ges''>16 as'16
  r16\> as'16 <des'' f''>16 as'16 r16 as'16 f''16 as'16\! |             % 33
  <as' f''>4.\p <as' f''>8 <as' f''>4 <as' es''>8 <as' d''>8 |          % 34
  <as' d''>4. <as' d''>8 <as' d''>4 <g' des''>8 <g' des''>8 |           % 35
  <g' des''>4. <as' des''>8 <bes' des''>4 <as' c''>8 <es' bes'>8 |      % 36
  <<
    { \voiceOne as'4.( bes'8 <es' c''>4)\> }
    \new Voice { \voiceTwo es'8\< c'8 des'8 d'8\! }
  >> \oneVoice
  <fes' bes'>8 <fes' bes'>8\! |                                         % 37
  <es' as'>4. <des' bes'>8 <c' c''>8-"animato" <fes' bes'>8
  <es' c''>8 <des' des''>8 |                                            % 38
  <es' as' es''>4 r4 <des' es' g'>4 r4 |                                % 39
  <c' es' as'>8\p r8 f'16( as'16 ces''16 f''16
  f''16 es'16 es''16 des''16 bes'16 g'16 es'16 des'16 |                 % 40
  c'16) r16 r8 f'16( as'16 ces''16 f''16
  f''16 es'16 es''16 des''16 bes'16 g'16 es'16 des'16 |                 % 41
  % Stems down on fes', g', and bes' hold each note of the arpeggio
  % to the next beat
  c'8) r8
  <<
    { \voiceTwo fes'4( es'8)\dim }
    \new Voice { \voiceOne fes'16 g'16 bes'16 fes''16 <as' c'' es''>8 }
    \new Voice { \voiceTwo s16 g'8. }
    \new Voice { \voiceTwo s8 bes'8 }
  >> \oneVoice
  r8
  <<
    { \voiceTwo fes'4( }
    \new Voice { \voiceOne fes'16 g'16 bes'16 fes''16 }
    \new Voice { \voiceTwo s16 g'8. }
    \new Voice { \voiceTwo s8 bes'8 }
  >> \oneVoice |                                                        % 42
  << { \voiceTwo es'8) } \new Voice { \voiceOne <as' c'' es''>8 } >> \oneVoice
  r8
  <<
    { \voiceTwo fes'4( es'8) }
    \new Voice { \voiceOne fes'16 g'16 c''16 bes'16 <as' es''>8 }
  >> \oneVoice
  r8
  <<
    { \voiceTwo fes'4( }
    \new Voice { \voiceOne fes'16 g'16 c''16 bes'16 }
  >> \oneVoice |                                                        % 43
  <es' as' es''>4)~\pp <es' as' es''>16 c''16( as'16 es'16
  c'16 es'16 as'16 c''16 es''16 as''16 c'''16 es'''16 |                 % 44
  as'''16) r16 r8 r4 r2 |                                               % 45
}

lower = {
  \clef bass
  << { s2 bes2 } \\ { f,2 e,2 } \\ { f,4 des4~ des4 c4 } >> |           % 1
  << { s2 bes2 } \\ { f,2 e,2 } \\ { f,4 des4~ des4 c4 } >> |           % 2
  << { f,4 des4 bes2 } \\ { f,2 g,2 } >> |                              % 3
  << { c'4 des'4 c'2 } \\ { as,4 bes,4 c2 } \\ { f4 f8 g8 as4 g4 } >> |  % 4
  \repeat volta 2 {
    << { s2 bes2 } \\ { f,2 e,2 } \\ { f,4 des4~ des4 c4 } >> |         % 5
    << { s2 bes2 } \\ { f,2 e,2 } \\ { f,4 des4~ des4 c4 } >> |         % 6
    << { f,4 des4 bes2 } \\ { f,2 g,2 } >> |                            % 7
    << { c'4 des'4 c'2 } \\ { as,4 bes,4 c2 } \\ { f4 f8 g8 as4 g4 } >> |  % 8
    <bes, es g des'>4\arpeggio <as, es as des'>4\arpeggio
    <g, es bes des'>2\arpeggio |                                        % 9
    <bes, e>16( g16 c'16 r16 <as, fes>16 as16 des'16 r16
    <g, es>16 bes16 des'16) r16 r4 |                                    % 10
    r16 as,16( es16 as16 c'16) r16 r8 r16 g,16( es16 bes16 des'16) r16 r8 |  % 11
    r16 as,16( es16 as16 c'16) r16 r8 r16 g,16( es16 bes16 des'16) r16 r8 |  % 12
    r16 as,16( es16 as16) c4 |                                          % 13
    des4 <des es>4 <des es>8 <c es>8 <bes, es>8 <as, es>8 |             % 14
    <f, es>4 <g, es>4 <as, es>4 <as c'>4 |                              % 15
    % The source ties g and bes into a stem-down <e g bes>2 on beat 3;
    % they stay in the upper voice here, which sounds the same
    << { <g bes des'>2~ <g bes des'>4~ <g bes c'>4 } \\ { g4 f4 e2 } >> |  % 16
    << { <g bes des'>2~ <g bes des'>4~ <g bes c'>4 } \\ { g4 f4 <c e>2 } >> |  % 17
  }
  << { s2 bes2 } \\ { f,2 e,2 } \\ { f,4 des4~ des4 c4 } >> |           % 18
  << { s2 bes2 } \\ { f,2 e,2 } \\ { f,4 des4~ des4 c4 } >> |           % 19
  << { f,4 des4 bes2 } \\ { f,2 g,2 } >> |                              % 20
  << { c'4 des'4 c'2 } \\ { as,4 bes,4 c2 } \\ { f4 f8 g8 as4 g4 } >> |  % 21
  % No arpeggio signs here, unlike bar 9
  <bes, es g des'>4 <as, es as des'>4 <g, es bes des'>2 |               % 22
  <bes, e>16( g16 c'16) r16 <as, fes>16( as16 des'16) r16
  <g, es>16( bes16 des'16) r16 r4 |                                     % 23
  r16 as,16( es16 as16) r16 bes,16( es16 g16)
  r16 c16( es16 as16) r16 d,16( ces16 f16) |                            % 24
  r16 es,16( ces16 d16 f16 as16 ces'16 d'16)
  r16 es,16( bes,16 es16) r16 es,16( bes,16 ges16) |                    % 25
  r16 des,16( bes,16 f16) r16 c,16( f,16 es16)
  r16 bes,,16( f,16 des16) r16 es,16( bes,16 ges16) |                   % 26
  r16 f,16( des16 e16 g16 bes16 des'16 e'16)
  r16 f,16( c16 f16) r16 bes,16( f16 des'16) |                          % 27
  r16 bes,16( es16 <g des'>16) r16 c16( es16 <as c'>16)
  r16 des16( es16 <g bes>16) r16 c16( es16 <as c'>16) |                 % 28
  r16 bes,16( es16 <g des'>16) r16 as,16( es16 <as des'>16)
  r16 g,16( es16 <bes des'>16) r16 as,16( es16 <as c'>16) |             % 29
  des4 <des es>4 <des es>8 <c es>8 <bes, es>8 <as, es>8 |               % 30
  << { es2~ es4 } \\ { f,4 g,4 as,4 } >> <as c'>4 |                     % 31
  <ges as c'>4. <ges as c'>8 <ges as c'>8 <f as>8 <es as>8 <des as>8 |  % 32
  << { as2~ as4 } \\ { bes,4 c4 des4 } >> <des' f'>4 |                  % 33
  <des' f'>4. <des' f'>8 <des' f'>4 <c' es'>8 <ces' f'>8 |              % 34
  <ces' f'>4. <ces' f'>8 <ces' f'>4 <bes fes'>8 <bes fes'>8 |           % 35
  <bes fes'>4. <as fes'>8 <g fes'>4 <as es'>8 <g bes>8 |                % 36
  <f as>4. <fes as>8 <es as>4 <des as>8 <des as>8 |                     % 37
  <c as>4. <fes as>8 <es as>8 <des as>8 <es as>8 <fes as>8 |            % 38
  <es c'>4 r4 <es bes>4 r4 |                                            % 39
  r16 as,16( es16 as16 <d f as ces'>8) r8
  r16 g,16( es16 bes16 des'16) r16 r8 |                                 % 40
  r16 as,16( es16 as16 <d f as ces'>8) r8
  r16 g,16( es16 bes16 des'16) r16 r8 |                                 % 41
  r16 as,16( es16 c'16 <fes g des'>8) r8
  r16 as,16( es16 c'16 <fes g des'>8) r8 |                              % 42
  r16 as,16( es16 c'16 des'8) r8 r16 as,16( es16 c'16 des'8) r8 |       % 43
  r16 as,16( es16 as16 c'16 es'16 c'16 as16)
  es16( as16 c'16 es'16 \clef treble as'16 c''16 es''16 as''16 |        % 44
  c'''16) r16 r8 r4 r2 |                                                % 45
}

% Sustain pedal, engraved below the lower staff and played by both hands
pedal = {
  s1*4 |                        % 1-4
  \repeat volta 2 {
    s1*8 |                      % 5-12
    s2 |                        % 13
    s1*4 |                      % 14-17
  }
  s1*21 |                       % 18-38
  s4\sustainOn s4\sustainOff s2 |  % 39
  s1*4 |                        % 40-43
  % No release mark before the end
  s1\sustainOn |                % 44
  s1 |                          % 45
}

% Editorial playback tempos, since the source gives words only
midiTempo = {
  s1*4 |                        % 1-4
  \repeat volta 2 {
    s1*8 |                      % 5-12
    s2 |                        % 13
    s1*4 |                      % 14-17
  }
  s1*6 |                        % 18-23
  \set Score.tempoWholesPerMinute = #80/4
  s1*14 |                       % 24-37
  s2 \set Score.tempoWholesPerMinute = #96/4 s2 |  % 38
  s1*7 |                        % 39-45
}

\score {
  <<
    \new Staff = "voice" \new Voice = "melody" << \global \melody >>
    \new Lyrics \lyricsto "melody" \verseOne
    \new Lyrics \lyricsto "melody" \verseTwo
    \new PianoStaff <<
      \new Staff = "upper" << \global \upper >>
      \new Staff = "lower" << \global \lower \pedal >>
    >>
  >>
  \layout { }
}

\score {
  \unfoldRepeats <<
    \new Staff = "voice" \with { midiInstrument = "voice oohs" }
    << \global \melody \midiTempo >>
    \new PianoStaff <<
      \new Staff = "upper" << \global \upper \pedal >>
      \new Staff = "lower" << \global \lower \pedal >>
    >>
  >>
  \midi {
    \tempo 4 = 112
    % Each piano dynamic applies to both hands.
    \context {
      \PianoStaff
      \consists "Dynamic_performer"
    }
  }
}
