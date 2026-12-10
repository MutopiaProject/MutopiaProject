%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26.0"
\language "english"

\header {
  title = "Mazurka"
  subtitle = "in A Minor"
  composer = "Frederic Chopin (1810-1849)"
  opus = "Opus 7, No 2"
  date = "1830-1832"
  style = "Romantic"
  source = "M. Schlesinger, Paris, 1833 (plate M.S. 1342)"
  % http://www.chopinonline.ac.uk/ocve/browse/pageview/67295/

  maintainer = "Knute Snortum"
  maintainerEmail = "knute (at) snortum (dot) net"
  license = "CC-BY-SA-4.0"

  mutopiatitle = "Mazurka in A Minor"
  mutopiaopus = "Op. 7, No. 2"
  mutopiacomposer = "ChopinFF"
  mutopiainstrument = "Piano"
}

sd = \sustainOn
su = \sustainOff

% Crescendo printed as "cres.", as in the source
cres =
#(make-music 'CrescendoEvent
             'span-direction START
             'span-type 'text
             'span-text "cres.")

% Without this override, the lower voice's G pushes the sixteenth rest
% of bars 33 and 49 up into the beam.
restClearOfBeam = \once \override Rest.staff-position = #1

global = {
  \key a \minor
  \time 3/4
  \accidentalStyle piano
}

% Bars 0 to 16 of the right hand, which the da capo plays once more
rightHandOpening = \relative c'' {
  \partial 4 e4( |
  f8.-> e16 d4 f |
  f2->) e4 |
  % Keeps the slur off the natural of bar 4
  \tuplet 3/2 { d16-\tweak details.accidental-collision #1000 ( e d } cs8 d ds e b |
  d2 c4) |
  \tuplet 3/2 { a8( b a) } gs4-.( a-. |
  b4-.) e2-> |
  % Keeps the slur off the sharp of bar 7
  b8-\tweak details.accidental-collision #1000 ( g e b' ds,4 |
  e2) e'4( |

  %\barNumberCheck 9
  f8. e16 d4 f |
  f2 e4) |
  \tuplet 3/2 { d16( e d } cs8 d ds e b |
  \slashedGrace { b8 } d2-> c4) |
  % Keeps the phrasing slur out of the lower voice of bar 14
  \context Voice = "1" { \tuplet 3/2 { a8(^\( bf a) } g4 a } |
  << { bf4 d\) } \\ { d,4( f) } >> r4\fermata |
  \tag midi { \tempo "a Tempo" 4 = 160 }
  \tag layout { \tempo "a Tempo"}
  <<
    {
      % Keeps the slur off the stem of the G sharp at the line break
      a8.-> gs16 e4-\shape #'(((0 . 0) (0 . 0.6) (0 . 0.9) (0 . 0.5)) ()) ( gs |
      a2)
    }
    \\
    {
      r4 d, d |
      c r
    }
  >>
}

