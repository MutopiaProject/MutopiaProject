%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.26.0"
\language "english"

\header {
  title = "Mazurka"
  subtitle = "in C sharp minor"
  composer = "Frederic Chopin (1810-1849)"
  opus = "Opus 6, No 2"
  date = "1830-1832"
  style = "Romantic"
  source = "M. Schlesinger, Paris, 1833 (plate M.S. 1341)"
  % http://www.chopinonline.ac.uk/ocve/browse/pageview/66606/

  maintainer = "Knute Snortum"
  maintainerEmail = "knute (at) snortum (dot) net"
  license = "CC-BY-SA-4.0"

  mutopiatitle = "Mazurka in C sharp minor"
  mutopiaopus = "Op. 6, No. 2"
  mutopiacomposer = "ChopinFF"
  mutopiainstrument = "Piano"
}

sd = \sustainOn
su = \sustainOff

% Decrescendo printed as "decres", as in the source
decres =
#(make-music 'DecrescendoEvent
             'span-direction START
             'span-type 'text
             'span-text "decres")

% Without this shape, the end of the slur from bar 19 runs through the
% accent at the start of bar 20.
slurShapeC = \shape #'((0 . 0) (0 . 0) (0 . 0) (-0.5 . -0.5)) \etc

% The second list shapes the continuation when the tie from bar 44 is
% broken before bar 45.  Without it, the continuation touches the sharp
% of the E sharp in the lower voice.
tieShape = \shape #'(() ((0 . 0) (0 . 0.6) (0 . 0.8) (0 . 0.2))) \etc

% Without this override, the slur from a grace note to a main note whose
% stem points down crosses that stem.
graceSlurShape = \shape #'((0 . 0) (0 . 0) (0 . 0) (-0.7 . 0.2)) Slur

global = {
  \key cs \minor
  \time 3/4
  \accidentalStyle piano
}

% The right hand repeats its upper voice of bars 1 to 6 in bars 49 to 54,
% and its lower voice of bars 2 to 5 in bars 50 to 53.  The pitches of
% these variables are relative to the note before each use.
openingUpper = {
  gs4-"sotto voce." gs2-> |
  s4 gs2-> |
  gs4 gs2-> |
  gs4 gs2-> |
  gs4-> gs-> gs-> |
  gs4-> gs-> gs-> |
}

openingLower = {
  ds8 bs cs4. s8 |
  s2. |
  \tuplet 3/2 { ds8( fs e) } ds2 |
  s2. |
}

