\version "2.26.0"

\header {
  title = "Liebst du um Schönheit"
  poet = "Friedrich Rückert"
  opus = "Op. 12, No. 4"

  mutopiacomposer = "SchumannC"
  mutopiapoet = "F. Rückert (1788-1866)"
  mutopiainstrument = "Voice and Piano"
  date = "1841"
  source = "Robert Schumanns Werke, Serie XIII, Leipzig: Breitkopf & Härtel, 1879-1912 (plate R.S. 126)"
  style = "Romantic"
  maintainer = "Yiyu Zhou"
  moreInfo = "No. 4 of Zwölf Gedichte aus F. Rückerts Liebesfrühling, Op. 37/12, which Robert and Clara Schumann published together in 1841.  Clara Schumann wrote Nos. 2, 4, and 11, her Op. 12."

  license = "CC0-1.0"
}

% Key, time, tempo words, and the final bar line, shared by every staff
global = {
  \key des \major
  \time 4/4
  \tempo "Nicht zu langsam."
  s1*26 |                                 % 1-26
  \tempo "Bewegter."
  s1*9 |                                  % 27-35
  \tempo "a tempo"
  s1*6 |                                  % 36-41
  \fine
}

melody = {
  R1*2 |                                  % 1-2
  as'2\p as'4\< as'4\! |                  % 3
  des''4\> as'4\! r2 |                    % 4
  r4 des''4 c''4.\> bes'8\! |             % 5
  bes'2 as'2 |                            % 6
  bes'2\p bes'4 bes'4 |                   % 7
  as'2 as'4 as'4 |                        % 8
  ges'4. ges'8 f'4 f'4 |                  % 9
  % Ritard. printed a little right of beat 1; set on beat 1
  f'2~-"ritard." f'8 r8 r4 |              % 10
  r4 as'4\< as'4 as'4\! |                 % 11
  des''4\> as'4\! r2 |                    % 12
  r4 des''4 des''8( c''4)\> bes'8\! |     % 13
  bes'2 as'2 |                            % 14
  des''4\mf des''8 des''8 des''4\> c''4\! |  % 15
  r2 r4 r8 as'8 |                         % 16
  ges'4.\< ges'8 es''4.\> ges'8\! |       % 17
  f'2 r2 |                                % 18
  as'2\mf\< as'4 as'4\! |                 % 19
  des''4\> as'4\! r2 |                    % 20
  r4 des''4 des''4( c''8) bes'8 |         % 21
  bes'2 as'2 |                            % 22
  bes'2 bes'4 bes'4 |                     % 23
  as'2\< as'4 as'4 |                      % 24
  ges'4. ges'8 f'4 f'4\! |                % 25
  f'2 r2 |                                % 26
  r4 as'4\< as'4 as'4 |                   % 27
  des''4\> as'4\! r2 |                    % 28
  r4 des''4\f des''8( c''4) bes'8 |       % 29
  bes'2 as'2 |                            % 30
  r8 des''8-> des''8-> des''8-> des''4 c''4 |  % 31
  r8 bes'8 bes'8 bes'8 bes'4 as'4 |       % 32
  % Short dash above beat 3, narrower than a head and off centre, taken
  % for a speck, not a tenuto
  ges'4 ges'8 ges'8 ges'4 f'4 |           % 33
  % Ritard. starts after the f, above beat 1.5 as in the piano
  \after 8 -"ritard." des''2\f des''4 des''4 |  % 34
  % Arcs over des''2 des''8 and des''2 des''4 join equal pitches; read as
  % ties, not slurs
  des''2~ des''8( c''8) bes'8( c''8) |    % 35
  des''2~ des''4 r4 |                     % 36
  R1*4 |                                  % 37-40
  R1\fermata |                            % 41
}

