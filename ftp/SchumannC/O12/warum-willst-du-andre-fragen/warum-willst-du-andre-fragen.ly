\version "2.26.0"

\header {
  title = "Warum willst du Andre fragen"
  poet = "Friedrich Rückert"
  opus = "Op. 12, No. 11"

  mutopiacomposer = "SchumannC"
  mutopiapoet = "F. Rückert (1788-1866)"
  mutopiainstrument = "Voice and Piano"
  date = "1841"
  source = "Robert Schumanns Werke, Serie XIII, Leipzig: Breitkopf & Härtel, 1879-1912 (plate R.S. 126)"
  style = "Romantic"
  maintainer = "Yiyu Zhou"
  moreInfo = "No. 11 of Zwölf Gedichte aus F. Rückerts Liebesfrühling, Op. 37/12, which Robert and Clara Schumann published together in 1841.  Clara Schumann wrote Nos. 2, 4, and 11, her Op. 12."

  license = "CC0-1.0"
}

pocoAPocoCresc = #(make-music 'CrescendoEvent 'span-direction START
                              'span-type 'text 'span-text "poco a poco cresc.")

% Key, time, tempo words, and the final bar line, shared by every staff
global = {
  \key as \major
  \time 3/4
  \tempo "Andante."
  \partial 4
  s4 |                           % 0
  s2.*11 |                       % 1-11
  s2 \tempo "a tempo." s4 |      % 12
  s2.*29 |                       % 13-41
  % Last bar completes the pickup
  s2 \fine                       % 42
}