% The manual beams follow the source.  Without them, LilyPond does not
% beam a group that holds a sixteenth rest, beams three eighths together
% in bar 30 and leaves the eighths of bar 40 unbeamed.
rightHand = \relative c'' {
  \global
  \clef treble
  \tempo 4 = 63

  <<
    {
      \openingUpper
      gs4-> gs-> <bs, gs'>8-. <cs gs'>-. |
      % Without this override, the tuplet number covers the middle
      % staccato, because the tuplet bracket does not avoid staccatos
      % inside a slur.
      \once \override TupletNumber.outside-staff-priority = #1
      \tuplet 3/2 { <ds gs>8-.( <fs gs>-. <e gs>-.) } <ds gs>4 % part. measure
    }
    \\
    {
      s2. |
      \openingLower
      ds8( bs \slashedGrace { ds8 } cs8 bs cs as) |
      s2. |
      s2 % partial measure
    }
  >>

  \repeat volta 2 {
    gs'4->( |

    %\barNumberCheck 9
    gs'8)[ r16 a]( fs4. gs8 |
    e8. gs16 cs,4 e |
    gs8)[ r16 a]( fs4) gs-> |
    % Without the _, this slur goes above, over the grace note and the
    % accent.
    \tuplet 3/2 { e8( fs gs)_( } \slashedGrace { gs8 } cs,4.)-> css8( |
    ds8-!)[ r16 e]( cs4. ds8 |
    bs8. ds16 gs,4) a->\trill |
    gs8-![ r16 fs](-"con forza." ds4) gs |
    \acciaccatura { gs8 } cs,2->
  }

  \repeat volta 2 {
    css4 |

    %\barNumberCheck 17
    ds8-.[ r16 fss]( gs4 bs8 ds) |
    ds,8-.[ r16 fss]( gs8 bs ds4) |
    % Without this override, the slur from the A sharp runs through the
    % sharp of the C sharp.
    css8.-> \once \override Slur.details.accidental-collision = #1000 as16( cs4) bs8-\slurShapeC ( gs |
    \tuplet 3/2 { css8)->( as bs) } cs4 bs8 gs |
    ds8-.[ r16 fss]( gs4 bs8 ds) |
    ds,8-.[ r16 fss]( gs8 bs ds4->) |
    css8-> as cs4 bs8 gs( |
    gs'8.) gs,16( gs'8.) gs,16( gs'8.) gs,16( |

    %\barNumberCheck 25
    gs'8.) a16( fs4. gs8 |
    e8. gs16 cs,4 e |
    gs8-!)[ r16 a]( fs4) gs-> |
    \tuplet 3/2 { e8( fs gs) } \acciaccatura { \graceSlurShape gs8 } cs,4.-> css8 |
    ds8-> e-> cs4-> ds-> |
    bs8->[ ds->] gs,-> r a4\trill |
    gs8-![ r16 fs]( ds4) gs |
    \slashedGrace { gs8 } cs,2-> % partial measure
  }

  % Without the ^, "gajo." goes below, between the C sharp and the p.
  % Where the slur is broken before bar 33, the second list of the shape
  % keeps its continuation off the last sharp of the key signature.
  cs4-\shape #'(() ((0.4 . 0) (0 . 0) (0 . 0) (0 . 0))) (^"gajo." |

  %\barNumberCheck 33
  cs'8 ds e4. cs8) |
  % Without this tweak, the accent sits almost against the end of the
  % slur.
  b8( gs e2-\tweak Y-offset -4.5 ->) |
  cs'8( ds e4-.) \slashedGrace { fs8 } e8( cs |
  % Without the ^, this tie goes below and runs into the C sharp of the
  % lower voice in bar 37.
  b8 gs) \context Voice = "1" { e2->^~ } |
  <<
    {
      e8( a gs2) |
      e8( \slashedGrace { b'8 } a8 gs2) |
      e8( a gs4-. gs-.) |
    }
    \\
    {
      cs,4 b b |
      cs4 b b |
      cs4-> b b |
    }
  >>
  << { e8[( a]) } \\ { cs,4 } >> <gs gs'>4-> r |

  %\barNumberCheck 41
  es''8( fss gs4. es8) |
  ds8( bs) gs2-> |
  es'8( fss gs4) \slashedGrace { as8 } gs8( es) |
  % Without the ^, this tie goes below and runs into the sharp of the
  % E sharp of the lower voice in bar 45.
  \context Voice = "1" { ds8( bs gs2)->^\tieShape ~ } |
  <<
    {
      gs8( cs bs2->) |
      gs8 \slashedGrace { ds'8 } cs8 bs2-> |
      gs8( cs bs4-. bs-.) |
      gs8( cs bs4)-> r |

      %\barNumberCheck 49
      \openingUpper
    }
    \\
    {
      es4 ds ds |
      es4-> ds ds |
      es4-> ds ds |
      es4-> ds ds8( cs |

      %\barNumberCheck 49
      bs4) s2 |
      \openingLower
      ds8 bs \slashedGrace { ds8 } cs8 bs cs as |
    }
  >>
  << { gs'4-> gs-> } \\ { s2 } >> <bs, gs'>8-. <cs gs'>-. |
  \tuplet 3/2 { <ds gs>8-.( <fs gs>-. <e gs>-.) } <ds gs>4-. gs->( |

  %\barNumberCheck 57
  gs'8-!)[ r16 a]( fs4. gs8) |
  e8.( gs16 cs,4 e |
  gs8)-.[ r16 a]( fs4 gs->) |
  \tuplet 3/2 { e8( fs gs) } \acciaccatura { \graceSlurShape gs8 } cs,4.-> css8( |
  ds8-!)[ r16 e]( cs4. ds8 |
  bs8. ds16 gs,4 a)\trill |
  % Without the ^, "con forza." goes below the staff, where it can run
  % into the bar line between bars 63 and 64.
  gs8[ r16 fs](^"con forza." ds4) gs-> |
  \slashedGrace { gs8 } cs,2-> gs'4( |

  %\barNumberCheck 65
  gs'8-. a-. fs4-. gs-. |
  e8-. gs-. cs,4-. e-.) |
  % Without this override, the triplet number sits below the beam, on the
  % bottom line of the staff.
  \once \override TupletNumber.outside-staff-priority = #1
  \tuplet 3/2 { gs8[( \slashedGrace { b8 } a r16 gs]) } ds4-! gs-> |
  \acciaccatura { \graceSlurShape gs8 } \tuplet 3/2 { e8( fs gs) } \slashedGrace { gs8 } cs,4. css8 |
  ds8([-. r16 e]-. cs4-. ds-. |
  bs8-.[ r16 ds]-. gs,4) a->(\trill |
  gs8)[ r16-"con forza." a]( ds,4) gs-> |
  \slashedGrace { gs8 } cs,2.->\fermata |
  \fine
}

leftHand = \relative c' {
  \global
  \clef bass

  <<
    {
      bs4 as bs8 cs |
      s2 s8 as |
      \tuplet 3/2 { bs8 cs bs } as4 bs8 cs |
      s2. |
      \tuplet 3/2 { bs8( cs bs) } as4 bs8( cs) |
      s2. |
      \tuplet 3/2 { bs8 cs bs } as4 s |
      s2 % partial measure
    }
    \\
    {
      \repeat unfold 4 { <gs, ds'>4 q2-> | }
      <gs ds'~>4 <gs ds'> q |
      <gs ds'>4 q q |
      <gs ds'>4 q q |
      <gs ds'>4 q % partial measure
    }
  >>

  \repeat volta 2 {
    r4 |

    %\barNumberCheck 9
    bs4-. <gs' ds' fs> q |
    cs,4 <gs' cs e> q |
    bs,4 <gs' ds' fs> q |
    cs,4 <gs' cs e> r |
    fss,4 <ds' a' cs> q |
    gs,4 <ds' fs bs> q |
    gs,4 <ds' fs bs> q |
    cs,4 <cs' gs' e'>\arpeggio
  }

  \repeat volta 2 {
    r4 |

    %\barNumberCheck 17
    gs4 <ds' gs bs> q |
    gs,4 <ds' gs bs> q |
    % The slurs of bars 19, 20 and 23 end on a spacer, so that they reach
    % the G sharp octave of the lower voice, as in the source.
    << { as'2( s4) } \\ { <e gs>4 <ds fss> <gs, gs'>-! } >> |
    << { as'2( s4) } \\ { <e gs>4 <ds fss> <gs, gs'>-! } >> |
    <gs, gs'>4 <ds'' gs bs> q |
    gs,4-. <ds' gs bs> q |
    << { as'2( s4) } \\ { <e gs>4 <ds fss> <gs, gs'>-! } >> |
    R2. |

    %\barNumberCheck 25
    bs4 <gs' ds' fs> q |
    cs,4 <gs' cs e> q |
    bs,4 <gs' ds' fs> q |
    cs,4 <gs' e'> r |
    << { s4 <ds as'> q } \\ { fss,2. } >> |
    % Without this override, the slur cuts the sharp of the B sharp.
    \once \override Slur.details.accidental-collision = #1000
    gs4( <ds' fs bs>) r |
    gs,4 <ds' fs bs> q |
    cs,4 <cs' gs' e'>\arpeggio % partial measure
  }

  r4 |

  %\barNumberCheck 33
  a4 <e' cs'> q |
  e,4 <e' b'> q |
  a,4-. <e' cs'> q |
  e,4 <e' b'> q |
  \repeat unfold 3 { <a, e'>4( <e e'>-. q-.) | }
  << { e'4 } \\ { a,8. b16 } >> cs4-> cs,->-. |

  %\barNumberCheck 41
  r4 <es' gs cs es> q |
  gs,4 <ds' gs bs> q |
  cs4 <es gs cs es> q |
  gs,4-. <ds' gs bs> q |
  <cs gs' cs>4 <gs gs'>(-. q-. |
  <cs gs'>4) <gs gs'>( q |
  <cs gs'>4) <gs gs'> q |
  <cs gs'>4 <gs gs'> <gs gs'> |

  %\barNumberCheck 49
  <<
    {
      s4 as' bs8( cs) |
      s4 s4. as8 |
      \tuplet 3/2 { bs8( cs bs } as4 bs8 cs) |
      s2. |
      \tuplet 3/2 { bs8 cs bs } as4 bs8 cs |
      s2. |
    }
    \\
    {
      <gs, ds'>4 q2-> |
      <gs ds'>4 q2-> |
      <gs ds'>4 q2 |
      <gs ds'>4 q2 |
      <gs ds'>4 q q |
      <gs ds'>4 q q |
    }
  >>
  << { \tuplet 3/2 { bs'8 cs bs } as4 } \\ { <gs, ds'>4 q } >> <gs ds'>4 |
  <gs ds'>4 q r |

  %\barNumberCheck 57
  bs4 <gs' ds' fs> q |
  cs,4 <gs' e'> q |
  bs,4 <gs' ds' fs> q |
  cs,4 <gs' cs e> r |
  fss,4-. <ds' a' cs> q |
  gs,4 <ds' fs bs> q |
  gs,4 <ds' fs bs> q |
  cs,4 <cs' gs' e'>\arpeggio r |

  %\barNumberCheck 65
  bs4 <gs' ds' fs> q |
  cs,4 <gs' cs e> q |
  bs,4 <gs' ds' fs> q |
  cs,4 <gs' cs e> r |
  fss,4-. <ds' a' cs> q |
  % Without this override, the slur runs through the sharp of the
  % B sharp.
  \once \override Slur.details.accidental-collision = #1000
  gs,4(-. <ds' fs bs>) r |
  gs,4-. <ds' fs bs> q |
  cs,4 <cs' gs' e'> r \fine |
}

dynamics = {
  s2.\p-"legato." |
  s2. * 6 |
  s2

  \repeat volta 2 {
    s4 |

    %\barNumberCheck 9
    s2. * 5 |
    s2 s4\f |
    s2. |
    s2
  }

  \repeat volta 2 {
    % Without \whiteout, the bar line between bars 16 and 17 can cut
    % through this text.
    \partial 4 { s4 } -\markup { \whiteout "leggier." } |

    %\barNumberCheck 17
    % Without this override, the white box of the text cuts the bar line
    % between bars 16 and 17 where that bar line ends a system, since the
    % text then reaches the right margin.
    \once \override PianoStaff.SpanBar.layer =
    #(lambda (grob) (if (eqv? (ly:item-break-dir grob) LEFT) 2 0))
    s2. |
    s4. s8\< s s\! |
    s2. * 2 |
    s4. s8\< s s\! |
    s2. |
    s2. |
    \tag layout { s2.-"calando." | }
    \tag midi { \tempo 4 = 50 s4\mf \tempo 4 = 40 s\mp \tempo 4 = 30 s\p | }

    %\barNumberCheck 25
    \tag layout { \tempo "a Tempo." s2. | }
    \tag midi { \tempo 4 = 63 s2. | }
    s2. * 3 |
    s2.\f |
    s2. |
    % Without \whiteout, the bar line between bars 31 and 32 can cut
    % through this text.
    s4. s8-\markup { \whiteout "con forza." } s4 |
    s2 % partial measure
  }

  s4\p |

  %\barNumberCheck 33
  s4\< s8 s\! s4 |
  s2. |
  s4\< s8 s\! s4 |
  s2. |
  s2.\p |
  s8\> s8\! s2 |
  s2. |
  s4 s2\fz |

  %\barNumberCheck 41
  s4\f s4.\> s8\! |
  s2. * 4 |
  s8 s\decres s2 |
  s2. |
  s2 s8 s\! |

  %\barNumberCheck 49
  s2. |
  % Without \whiteout, the bar line between bars 50 and 51 can cut
  % through this text.
  s2 s4-\markup { \whiteout "sempre legato." } |
  s2. * 6 |

  %\barNumberCheck 57
  s2.\p |
  s2. * 6 |
  s2 s4\p |

  %\barNumberCheck 65
  s2.-"rubato." |
  s2. * 3 |
  s2.\f |
  s2. * 3 |
}

% Pedal of bars 17 to 20, which bars 21 to 24 repeat
pedalA = {
  s2\sd s4\su |
  s2\sd s4\su |
  s2. * 2 |
}

% Pedal of bars 25 to 28, which bars 33 to 36 repeat
pedalB = \repeat unfold 4 { s2\sd s8 s\su | }

pedal = {
  s2. * 7 |
  s2

  \repeat volta 2 {
    s4 |

    %\barNumberCheck 9
    \repeat unfold 4 { s2\sd s4\su | }
    s2\sd s8 s\su |
    s4\sd s\su s |
    s4.\sd s8\su s4 |
    s4\sd s8 s\su
  }

  \repeat volta 2 {
    s4 |

    %\barNumberCheck 17
    \pedalA
    \pedalA

    %\barNumberCheck 25
    \pedalB
    s2. * 2 |
    s2\sd s4\su |
    s4\sd s8 s\su % partial measure
  }

  s4 |

  %\barNumberCheck 33
  \pedalB
  s2. * 3 |
  s4 s2\sd |

  %\barNumberCheck 41
  s2 s4\su |
  \tag layout { s2.\sd | }
  \tag midi { s2\sd s8 s\su | }
  s2. * 6 |

  %\barNumberCheck 49
  s2. * 8 |

  %\barNumberCheck 57
  s2\sd s4\su |
  s2. * 7 |

  %\barNumberCheck 65
  \repeat unfold 3 { s2\sd s4\su | }
  s2\sd s8\su s |
  s2\sd s8 s\su |
  s4\sd s8 s\su s4 |
  s2\sd s4\su |
  \tag layout { s2\sd s4 | }
  \tag midi { s2\sd s4\su | }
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
}

\include "articulate.ly"

% Midi only
\score {
  \keepWithTag midi
  \articulate {
    <<
      \new Staff = "upper" << \rightHand \pedal \dynamics >>
      \new Staff = "lower" << \leftHand \pedal \dynamics >>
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