verse = \lyricmode {
  Liebst du um Schön -- heit,
  o nicht mich lie -- be!
  Lie -- be die Son -- ne,
  sie trägt ein gold' -- nes Haar! __
  Liebst du um Ju -- gend,
  o nicht mich lie -- be!
  Lie -- be den Früh -- ling,
  der jung ist je -- des Jahr!
  Liebst du um Schä -- tze,
  o nicht __ mich lie -- be!
  Lie -- be die Meer -- frau,
  sie hat viel Per -- len klar!
  Liebst du um Lie -- be,
  o ja __ mich lie -- be!
  Liebst du um Lie -- be,
  o ja mich lie -- be,
  lie -- be mich im -- mer,
  dich lieb' ich im -- mer -- dar! __
}

upper = {
  <<
    {
      \voiceOne
      <des' f' as'>2.\p( <c' as'>4 |      % 1
      <des' f' as'>2. <c' as'>4) |        % 2
      <des' f' as'>2.( <c' as'>4 |        % 3
      <des' f' as'>2. <c' as'>4) |        % 4
    }
    \new Voice {
      \voiceTwo
      r4 r8 as8 bes8 ges'8 f'8 es'8 |     % 1
      r4 r8 as8 bes8 ges'8 f'8 es'8 |     % 2
      r4 r8 as8 bes8 ges'8 f'8 es'8 |     % 3
      r4 r8 as8 bes8 ges'8 f'8 es'8 |     % 4
    }
  >> \oneVoice
  % Half note des' has its own down-stem beside fes'
  <des' f' as'>2
  << { \voiceOne <des' as'>2 } \new Voice { \voiceTwo fes'4. fes'8 } >>
  \oneVoice |                             % 5
  <des' fes' bes'>2(
  << { \voiceOne as'4.) as'8 } \new Voice { \voiceTwo <c' es'>8 r8 r4 } >>
  \oneVoice |                             % 6
  <<
    {
      \voiceOne
      bes'2\p( bes'4. bes'8 |             % 7
      as'2 as'4. as'8 |                   % 8
      ges'4. ges'8 f'4 f'4) |             % 9
    }
    \new Voice {
      \voiceTwo
      r8 as'8 ges'8 <f' as'>8 <es' ges'>8 <des' f'>8 <c' es'>8 ges'8 |  % 7
      r8 ges'8 f'8 <es' ges'>8 <des' f'>8 <c' es'>8 <bes des'>8 f'8 |  % 8
      r8 <des' f'>8 <c' es'>8 <bes des'>8 <a c'>8 <bes des'>8 <g bes>8 <bes des'>8 |  % 9
    }
  >> \oneVoice
  <a c' f'~>2-"ritard." f'8
  <c' es' as'>8-.( <des' f' as'>8-. <c' ges' as'>8-.) |  % 10
  <<
    {
      \voiceOne
      <des' f' as'>2.( <c' as'>4 |        % 11
      <des' f' as'>2. <c' as'>4 |         % 12
    }
    \new Voice {
      \voiceTwo
      r4 r8 as8 bes8 ges'8 f'8 es'8 |     % 11
      r4 r8 as8 bes8 ges'8 f'8 es'8 |     % 12
    }
  >> \oneVoice
  % Slur from bar 11 ends on the first chord of bar 13
  <des' f' as'>2)
  << { \voiceOne <des' as'>2 } \new Voice { \voiceTwo fes'4. fes'8 } >>
  \oneVoice |                             % 13
  <des' fes' bes'>2(
  << { \voiceOne as'4.) as'8 } \new Voice { \voiceTwo <c' es'>8 r8 r4 } >>
  \oneVoice |                             % 14
  <<
    {
      \voiceOne
      des''4.\mf des''8~ des''8( c''8 as'8 f'8) |  % 15
      bes'4\p( bes'8 bes'8) bes'8( as'8 f'8 des'8) |  % 16
    }
    \new Voice {
      \voiceTwo
      r8 f'8( ges'8 g'8) as'4 r4 |        % 15
      r8 des'8( d'8 es'8) f'4 r4 |        % 16
    }
  >> \oneVoice
  % Only the as on beat 3.5 has a dot, so its c' is read as the first of
  % the up-stem c' des' es'
  <<
    { \voiceOne ges'2~\< \after 4. \! ges'2\> }
    \new Voice { \voiceTwo r8 <des' f'>8( <c' es'>8 <bes des'>8) <as c'>8 as4. }
    \new Voice { \voiceThree s2 s8 c'8 des'8 es'8 }
  >> \oneVoice |                          % 17
  % Up-stem on beat 3 read as es'8 alone and down-stem as c'4, not one
  % chord <c' es'> in either voice
  <<
    { \voiceOne <des' f'>4. <des' f'>8 es'8 as'4 ges'8 }
    \new Voice { \voiceTwo s2 c'4 des'8 c'8 }
  >> \oneVoice |                          % 18
  <<
    {
      \voiceOne
      <des' f' as'>2.\mf( <c' as'>4 |     % 19
      <des' f' as'>2. <c' as'>4) |        % 20
    }
    \new Voice {
      \voiceTwo
      r4 r8 as8 bes8 ges'8 f'8 es'8 |     % 19
      r4 r8 as8 bes8 ges'8 f'8 es'8 |     % 20
    }
  >> \oneVoice
  <des' f' as'>2( <fes' as'>2) |          % 21
  <des' fes' g' bes'>2( <c' es' as'>4) r8 as'8 |  % 22
  <<
    {
      \voiceOne
      bes'2( bes'4. bes'8 |               % 23
      as'2 as'4. as'8 |                   % 24
      ges'4. ges'8 f'4 f'4) |             % 25
    }
    \new Voice {
      \voiceTwo
      r8 as'8 ges'8 <f' as'>8 <es' ges'>8 <des' f'>8 <c' es'>8 ges'8 |  % 23
      r8 ges'8 f'8 <es' ges'>8 <des' f'>8 <c' es'>8 <bes des'>8 f'8 |  % 24
      r8 <des' f'>8 <c' es'>8 <bes des'>8 <a c'>8 <bes des'>8 <g bes>8 <bes des'>8 |  % 25
    }
  >> \oneVoice
  <a c' f'~>2 f'8
  <as c' es' as'>8-"ritard."-.( <as des' f' as'>8-. <c' ges' as'>8-.) |  % 26
  << { \voiceOne <des' f' as'>2\p\< } \new Voice { \voiceTwo as4. as8 } >>
  \oneVoice
  <bes ges'>8 <ges' ges''>8\!( <f' as'~ f''>8 <es' as' es''>8 |  % 27
  % The four heads on beat 1 share one column with an up-stem from des''
  % and a down-stem from des'.  The split between the voices is editorial.
  <<
    { \voiceOne <f' as' des''>4) r4 r4 <c' as'>4 }
    \new Voice { \voiceTwo des'4 r8 as8 bes8 ges'8 f'8 es'8 }
  >> \oneVoice |                          % 28
  <des' f' as'>2
  << { \voiceOne des''8\> c''4 bes'8\! } \new Voice { \voiceTwo <des' fes' as'>2 } >>
  \oneVoice |                             % 29
  <des' fes' g' bes'>2( <c' es' as'>4) r8 as'8 |  % 30
  <<
    {
      \voiceOne
      des''4. des''8~ des''8( c''8 as'8 f'8) |  % 31
      bes'4. bes'8~ bes'8( as'8 f'8 des'8) |  % 32
    }
    \new Voice {
      \voiceTwo
      r8 f'8( ges'8 g'8) as'4 r4 |        % 31
      r8 des'8( d'8 es'8) f'4 r4 |        % 32
    }
  >> \oneVoice
  <<
    { \voiceOne ges'4. ges'8\> <es' ges'>4( <des' f'>4\!) }
    \new Voice { \voiceTwo r8 <beses c'>4 <beses~ des'>8 beses8 as4 as8 }
  >> \oneVoice |                          % 33
  r8 <bes es'>8-"ritard."\< <bes es'>8 <bes f'>8
  <bes f'>8 <bes ges'>8 <bes ges'>8\! r8 |  % 34
  r8 <des' as'>8-.( <des' a'>8-. <des' fes' bes'>8-.) <c' es' as'>2\> |  % 35
  <<
    { \voiceOne <des' f' as'>2.\!( <c' as'>4 }
    \new Voice { \voiceTwo r4 r8 as8 bes8 ges'8 f'8 es'8 }
  >> \oneVoice |                          % 36
  % Des' on beat 1 has an up-stem into the beam and its own down-stem
  << { \voiceOne des'8 des''8 } \new Voice { \voiceTwo des'4 } >> \oneVoice
  <fes' c''>8 bes'8 <des' es' beses'>8-"ritard." ges''8 <es' as' f''>8 es''8 |  % 37
  << { \voiceOne as'4. a'8 bes'8 es'8 f'8 ges'8 } \new Voice { \voiceTwo <es' es''>1 } >>
  \oneVoice |                             % 38
  c'8 des'8 es'8 as8 beses4 as4) |        % 39
  <f des'>2 <f' des''>2 |                 % 40
  <f' des''>1\fermata |                   % 41
}

lower = {
  \clef bass
  r8 des,8( as,8 f8 es4) <as, ges>4 |     % 1
  r8 des,8( as,8 f8 es4) <as, ges>4 |     % 2
  r8 des,8( as,8 f8 es4) <as, ges>4 |     % 3
  r8 des,8( as,8 f8 es4) <as, ges>4 |     % 4
  r8 des,8( as,8 des8 fes8 as8 des'8) r8 |  % 5
  r8 as,8( fes8 g8 as8 c'8 es'8) r8 |     % 6
  <<
    {
      \voiceOne
      s8 bes4. bes4. bes8 |               % 7
      as2 as4. as8 |                      % 8
      ges4. ges8 f4 s4 |                  % 9
    }
    \new Voice {
      \voiceTwo
      ges,8 as8( ges8 <f as>8 <es ges>8 <des f>8 <c es>8 ges8 |  % 7
      f,8 ges8 f8 <es ges>8 <des f>8 <c es>8 <bes, des>8 f8 |  % 8
      % Slur ends between beat 4 and beat 4.5; set to end on the last chord
      <<
        { es,8 <des f>8 <c es>8 <bes, des>8 <a, c>8 <bes, des>8 <g, bes,>8 <bes, des>8) }
        \new Voice { \voiceFour es,2 f,2 }
      >> |                                % 9
    }
  >> \oneVoice
  % Source prints an eighth rest below the a
  r8 f,8( c8 f8
  <<
    { \voiceOne a8) <ges as>8-.( <f as>8-. <es as>8-.) }
    \new Voice { \voiceTwo r8 s4. }
  >> \oneVoice |                          % 10
  r8 des,8( as,8 f8 es4) <as, ges>4 |     % 11
  r8 des,8( as,8 f8 es4) <as, ges>4 |     % 12
  r8 des,8( as,8 des8 fes8 as8 des'8) r8 |  % 13
  r8 as,8( fes8 g8 as8 c'8 es'8) r8 |     % 14
  <<
    {
      \voiceOne
      r8 des'8( es'8 e'8) f'2 |           % 15
      r8 bes8( b8 c'8) des'2 |            % 16
    }
    \new Voice {
      \voiceTwo
      bes2( as2) |                        % 15
      ges2( f2) |                         % 16
    }
  >> \oneVoice
  <<
    {
      \voiceOne
      es2( as,8) as,8( bes,8 c8 |         % 17
      \voiceTwo
      des8 f8 ges8 g8 as8 ges8 f8 es8) |  % 18
    }
    \new Voice {
      \voiceTwo
      s2 s8 as,4. |                       % 17
      \voiceOne
      s2 as2 |                            % 18
    }
  >> \oneVoice
  r8 des,8( as,8 f8 es4) <as, ges>4 |     % 19
  r8 des,8( as,8 f8 es4) <as, ges>4 |     % 20
  r8 des,8( as,8 des8 fes8 as8 des'8 fes'8) |  % 21
  r8 as,8( fes8 g8 as8 c'8 es'8) r8 |     % 22
  <<
    {
      \voiceOne
      s8 bes4. bes4. bes8 |               % 23
      as2 as4. as8 |                      % 24
      ges4. ges8 f4 s4 |                  % 25
    }
    \new Voice {
      \voiceTwo
      ges,8 as8( ges8 <f as>8 <es ges>8 <des f>8 <c es>8 ges8 |  % 23
      f,8 ges8 f8 <es ges>8 <des f>8 <c es>8 <bes, des>8 f8 |  % 24
      es,8 <des f>8 <c es>8 <bes, des>8
      <<
        { <a, c>8 <bes, des>8 <g, bes,>8 <bes, des>8) }
        \new Voice { \voiceFour f,2 }
      >> |                                % 25
    }
  >> \oneVoice
  r8
  <<
    { \voiceOne f,8( c8 f8 a8) <ges, ges>8-.( <f, f>8-. <es, es>8-.) }
    \new Voice { \voiceTwo f,4. s2 }
  >> \oneVoice |                          % 26
  r8 des,8( as,8 f8 es4) <as, ges c'>4 |  % 27
  r8 des,8( as,8 f8 es4) <as, ges c'>4 |  % 28
  r8 des,8 as,8 f8 <fes, fes>8 as8 des'8 fes'8 |  % 29
  r8 as,8( fes8 g8 as8 c'8 es'8) r8 |     % 30
  <<
    {
      \voiceOne
      r8 des'8( es'8 e'8) f'2 |           % 31
      r8 bes8( b8 c'8) des'2 |            % 32
    }
    \new Voice {
      \voiceTwo
      bes2( as2) |                        % 31
      ges2( f2) |                         % 32
    }
  >> \oneVoice
  r8 es8( eses8 des8) c4( des4) |         % 33
  <ges,, ges,>8 <ges, des>8 <ges, des>8 <f, des>8
  <f, des>8 <es, des>8 <es, des>8 <as,, as,>8 |  % 34
  <as,, as,>8 <f as>8-.( <ges a>8-. <g bes>8-.) <as, ges as>2 |  % 35
  r8 des,8( as,8 f8 es4 <as, ges>4 |      % 36
  <des f>4 <g, bes>4 <ges, ges>4 <as, ges c'>4 |  % 37
  <des ges c'>1) |                        % 38
  R1 |                                    % 39
  <des, as,>2 <des as>2 |                 % 40
  <des as>1\fermata |                     % 41
}

% Editorial playback tempos, since the source gives words only: each
% ritard. slows down until a tempo or the next phrase
midiTempo = {
  s1*9 |                                            % 1-9
  \set Score.tempoWholesPerMinute = #56/4
  s1 |                                              % 10
  \set Score.tempoWholesPerMinute = #66/4
  s1*15 |                                           % 11-25
  s2 s8 \set Score.tempoWholesPerMinute = #56/4 s4. |  % 26
  \set Score.tempoWholesPerMinute = #76/4
  s1*7 |                                            % 27-33
  s8 \set Score.tempoWholesPerMinute = #64/4 s2.. |  % 34
  s1 |                                              % 35
  \set Score.tempoWholesPerMinute = #66/4
  s1 |                                              % 36
  s2 \set Score.tempoWholesPerMinute = #56/4 s2 |   % 37
  s1*4 |                                            % 38-41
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
    \tempo 4 = 66
    % Each piano dynamic applies to both hands.
    \context {
      \PianoStaff
      \consists "Dynamic_performer"
    }
  }
}