melody = {
  r4 |                                   % 0
  R2.*3 |                                % 1-3
  r4 r4 es'8\p es'8 |                    % 4
  f'4. as'8 des''8 des''8 |              % 5
  des''4 c''4 c''8 bes'8 |               % 6
  as'4. as'8 as'8 as'8 |                 % 7
  g'2 c''8\cresc c''8 |                  % 8
  c''4. a'8 bes'8 c''8 |                 % 9
  c''4 des''4 des''8 des''8 |            % 10
  des''4.\!-"ritard." des''8\< d''8 d''8\! |  % 11
  es''2( \grace es'8) es'8 es'8 |        % 12
  f'4. as'8\< des''8 des''8\! |          % 13
  des''4 c''4 c''8 bes'8 |               % 14
  as'4. as'8 as'8 as'8 |                 % 15
  g'2 c''8 c''8 |                        % 16
  c''4. a'8\< bes'8 c''8\! |             % 17
  c''4 des''4 des''8 des''8 |            % 18
  des''4.\cresc des''8 des''8( \grace { es''16 des''16 } c''16) des''16 |  % 19
  es''2\! r4 |                           % 20
  R2.*3 |                                % 21-23
  r4 r4 es'8\p es'8 |                    % 24
  f'4. as'8\< des''8 des''8\! |          % 25
  des''4 c''4 c''8 bes'8 |               % 26
  as'4. as'8 as'8 as'8 |                 % 27
  \after 8 \pocoAPocoCresc g'2 c''8 c''8 |  % 28
  c''4. a'8 bes'8 c''8 |                 % 29
  c''4 des''4 des''8 des''8 |            % 30
  des''8\f-"ritard."\< des''8 es''4. as'8\! |  % 31
  f''2 r4 |                              % 32
  R2. |                                  % 33
  r4 r4 f''8\p f''8 |                    % 34
  g'4. as'8 des''8 des''8 |              % 35
  des''4 c''4 c''8 c''8 |                % 36
  es''4.-"ritard."\> des''8 c''8 bes'8\! |  % 37
  as'2 r4 |                              % 38
  R2.*3 |                                % 39-41
  % Fermata printed centred between the two rests; set on the first
  r4\fermata r4                          % 42
}

verse = \lyricmode {
  Wa -- rum willst du An -- dre fra -- gen,
  die's nicht mei -- nen treu mit dir.
  Glau -- be nicht als was dir sa -- gen
  die -- se bei -- den Au -- gen hier!
  % Bar 14: printed "glaube" without a hyphen under two notes
  Glau -- be nicht den frem -- den Leu -- ten,
  glau -- be nicht dem eig -- nen Wahn;
  nicht mein Thun auch sollst du deu -- ten,
  son -- dern sieh' die Au -- gen an!
  Schweigt die Lip -- pe dei -- nen Fra -- gen
  o -- der zeugt sie ge -- gen mich?
  % Bar 30: speck where the apostrophe of "sieh'" would be
  Was auch mei -- ne Lip -- pen sa -- gen; sieh'
  mein Aug', ich lie -- be dich!
  % Bar 37: printed "Aug;"; "Aug'," as in bar 31 and in the first edition
  % (Breitkopf & Härtel, plate 6397)
  Was auch mei -- ne Lip -- pen sa -- gen, sieh'
  mein Aug', ich lie -- be dich!
}

upper = {
  <c' es'>8\p( <c' es'>8 |                                       % 0
  <des' f'>4. <es' as'>8 <f' des''>8 <g' des''>8 |               % 1
  <<
    { \voiceOne des''4 c''4 es''8 c''8 }
    \new Voice { \voiceTwo <es' as'>2 r4 }
  >> \oneVoice |                                                 % 2
  <<
    { \voiceOne as'8 f'8 es'4. es'8) }
    \new Voice { \voiceTwo r4 as4 f8 <g des'>8 }
  >> \oneVoice |                                                 % 3
  <<
    { \voiceOne es'2 es'8( es'8 }
    \new Voice { \voiceTwo <g des'>4( <as c'>4) s4 }
  >> \oneVoice |                                                 % 4
  <des' f'>4. <es' as'>8\< <f' des''>8 <g' des''>8\! |           % 5
  <<
    { \voiceOne des''4 c''4) <es' c''>8 <es' bes'>8 }
    \new Voice { \voiceTwo <es' as'>2 s4 }
  >> \oneVoice |                                                 % 6
  as'2. |                                                        % 7
  g'2 <ges' c''>8\cresc <ges' c''>8 |                            % 8
  <ges' c''>4. <ges' a'>8 <f' bes'>8 <f' a' c''>8 |              % 9
  <f' a' c''>4( <f' bes' des''>4) <f' des''>8 <f' des''>8 |      % 10
  <f' des''>4.\!-"ritard." <f' des''>8\< <f' d''>8 <f' d''>8\! |  % 11
  <es' bes' es''>2\arpeggio es'8 es'8 |                          % 12
  <des' f'>4.( <es' as'>8\< <f' des''>8 <g' des''>8\! |          % 13
  <<
    { \voiceOne des''4 c''4) <es' c''>8 <es' bes'>8 }
    \new Voice { \voiceTwo <es' as'>2 s4 }
  >> \oneVoice |                                                 % 14
  as'2. |                                                        % 15
  g'2 <ges' c''>8 <ges' c''>8 |                                  % 16
  <ges' c''>4. <ges' a'>8\< <f' bes'>8 <f' a' c''>8\! |          % 17
  <f' a' c''>4( <f' bes' des''>4) <f' des''>8 <f' des''>8 |      % 18
  <f' des''>4.\cresc <f' des''>8 <ges' des''>8 <ges' des''>8 |   % 19
  <ges' es''>2 <ges' as'>8 <ges' as'>8 |                         % 20
  <<
    {
      \voiceOne
      % F' shares the stem of the dotted f'' but has no dot of its own
      \after 4 \dim <f' f''>4. f''8 f''8 es''8 |                 % 21
      es''4 des''4 <as' c''>8-.( <es' c''>8-.) |                 % 22
    }
    \new Voice {
      \voiceTwo
      as'2 as'4~ |                                               % 21
      as'8 f'8 g'4 s4 |                                          % 22
    }
  >> \oneVoice
  <f' c''>4.\!\> <f' c''>8-.( <f' bes'>8-. <f' as'>8-.\!) |      % 23
  <es'~ as'>4( <es' g'>4) es'8\p es'8 |                          % 24
  <des' f'>4. <es' as'>8\< <f' des''>8 <g' des''>8\! |           % 25
  <<
    { \voiceOne des''4( c''4) <es' c''>8 <es' bes'>8 }
    \new Voice { \voiceTwo <es' as'>2 s4 }
  >> \oneVoice |                                                 % 26
  as'4. as'8 as'8 as'8 |                                         % 27
  \after 8 \pocoAPocoCresc g'2 <ges' c''>8 <ges' c''>8 |         % 28
  <ges' c''>4. <ges' a'>8 <f' bes'>8 <f' a' c''>8 |              % 29
  <f' a' c''>4( <f' bes' des''>4) <f' des''>8 <f' des''>8 |      % 30
  <ges' des''>8\f-"ritard." <ges' des''>8 <ges' as'~ es''>2( |   % 31
  <f' as' f''>2) <as' f''>8\p <as' f''>8 |                       % 32
  % Courtesy natural on g'
  <es' g'>4.( <es' as'>8 <fes' des''>8 <fes' des''>8 |           % 33
  <fes' des''>4 <es' c''>4) <f' as' f''>4( |                     % 34
  <fes' g'>4. <es' as'>8 <fes' des''>8 <fes' des''>8 |           % 35
  <fes' des''>4 <es' c''>4) as'8 ges'8 |                         % 36
  % Courtesy natural on g'
  <<
    { \voiceOne as'2-"ritard." g'4 }
    \new Voice { \voiceTwo f'4.\> f'8 es'8 des'8\! }
  >> \oneVoice |                                                 % 37
  <c' as'>2 <c' es'>8\p <c' es'>8 |                              % 38
  <des' f'>4. <es' as'>8 <f' des''>8 <g' des''>8 |               % 39
  <<
    { \voiceOne des''4(-"ritard." c''4) }
    \new Voice { \voiceTwo <es' as'>2 }
  >> \oneVoice
  <c'' as''>8-.( <bes' g''>8-. |                                 % 40
  % Courtesy flat on des''
  <as' f''>8-. <g' es''>8-. <f' des''>4-. <des' g'>4-. |         % 41
  <c' as'>2)\fermata                                             % 42
}

lower = {
  \clef bass
  r4 |                                                           % 0
  <<
    {
      as,8( es des' c' bes es |                                  % 1
      as,8 es as es c' as |                                      % 2
      % Slur from bar 1 ends between c and bes,; set to end on bes,
      f8 des c4 bes,4) |                                         % 3
      bes,4( as,4) c'4( |                                        % 4
      as,8 es des' c' bes es |                                   % 5
      as,8 es as es) as g |                                      % 6
      f8( as \change Staff = "upper" es' des'\> c' b\!)
      \change Staff = "lower" |                                  % 7
      c'4 s4 a4 |                                                % 8
      s4 a8 es'( des' <c' es'>) |                                % 9
    }
    \\
    {
      as,2 s4 |                                                  % 1
      as,2 r4 |                                                  % 2
      r4 es,2( |                                                 % 3
      <as,, es,>2) c'8 es |                                      % 4
      as,2 s4 |                                                  % 5
      as,2 s4 |                                                  % 6
      f2.~ |                                                     % 7
      f8( e g c') a es |                                         % 8
      des,8 des~ des2 |                                          % 9
    }
  >>
  <c' es'>4( <bes des'>4) <bes des'>8 <bes des'>8 |              % 10
  <bes des'>4. <bes des'>8 <as ces' d'>8 <as ces' d'>8 |         % 11
  <<
    {
      s2 c'4 |                                                   % 12
      as,8( es des' c' bes es |                                  % 13
      as,8 es as es) as g |                                      % 14
      f8( as \change Staff = "upper" es' des'\> c' b\!)
      \change Staff = "lower" |                                  % 15
      c'4 s4 a4 |                                                % 16
      s4 a8 es'( des' <c' es'>) |                                % 17
    }
    \\
    {
      % Courtesy flat on des'
      <g bes des'>2\arpeggio c'8 es |                            % 12
      as,2 s4 |                                                  % 13
      as,2 s4 |                                                  % 14
      f2.~ |                                                     % 15
      f8( e g c') a es |                                         % 16
      des,8 des~ des2 |                                          % 17
    }
  >>
  <c' es'>4( <bes des'>4) <bes des'>8 <bes des'>8 |              % 18
  <bes des'>4. <bes des'>8 <bes des'>8 <beses des'>8 |           % 19
  <as c'>2 <as c'>8 <as c'>8 |                                   % 20
  <des as des'>4 <des' f'>4 <c' es'>4 |                          % 21
  <<
    { \voiceOne es'4. bes8 <as c'>8-.( <c as>8-.) }
    \new Voice { \voiceTwo bes4 es4 s4 }
  >> \oneVoice |                                                 % 22
  <des as>4. <des as>8-.( <des bes>8-. <d c'>8-.) |              % 23
  <<
    {
      c'4( bes4) c'4 |                                           % 24
      as,8 es des' c' bes es |                                   % 25
      as,8 es as es as g |                                       % 26
      f8 as \change Staff = "upper" es' des' c' b
      \change Staff = "lower" |                                  % 27
      c'4 s4 a4 |                                                % 28
      s4 a8 es'( des' <c' es'>) |                                % 29
    }
    \\
    {
      es2 c'8 es |                                               % 24
      as,2 s4 |                                                  % 25
      as,2 s4 |                                                  % 26
      f2.~ |                                                     % 27
      f8( e g c') a es |                                         % 28
      des,8 des~ des2 |                                          % 29
    }
  >>
  <c' es'>4( <bes des'>4) <bes des'>8 <bes des'>8 |              % 30
  <bes des'>8 <beses des'>8 <as c'>2( |                          % 31
  % Two curves, c' to as above and as to des below, read as one slur
  <des as>2) <des' f'>8 <des' f'>8 |                             % 32
  <des bes>4.( <c as>8 <bes, g>8 <as, as>8 |                     % 33
  <g, bes>4 <as, as>4) <des as des'>4( |                         % 34
  <<
    { \voiceOne bes4. as8 g8 as8 }
    \new Voice { \voiceTwo des4 c4 bes,8 as,8 }
  >> \oneVoice |                                                 % 35
  <g, bes>4 <as, as>4) as4 |                                     % 36
  <<
    {
      as2 es4 |                                                  % 37
      % Beat 3 printed with down stems, kept in this voice for the slur
      as,8( es as es c' es) |                                    % 38
      as,8( es des' c' bes es) |                                 % 39
    }
    \\
    {
      des4 bes,4 es4 |                                           % 37
      as,2 s4 |                                                  % 38
      as,2 s4 |                                                  % 39
    }
  >>
  <<
    { \voiceOne as,8( es as c') }
    \new Voice { \voiceTwo as,2 }
  >> \oneVoice
  <d' f'>8-.( <es' g'>8-. |                                      % 40
  <b d'>8-. <c' es'>8-. <bes es'>4-. <es bes>4-. |               % 41
  <as, es>2)\fermata                                             % 42
}

% Editorial playback tempos, since the source gives words only: each
% ritard. slows down until a tempo or the next phrase
midiTempo = {
  s4 |                                              % 0
  s2.*10 |                                          % 1-10
  \set Score.tempoWholesPerMinute = #60/4
  s2. |                                             % 11
  s2 \set Score.tempoWholesPerMinute = #72/4 s4 |   % 12
  s2.*18 |                                          % 13-30
  \set Score.tempoWholesPerMinute = #60/4
  s2. |                                             % 31
  s2 \set Score.tempoWholesPerMinute = #72/4 s4 |   % 32
  s2.*4 |                                           % 33-36
  \set Score.tempoWholesPerMinute = #60/4
  s2. |                                             % 37
  \set Score.tempoWholesPerMinute = #72/4
  s2.*2 |                                           % 38-39
  \set Score.tempoWholesPerMinute = #60/4
  s2.*2 |                                           % 40-41
  s2                                                % 42
}

\score {
  <<
    \new Staff = "voice" \new Voice = "melody" << \global \melody >>
    \new Lyrics \lyricsto "melody" \verse
    \new PianoStaff <<
      \new Staff = "upper" << \global \upper >>
      \new Staff = "lower" << \global \lower >>
    >>
  >>
  \layout { }
}

\score {
  <<
    \new Staff = "voice" \with { midiInstrument = "voice oohs" }
    << \global \melody \midiTempo >>
    \new PianoStaff <<
      \new Staff = "upper" << \global \upper >>
      \new Staff = "lower" << \global \lower >>
    >>
  >>
  \midi {
    \tempo 4 = 72
    % Each piano dynamic applies to both hands.
    \context {
      \PianoStaff
      \consists "Dynamic_performer"
    }
  }
}