rightHand = {
  \global
  \clef treble
  \tempo "Vivo ma non troppo" 4 = 160

  \repeat segno 2 {
    \volta 1 \repeat volta 2 \rightHandOpening
    % Bars 0 to 16 once, without their repeat, in the da capo
    \volta 2 \unfolded \rightHandOpening
    \volta 2 \fine
    \volta 1 \relative c'' {
      \repeat volta 2 {
        % Keeps the slur off the flat of bar 17
        b4-\tweak details.accidental-collision #1000 ( |

        %\barNumberCheck 17
        c8 d ef4) ef8.( f16 |
        ef2 d4) |
        % Keeps the slur off the flat of bar 19 and the phrasing slur off the
        % flat of bar 23
        c8-\tweak details.accidental-collision #1000 ( d ef4) ef8.-\tweak details.accidental-collision #1000 \( f16 |
        ef2 d4 |
        bf'2 cs,4 |
        a'2 c,4 |
        af'2 b,4 |
        g'4.\) bf,8( a e' |

        %\barNumberCheck 25
        f8 e d4 f) |
        f2( e4) |
        % Keeps the slur off the natural of bar 28
        \tuplet 3/2 { d16-\tweak details.accidental-collision #1000 ( e d } cs8 d ds e b |
        d2 c4) |
        % Keeps the phrasing slur out of the lower voice of bar 30
        \context Voice = "1" { \tuplet 3/2 { a8(^\( bf a) } g4 a } |
        << { bf4\) d } \\ { d,4( f) } >> r4\fermata |
        \tag midi { \tempo "a Tempo" 4 = 160 }
        \tag layout { \tempo "a Tempo"}
        % Keeps the phrasing slur off the stem of the G sharp at the line break
        \context Voice = "1" { a8. gs16 } << { e4-\shape #'(((0 . 0) (0 . 0.6) (0 . 0.9) (0 . 0.5)) ()) \( gs } \\ { d4 d } >> |
        % The endings are inside the repeat because articulate.ly reads the
        % endings of a nested repeat before its body, which would leave the
        % phrasing slur of bar 31 open for the rest of the right hand.
        \alternative {
          { << { a'2\) } \\ { c,4 r } >> }
          { << { a'2. -\tag midi \) } \\ { r4 <cs, e>-.( q-.) } >> | }
        }
      }

      \key a \major
      %\barNumberCheck 33
      % Beam across the rest, as in the source
      << { cs'8[ \restClearOfBeam r16 cs] d4( b } \\ { g4 fs4 f } >> |
      << { gs8. e16 <cs a'>4.) <gs' b>8 } \\ { d4 s2 } >> |
      << { cs'8.( e16) d4-! b( } \\ { g4 fs f } >> |
      << { \tuplet 3/2 { gs8)( fs e) } } \\ { d4 } >> <cs a'>4. <gs' b>8 |
      \tuplet 3/2 { <g cs>8-.( q-. q-.) } <fs d'>4-! <f b> |
      \tuplet 3/2 { <d gs>8\<-.( <d fs>-. <d e>\!-.) } <cs a'>4. <gs' b>8 |
      \tuplet 3/2 { <g cs>8 <g d'> <g e'> } <fs d'>4-! <f b>4-> |
      \tuplet 3/2 { <d gs>8-.( <d fs>-. <d e>-.) } <cs a'>2 |

      %\barNumberCheck 41
      \repeat volta 2 {
        % Beam across the rest, as in the source
        <a' cs>8[ r16 <a cs>] <b d>4-. <gs b>-. |
        \tuplet 3/2 { <a cs>8->( <gs b> <fs a>) } <b d>4-. <gs b>-. |
        % Beam across the rest, as in the source
        <a cs>8[ r16 <a cs>] <b d>4-. <gs b>-. |
        \tuplet 3/2 { <a cs>8->( <gs b> <fs a>) } <fs' fs'>4-. q-. |
        % Beam across the rest, as in the source
        <a, cs>8[ r16 <a cs>] <b d>4-. <gs b>-. |
        \tuplet 3/2 { <a cs>8( <gs b> <fs a>) } <b d>4-. <gs b>-. |
        << { cs8-"ritenuto" ds e2 } \\ { a,4 gs2 } >> |
        << { cs8( ds \grace { fs4 } e4. d8) } \\ { a4 gs2 } >> |

        %\barNumberCheck 49
        % Beam across the rest, as in the source
        << { cs8[ \restClearOfBeam r16 cs]( d4 b } \\ { g4 fs4 f } >> |
        << { gs8. e16 <cs a'>4.) <gs' b>8 } \\ { d4 s2 } >> |
        << { cs'8. e16 d4 b } \\ { g4 fs f } >> |
        << { \tuplet 3/2 { gs8( fs e) } <cs a'>4. <gs' b>8 } \\ { d4 s2 } >> |
        \tuplet 3/2 { <g cs>8-.( q-. q-.) } <fs d'>4 <f b>-> |
        \tuplet 3/2 { <d gs>8( <d fs> <d e>) } <cs a'>4. <gs' b>8 |
        \tuplet 3/2 { <g cs>8-.( <g d'>-. <g e'>-.) } <fs d'>4-! <f b>-> |
      }
      \alternative {
        { \tuplet 3/2 { <d gs>8-.( <d fs>-. <d e>-.) } <cs a'>2 | }
        { \tuplet 3/2 { <d gs>8-.( <d fs>-. <d e>-.) } <cs a'>4 }
      }
    }
  }
  \fine
}

% Bars 10 to 14 and 26 to 30 of the left hand, relative to the A of the
% chord before them
leftHandToFermata = {
  r4 <a c f> <a c e> |
  r4 <e gs d'> q |
  r4 <f a d> <f a c> |
  r4 <f c' ef> q |
  bf2 r4\fermata |
}

% Bars 0 to 16 of the left hand, which the da capo plays once more
leftHandOpening = \relative c' {
  \partial 4 { r4 } |
  r4 <a d f>-.( q-.) |
  r4 <a c f>-.( <a c e>-.) |
  r4 <e gs d'>-.( q-.) |
  r4 a,( <e' c'>) |
  r4 <e c'>( a,) |
  r4 <e' g b>( b) |
  r4 <b g' b> <b fs' b> |
  <e gs b>4 e, r |

  %\barNumberCheck 9
  r4 <a' d f> q |
  \leftHandToFermata
  r4 <e, b'>-.( q-.) |
  <a, e'>4 a,
}

leftHand = {
  \global
  \clef bass

  \repeat segno 2 {
    \volta 1 \repeat volta 2 \leftHandOpening
    % Bars 0 to 16 once, without their repeat, in the da capo
    \volta 2 \unfolded \leftHandOpening
    \volta 2 \fine
    \volta 1 \relative c' {
      \repeat volta 2 {
        r4 |

        %\barNumberCheck 17
        r4 <af c fs>-.( q-.) |
        r4 <g c fs>-.( <g b g'>-.) |
        r4 <af c fs> q |
        r4 <af cf f>-.( <af bf f'>-.) |
        r4 <g bf f'> <g bf e> |
        r4 <g a e'> <fs a ef'> |
        r4 <f af e'> <f af d> |
        r4 <e g d'> <e g cs>( |

        %\barNumberCheck 25
        <d f d'>) <a' d f> q |
        \leftHandToFermata
        r4 <e, b'> q |
      }
      \alternative {
        { <a, e'>4 a,4 }
        { r4 <a' a'> <a a'>~ | }
      }

      \key a \major

      %\barNumberCheck 33
      <a a'>4 d d,( |
      e4) a( e' |
      a4 d,) d,( |
      e4) a( e' |
      a4 d,) d, |
      e4 a e' |
      a4 d, d, |
      e4 a a' |

      %\barNumberCheck 41
      \repeat volta 2 {
        % Beam across the rest, as in the source
        << { cs8[ r16 cs] d4-. b-. } \\ { fs2. } >> |
        << { \tuplet 3/2 { cs'8( b a) } d4-. b-. } \\ { fs2. } >> |
        % Beam across the rest, as in the source
        << { cs'8[ r16 cs] d4-. b-. } \\ { fs2. } >> |
        << { \tuplet 3/2 { cs'8( b a) } <fs, fs'>4 q } \\ { fs'4 s s} >> |
        % Beam across the rest, as in the source
        << { cs'8[ r16 cs] d4-. b-. } \\ { fs2. } >> |
        << { \tuplet 3/2 { cs'8( b a) } d4 b } \\ { fs2.~ } >> |
        << { cs'8 b~ b2 } \\ { fs4 e2~ } >> |
        << { cs'8 b~ <e, b'>2 } \\ { e4 s2 } >> |

        %\barNumberCheck 49
        a4( d, d,) |
        e4( a) e'( |
        a4 d,) d,( |
        e4 a) e'( |
        a4 d,) d,( |
        e4 a) e'( |
        a4 d, d,) |
      }
      \alternative {
        { e4( a) a' | }
        { e,4( a,) }
      }
    }
  }
  \fine
}

% Pedal of bars 0 to 16, which the da capo plays once more
pedalOpening = {
  \partial 4 { s4 } |
  s2. * 8 |

  %\barNumberCheck 9
  s2. * 7 |
  s2
}

pedal = {
  \repeat segno 2 {
    \volta 1 \repeat volta 2 \pedalOpening
    % Bars 0 to 16 once, without their repeat, in the da capo
    \volta 2 \unfolded \pedalOpening
    \volta 2 \fine
    \volta 1 {
      \repeat volta 2 {
        s4 |

        %\barNumberCheck 17
        s2. * 8 |

        %\barNumberCheck 25
        s2. * 7 |
      }
      \alternative {
        { s2 }
        { s2. | }
      }

      %\barNumberCheck 33
      s4-"sempre legato" s2 |
      s2. * 7 |

      %\barNumberCheck 41
      \repeat volta 2 {
        s2. * 3 |
        s4 s2\sd |
        s8 s\su s2 |
        s2. * 3 |

        %\barNumberCheck 49
        s2.-"legato" |
        s2. * 6 |
      }
      \alternative {
        { s2. | }
        { s2 }
      }
    }
  }
}

% Dynamics of bars 0 to 16, which the da capo plays once more
dynamicsOpening = {
  \partial 4 s4 |
  s2.\p |
  s2. |
  s8.\< s16\! s4 s8.\> s16\! |
  s4\> s8. s16\! s4 |
  % Keeps "cres." off the bar line
  s4 s8 s-\tweak bound-details.left.padding #-0.8 \cres s4 |
  s2. |
  s4.\f-"stretto" s8\< s4 |
  s8. s16\! s4 s\p |

  %\barNumberCheck 9
  s8.\> s16\! s2 |
  s8.\> s16\! s2 |
  s8.\< s16\! s2\cres |
  s2. |
  s4-"poco rall." s\< s8. s16\! |
  s2. * 2 |
  s2
}

dynamics = {
  \repeat segno 2 {
    \volta 1 \repeat volta 2 \dynamicsOpening
    % Bars 0 to 16 once, without their repeat, in the da capo
    \volta 2 \unfolded \dynamicsOpening
    \volta 2 \fine
    \volta 1 {
      \repeat volta 2 {
        s4\p |

        %\barNumberCheck 17
        s4 s\< s8. s16\! |
        s8.\> s16\! s2 |
        s4\< s8. s16\! s4\cres |
        s2. |
        \repeat unfold 3 {
          s8\> s s4\! s |
        }
        % Keeps the crescendo apart from the decrescendo
        s4\> s8\! s4-\tweak shorten-pair #'(0.6 . 0) \< s8\! |

        %\barNumberCheck 25
        s2. |
        s4.\> s16\! s s4 |
        s2. * 2 |
        s4-"poco rall." s4\< s8. s16\! |
        s2. |
        s8.\> s16\! s2 |
      }
      \alternative {
        { s2 }
        { s2. | }
      }

      %\barNumberCheck 33
      s4-"dolce" s\> s |
      s4.\< s8\! s4 |
      s4 s\< s\! |
      s16 s16\< s8 s2\! |
      s2-"scherz." s8\> s16. s32\! |
      s2. |
      s4\< s\! s |
      s4 s8.\< s16\! s4 |

      %\barNumberCheck 41
      \repeat volta 2 {
        % Keeps the decrescendo off the f
        s16\f s-\tweak shorten-pair #'(1 . 0) \> s8\!  s4 s |
        s2. * 2 |
        s4 s\fz s\fz |
        s2. * 2 |
        s8\< s\! s2 |
        s8\< s\! s2 |

        %\barNumberCheck 49
        s2.-"dolce" |
        s4\< s4.\! s8 |
        s2. |
        \tuplet 3/2 { s8 s s\< } s4 s\! |
        s2.-"scherz." |
        s4 s4.\< s8\! |
        s2. |
      }
      \alternative {
        { \tuplet 3/2 { s8 s s\< } s2\! | }
        { \tuplet 3/2 { s8\< s s\! } s4 }
      }
    }
  }
}

% Typeset only
\score {
  \keepWithTag layout
  \new PianoStaff \with { instrumentName = "No. 2" }
  <<
    \new Staff = "upper" \rightHand
    \new Dynamics = "dynamics" \dynamics
    \new Staff = "lower" \leftHand
    \new Dynamics = "pedal" \pedal
  >>
  \layout { }
}

\include "articulate.ly"

% Dynamics without text, for the second staff of the MIDI score, so that
% articulate.ly turns each "poco rall." into one tempo change, not two
dynamicsWithoutText =
#(music-filter
  (lambda (m) (not (music-is-of-type? m 'text-script-event)))
  (ly:music-deep-copy dynamics))

% Midi only
\score {
  \keepWithTag midi
  \articulate {
    <<
      \new Staff = "upper" << \rightHand \pedal \dynamics >>
      \new Staff = "lower" << \leftHand \pedal \dynamicsWithoutText >>
    >>
  }
  \midi {
    \context {
      \Staff
      \consists "Dynamic_performer"
    }
    \context {
      \Voice
      \remove "Dynamic_performer"
    }
  }
}
