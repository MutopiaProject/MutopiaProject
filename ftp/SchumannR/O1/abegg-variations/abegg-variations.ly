\version "2.26.0"

\header {
  title = "Variations on the Name Abegg"
  dedication = "Dedicated to Countess Pauline von Abegg"
  mutopiacomposer = "SchumannR"
  opus = "Op. 1"
  mutopiainstrument = "Piano"
  date = "1830"
  source = "Breitkopf & Härtel, 1887"
  style = "Romantic"
  maintainer = "Yiyu Zhou"
  license = "CC0-1.0"
  moreInfo = "The theme spells the name Abegg in notes: A, B flat (B in German), E, G, G.  The source is the edition of Clara Schumann in Robert Schumanns Werke, series VII, number 39 (plate R.S. 39).  The metronome marks of variations 1 to 3 are in parentheses in the source."
}

% Crescendo or diminuendo spanner with the words of the source, such as
% "poco crescendo" or "perdendosi"
crescText =
#(define-event-function (text) (markup?)
   (make-music 'CrescendoEvent 'span-direction START 'span-type 'text
               'span-text text))
dimText =
#(define-event-function (text) (markup?)
   (make-music 'DecrescendoEvent 'span-direction START 'span-type 'text
               'span-text text))

% Key, meter, tempo, section headings and repeats, up to the Finale.  The
% metronome marks of variations 1 to 3 are in parentheses in the source,
% as LilyPond prints a metronome mark without text.  LilyPond also puts the
% marks after "Animato.", "Cantabile." and "Vivace." in parentheses, which
% the source does not.
global = {
  \key f \major
  \time 3/4
  \sectionLabel "Thema"
  \tempo "Animato." 4 = 108
  \partial 4
  s4 |  % 0
  s2.*8 \section |  % 1-8
  s2.*8 \section |  % 9-16
  s2.*8 \section |  % 17-24
  s2.*7 |  % 25-31
  s2 s8 \section
  \sectionLabel "Var. 1"
  \tempo "" 4 = 104
  \repeat volta 2 {
    s8 |  % 32
    s2.*15 |  % 33-47
    s2 s8
  }
  \repeat volta 2 {
    s8 |  % 48
    s2.*7 |  % 49-55
    \alternative {
      { s2 s8 }  % 56
      { s2 }  % 56
    }
  }
  \section
  \sectionLabel "Var. 2"
  \tempo "" 4 = 112
  s4 |  % 56
  s2.*8 \section |  % 57-64
  s2.*8 \section |  % 65-72
  \repeat volta 2 {
    s2.*7 |  % 73-79
    \alternative {
      { s2. | }  % 80
      { s2 }  % 81
    }
  }
  \section
  \sectionLabel "Var. 3"
  \tempo "" 4 = 80
  s4 |  % 81
  s2.*16 \section |  % 82-97
  \repeat volta 2 {
    s2.*7 |  % 98-104
    \alternative {
      { s2. | }  % 105
      { s2 }  % 106
    }
  }
  \section
  \key aes \major
  \time 9/8
  \tempo "Cantabile." 8 = 126
  \partial 4.
  s4. |  % 106
  s8*9*13 \section |  % 107-119
  \key f \major
  s8*9*5 |  % 120-124
  % Measured part and cadenza of the last bar of the Cantabile
  s8*6 s32*93 \section
  \sectionLabel "Finale alla Fantasia"
  \time 6/8
  \tempo "Vivace." 4. = 80
  \partial 4.
  s4.
}

upper = {
  <a' a''>4\mf( |  % 0
  <bes' bes''>4 <e'' e'''> <g'' g'''> |  % 1
  <g'' g'''>2->) <gis' gis''>4( |  % 2
  <a' a''>4 <c'' c'''> <f'' f'''> |  % 3
  <f'' f'''>2->) <fis' fis''>4( |  % 4
  <g' g''>4 <bes' bes''> <d'' d'''> |  % 5
  <d'' d'''>2->) <e' e''>4( |  % 6
  <f' f''>4 <a' a''>\> <c'' c'''> |  % 7
  <c'' c'''>2->)\! <a' a''>4\arpeggio( |  % 8
  <bes' bes''>4\arpeggio\pp <e'' e'''>\arpeggio <g'' g'''>\arpeggio->) |  % 9
  <g'' g'''>2\arpeggio-> <gis' gis''>4( |  % 10
  <a' a''>4 <c'' c'''> <f'' f'''>->) |  % 11
  <f'' f'''>2-> <fis' fis''>4( |  % 12
  <g' g''>4 <bes' bes''> <d'' d'''>-> |  % 13
  <d'' d'''>2->) <e' e''>4( |  % 14
  <f' f''>4\> <a' a''> <c'' c'''>->)\! |  % 15
  <c'' c'''>2-> <g'' g'''>4->( |  % 16
  <g'' g'''>4\mf <e'' e'''> <bes' bes''> |  % 17
  <a' a''>2) <a'' a'''>4->( |  % 18
  <a'' a'''>4 <f'' f'''> <d'' d'''> |  % 19
  % "cre - scen - do" from beat 1 of bar 20 to beat 2 of bar 21
  <c'' c'''>2)\cresc \ottava #1 <c''' c''''>4->( |  % 20
  <c''' c''''>4 <a'' a'''> <f'' f'''>\! |  % 21
  <d'' d'''>2) <d''' d''''>4->( |  % 22
  % Hairpin ends under the last eighth of the bar
  <d''' d''''>4\> <bes'' bes'''> \after 8 \! <g'' g'''>4 \ottava #0 |  % 23
  <f'' f'''>2) <g'' g'''>4\arpeggio->( |  % 24
  <g'' g'''>4\arpeggio\pp-> <e'' e'''>\arpeggio <bes' bes''>\arpeggio |  % 25
  <a' a''>2\arpeggio) <a'' a'''>4->( |  % 26
  % "poco cre - scen - do" from beat 1 of bar 27 to beat 2 of bar 28
  <a'' a'''>4->\crescText "poco crescendo" <f'' f'''> <d'' d'''> |  % 27
  <c'' c'''>2) \ottava #1 <c''' c''''>4->(\! |  % 28
  <c''' c''''>4-> <a'' a'''> <f'' f'''> |  % 29
  <d'' d'''>2) <d''' d''''>4->( |  % 30
  <d''' d''''>4->\> <bes'' bes'''> <g'' g'''>\! \ottava #0 |  % 31
  % Two quarters and an eighth rest fill five eighths of the bar; the
  % eighth pickup of Var. 1 completes it.
  <f'' f'''>4) <a c' f'>4\arpeggio-> r8  % 32
  \repeat volta 2 {
    \clef bass <c es a>8\mf-"energico"\( |  % 32
    % 8va sign printed directly above the last chord
    <c e bes>8-"legato"\< \clef treble <c' es' a'> <c' e' bes'> <c'' es'' a''> <c'' e'' bes''> \ottava #1 <c''' es''' a'''>\!( |  % 33
    << { \voiceTwo c'''16 bes''' g'''\sf e''' } \new Voice { \voiceOne s8 c''''8 } >> \oneVoice \ottava #0 c'''16 bes'' g''\> e'' c''8)\)\! \clef bass <d f b>8\mf\( |  % 34
    % 8va sign printed directly above the last chord
    <c f c'>8\< \clef treble <d' f' b'> <c' f' c''> <d'' f'' b''> <c'' f'' c'''> \ottava #1 <d''' f''' b'''>\!\) |  % 35
    c'''16-.\f f'''' c'''' a''' f''' c''' a'' f'' << { \voiceOne fis''16-> a''\> c''' es'''~ } \new Voice { \voiceTwo r16 a''8. } >> \oneVoice |  % 36
    << { \voiceOne es'''16\p d''' cis''' d''' g'''8-> g''' g''' g''' } \new Voice { \voiceTwo g''4->~ g''16-1 gis''-2 a''-1 bes''-2 b''-1 c'''-2 cis''' d'''-1 } >> \oneVoice |  % 37
    << { \voiceOne g'''8 g'''\cresc c'''' c'''' c'''' c'''' } \new Voice { \voiceTwo f'''16 e''' dis''' e''' c'''-> cis''' d''' dis''' e''' f''' fis''' g''' } >> \oneVoice |  % 38
    << { \voiceOne c''''8 c'''' f'''' f'''' f''''\f f'''' } \new Voice { \voiceTwo bes'''16 a''' gis''' a''' f''' fis''' g''' gis''' a''' bes''' b''' d''''-3 } >> \oneVoice |  % 39
    << { s8 } \new Voice { \voiceOne e''''8 } \new Voice { \voiceTwo c''''8 } >> \ottava #0 c''16( e'' g''\> c''' e''' g''' \ottava #1 fis''' es''''-> es''' c''''->\! |  % 40
    % Naturals on e'''' and e''' are courtesy naturals after bar 40
    % pp printed under the second and third sixteenths; read as the downbeat
    % Accents of bars 41-43 printed between the staves; read as right hand's
    g'''16-2->\pp e'''' e''' e'''-2 c'''' c''' c'''-2 g''' g''-> g'' e''' e'' |  % 41
    \ottava #0 e''16-> c''' c'' c'' g'' g' g' e'' e' e' c'' c') |  % 42
    % "cre" printed from the second sixteenth of beat 3; read as beat 3
    f'16-2->( c'' c' a'-2 f'' f' c''-2 a'' a'->\cresc f'' c''' c'' |  % 43
    \ottava #1 a''16 f''' f'' c''' a''' a'' f''' c'''' c''' a''' f'''' f''') |  % 44
    % Naturals on d'''' and b''' in beat 3 of the upper voice are courtesy naturals
    % "dimi" printed from the second sixteenth of beat 2; read as beat 2
    << { \voiceTwo as'''16-2\f( f'''' e'''' es'''' d''''-1\dim des''''-3 c'''' b''' as'''-3 d''' g'''-2 f'''-1 } \new Voice { \voiceOne r4 f''''4-5-> d''''8-5 b'''8-4 } >> \oneVoice |  % 45
    % Natural on e''' and flat on bes''' in beat 1 are courtesy signs
    << { \voiceTwo e'''16-2 bes''' a''' as'''\! g'''-1 ges'''-3 f''' e''' des'''-2 g''-1 c'''-2 bes''-1 } \new Voice { \voiceOne c''''4-5 c''''4-5-> g'''8-5 e'''8-4 } >> \oneVoice |  % 46
    << { \voiceTwo c'''16-2\pp f''' a''-1 ges''-2 f''-1 d''' f'' des'' \ottava #0 c''-1 a'' c'' bes' } \new Voice { \voiceOne s16 a'''8 s16 s16 f'''8 s16 s16 c'''8 s16 } >> \oneVoice |  % 47
    % No bar check: the repeat sign falls after five of the six eighths of bar 48
    << { \voiceTwo a'16-1 f'' a'-1 f'-2) } \new Voice { \voiceOne s16 a''8 s16 } >> \oneVoice <a c'>4\arpeggio-> r8  % 48
  }
  \repeat volta 2 {
    % In bars 48 and 49 the up stems of the paired heads (c and a, g and e)
    % touch only the upper head; the lower head belongs to the sixteenths.
    \ottava #1 << { \voiceTwo a'''16 <c''' fis'''> } \new Voice { \voiceOne c''''8\sf } >> \oneVoice |  % 48
    % Source: the 8va ends with a hook over the first g''', so the c after it
    % reads c'', which breaks the descending octaves; Peters extends the 8va
    % over it.  Read c''' under the 8va.
    % Fingering "4-5" with an arc over the repeated g' is a finger substitution
    << { \voiceTwo g'''16 c''' \ottava #0 a''16 <c'' fis''> g'' c'' a' <c' fis'> g' f'-3 e'-2 d'-1( } \new Voice { \voiceOne g'''8 c'''8\sf g''8 c''8\sf g'8-4 g'8-\finger "4-5"-> } >> \oneVoice |  % 49
    % The descending line runs from the upper staff (cis' bes) into the lower
    % staff under one slur and is written as one cross-staff voice.
    % The long arc over the melody is a phrasing slur from cis'16 to d'' in
    % bar 51.  LilyPond cannot end a slur in another voice, so it starts here
    % on e'8, the first note of the melody voice.  The short slur from e' to
    % g' is printed below it.
    << { \voiceTwo cis'16-3 bes-2 \change Staff = "lower" a16 e cis bes, a,-1 g, e,-1 cis, bes,, a,,) \change Staff = "upper" } \new Voice = "p03s5mel" { \voiceOne s8 e'8-1\p\<\(( g'8-2)-"marcato" bes'8\!\cresc <a' cis''>4-> } \new Voice = "p03s5in" { \voiceTwo s8 r8 g'4 <a' cis''>8 g'8( } >> \oneVoice |  % 50
    % The sharp of cis''' in beat 1.5 (printed c'' under the 8va) also holds
    % for cis'' in beat 2.5, at the same staff position.
    << { \voiceTwo s8 \ottava #1 cis'''16 <g'' e'''> d''' f'' \ottava #0 cis'' <g' e''> d'' e' f' g' } \context Voice = "p03s5mel" { \voiceOne d''8-.\) a'''8\sf f'''8 a''8\sf f''8 b'8( } \context Voice = "p03s5in" { \voiceTwo f'8) } >> \oneVoice |  % 51
    % c''', e''' and g''' of beat 3 are tied over the bar line into the chord
    % of bar 53; tieWaitForNote lets each tie wait for its note.
    << { \voiceTwo as'16\dim f' e' g' bes'\! des'' e'' g'' \voiceOne \ottava #1 \set tieWaitForNote = ##t bes''16 c'''~ e'''~ g'''~ } \context Voice = "p03s5mel" { \voiceOne c''4) s2 } \new Voice { \voiceTwo s2 r16 c'''8. } >> \oneVoice |  % 52
    % The slashed grace notes before bar 118 have no slur in the source, so
    % they are \slashedGrace rather than \acciaccatura, which adds one.
    % "leggiero" printed from the last sixteenth of beat 2; read as beat 3
    << { \voiceTwo <c''' e''' g'''>16 \unset tieWaitForNote c'''8\< f'''16 b''8 \after 16 \! d'''8 e'''16.-1 des'''32-2 c'''16.-1 bes''32-2 } \context Voice = "p03s5mel" { \voiceOne c''''8 c''''8 b'''16 as''' g''' f''' \slashedGrace a'''8-4 g'''8-3-"leggiero" \slashedGrace f'''8-4 e'''8-3 } >> \oneVoice |  % 53
    % Natural on the grace note d''' in beat 1 is a courtesy natural
    % The slur is printed from the stem of bes''4 to the last sixteenth; it
    % starts here on d'', struck with bes'', to stay in one voice.  Fingering
    % "4" over "1" at beat 2: 4 on bes'', 1 on d''.
    << { \voiceTwo a''16. ges''32 f''16. es''32-2 d''16-1\f( g'' bes'' cis''' d'''-1 g''' bes''' cis'''') } \new Voice { \voiceOne \slashedGrace d'''8 c'''8 \slashedGrace bes''8 a''8 bes''4-4 s4 } >> \oneVoice |  % 54
    % Natural on c'''' in beat 1 is a courtesy natural; natural on f''' in
    % beat 3 cancels the fis''' of beat 1.
    << { \voiceOne d''''8.\ff c''''16-5 a'''8.-4 g'''16-5 f'''8.-4 e'''16-4 } \new Voice { \voiceThree s16 fis'''16-> g''' s16 s16 dis'''16-> e''' s16 s16 des'''16-3-> c'''-1 s16 } \new Voice { \voiceTwo r16 e'''8. r16 c'''8. r16 bes''8.-2 } >> \oneVoice |  % 55
    \alternative {
      {
        % No bar check: the repeat sign falls after five of the six eighths of bar 56
        \ottava #0 f'''16( c''' a'' a''') <a c' f'>4\arpeggio\fz r8  % 56
      }
      {
        f'''16( c''' a'' a''') <a c' f'>4\arpeggio\fz  % 56
      }
    }
  }
  << { \voiceOne a'4( } \new Voice { \voiceTwo r16 <c' ees'>8 <c' ees'>16 } >> \oneVoice |  % 56
  << { \voiceOne bes'4 b'4 c''4 } \new Voice { \voiceTwo r16 <c' e'>8 <c' e'>16 r16 <d' f'>8 <d' f'>16 r16 <c' f'>8 <c' f'>16 } >> \oneVoice |  % 57
  << { \voiceOne cis''4\cresc d''4 c''4 } \new Voice { \voiceTwo r16 <e' g'>8 <e' g'>16 r16 <f' aes'>8 <f' aes'>16 r16 <e' g'>8 <e' g'>16 } >> \oneVoice |  % 58
  << { \voiceOne c''4\!) d''4->\f( bes'4 } \new Voice { \voiceTwo r16 <f' a'>8 <f' a'>16 r16 <d' a'>8 <d' a'>16 r16 <d' g'>8 <d' g'>16 } >> \oneVoice |  % 59
  << { \voiceOne c''4-> a'4 g'4-> } \new Voice { \voiceTwo r16 <c' g'>8 <c' g'>16 r16 <c' f'>8 <c' f'>16 r16 <a cis'>8 <a cis'>16 } >> \oneVoice \clef bass |  % 60
  << { \voiceOne f'4\dim ees'4 d'4\! } \new Voice { \voiceTwo r16 <a d'>8 <a d'>16 r16 <f a>8 <f a>16 r16 <f bes>8 <f bes>16 } >> \oneVoice |  % 61
  << { \voiceOne c'4 bes4 b4 } \new Voice { \voiceTwo r16 <d fis>8 <d fis>16 r16 <d g>8 <d g>16 r16 <d aes>8 <d aes>16 } >> \oneVoice |  % 62
  << { \voiceOne <bes c'>4\< \after 8. \> <bes c'>4\! \after 8. \! <bes c'>4 } \new Voice { \voiceTwo r16 <c g>8 <c g>16 r16 <c fis>8 <c fis>16 r16 <c g>8 <c g>16 } >> \oneVoice |  % 63
  << { \voiceOne c'4-"poco ritenuto" \after 8. \> f'4) } \new Voice { \voiceTwo r16 <f a>8 <f a>16 r16 <a c'>8 <a c'>16 } >> \oneVoice \clef treble << { \voiceOne a'4\pp( } \new Voice { \voiceTwo r16 <c' ees'>8 <c' ees'>16 } >> \oneVoice |  % 64
  << { \voiceOne bes'4-"sempre tenuto" b'4 c''4 } \new Voice { \voiceTwo r16 <c' e'>8 <c' e'>16 r16 <d' f'>8 <d' f'>16 r16 <c' f'>8 <c' f'>16 } >> \oneVoice |  % 65
  << { \voiceOne cis''4 d''4 c''4 } \new Voice { \voiceTwo r16 <e' g'>8 <e' g'>16 r16 <f' aes'>8 <f' aes'>16 r16 <e' g'>8 <e' g'>16 } >> \oneVoice |  % 66
  << { \voiceOne c''4) d''4( bes'4 } \new Voice { \voiceTwo r16 <f' a'>8 <f' a'>16 r16 <d' a'>8 <d' a'>16 r16 <d' g'>8 <d' g'>16 } >> \oneVoice |  % 67
  << { \voiceOne c''4 a'4 g'4 } \new Voice { \voiceTwo r16 <c' g'>8 <c' g'>16 r16 <c' f'>8 <c' f'>16 r16 <a cis'>8 <a cis'>16 } >> \oneVoice \clef bass |  % 68
  << { \voiceOne f'4 ees'4 d'4 } \new Voice { \voiceTwo r16 <a d'>8 <a d'>16 r16 <f a>8 <f a>16 r16 <f bes>8 <f bes>16 } >> \oneVoice |  % 69
  << { \voiceOne c'4 bes4 b4) } \new Voice { \voiceTwo r16 <d fis>8 <d fis>16 r16 <d g>8 <d g>16 r16 <d aes>8 <d aes>16 } >> \oneVoice |  % 70
  << { \voiceOne <bes c'>4\<( <bes c'>4\! \after 8. \! <bes c'>4\> } \new Voice { \voiceTwo r16 <c g>8 <c g>16 r16 <c fis>8 <c fis>16 r16 <c g>8 <c g>16 } >> \oneVoice |  % 71
  << { \voiceOne \after 8. \> <a c'>4-"poco ritenuto" <a c'>4) f'4\p( } \new Voice { \voiceTwo r16 <c f>8 <c f>16 r16 <c f>8 <c f>16 r16 <a c'>8 <a c'>16 } >> \oneVoice |  % 72
  \repeat volta 2 {
    << { \voiceOne e'4 \after 16 \< d'4 \after 8. \! cis'4 } \new Voice { \voiceTwo r16 <g bes>8 <g bes>16 r16 <f b>8 <f b>16 r16 <e a>8 <e a>16 } >> \oneVoice |  % 73
    << { \voiceOne \after 8. \! d'4\< dis'4 e'4 } \new Voice { \voiceTwo r16 <f gis>8 <f gis>16 r16 <fis a>8 <fis a>16 r16 <g a>8 <g a>16 } >> \oneVoice |  % 74
    << { \voiceOne f'4) cis'4( d'4 } \new Voice { \voiceTwo r16 <f a>8 <f a>16 r16 <g bes>8 <g bes>16 r16 <f a>8 <f a>16 } >> \oneVoice |  % 75
    << { \voiceOne c'4 bes4) b4( } \new Voice { \voiceTwo r16 <d a>8 <d a>16 r16 <d g>8 <d g>16 r16 <d f>8 <d f>16 } >> \oneVoice |  % 76
    << { \voiceOne c'4\dimText "poco a poco" b4 c'4 } \new Voice { \voiceTwo r16 <c f>8 <c f>16 r16 <d f>8 <d f>16 r16 <c f>8 <c f>16 } >> \oneVoice |  % 77
    << { \voiceOne b4\< \after 16 \> c'4\! \after 8. \! b4) } \new Voice { \voiceTwo r16 <d f>8 <d f>16 r16 <d f>8 <d f>16 r16 <d f>8 <d f>16 } >> \oneVoice |  % 78
    << { \voiceOne <bes c'>4->\decresc <bes c'>4-> <bes c'>4-> } \new Voice { \voiceTwo r16 <c g>8 <c g>16 r16 <c fis>8 <c fis>16 r16 <c g>8 <c g>16 } >> \oneVoice |  % 79
    \alternative {
      {
        << { \voiceOne <a c'>4\> \after 16 \! <a c'>4 f'4\p } \new Voice { \voiceTwo r16 <c f>8 <c f>16 r16 <c f>8 <c f>16 r16 <a c'>8 <a c'>16 } >> \oneVoice |  % 80
      }
      {
        << { \voiceOne <a c'>4\pp <a c'>4 } \new Voice { \voiceTwo r16 <c f>8 <c f>16 r16 <c f>8 <c f>16\fermata } >> \oneVoice  % 81
      }
    }
  }
  \clef treble
  \tuplet 3/2 8 { fis'16\mf-"corrente"( g' a' bes' c'' d'' } |  % 81
  \tuplet 3/2 8 { e''16 g'') c''( des'' bes'') a'( bes' g'') fis'( g' a'\cresc bes' c'' d'' e'' f'' g'' a'') } |  % 82
  \tuplet 3/2 8 { c'''16 e'' g'' bes'' c''' d''' \ottava #1 dis''' e''' f''' fis''' g''' a''' bes''' b''' c'''' cis'''' d'''' e''''\! } |  % 83
  % Source: "rf" (rinforzando), encoded as \rfz
  % Three accents printed between the staves; read as right hand's
  % The accented gis''', d''' and gis'' also have a flagless stem up; read as
  % eighths, as in Peters.
  << { \voiceTwo \tuplet 3/2 8 { f''''16\rfz c'''' a''' gis'''-> d'''' b''' c'''' a''' f''' d'''-> gis''' f''' a''' f''' c''' \ottava #0 gis''-> d''' b'' } } \new Voice { \voiceOne s8 gis'''8 s8 d'''8 s8 gis''8 } >> \oneVoice |  % 84
  \voiceOne \tuplet 3/2 8 { c'''16 a'' f'' c''' <f'' a''> c'' a''\dim <c'' f''> a' f''\! <a' c''> f' c'' <f' a'> c' a'( <c' f'> a } \oneVoice |  % 85
  % Slur from bar 85 (a', last group) continues to e''' at the end of bar 87
  \tuplet 3/2 8 { g'16->-"con accuratezza" d' ees' e' f' fis' g' gis' a' bes' b' c'' cis'' d'' dis'' e'' f'' fis'' } |  % 86
  \tuplet 3/2 8 { g''16 c'' cis'' d'' dis''\cresc e'' f'' fis'' g'' gis''\! a'' bes'' b'' c''' cis''' d''' dis''' e''') } |  % 87
  % Source: "rf" (rinforzando), encoded as \rfz
  % The 8va sign stands over the f'' that ends the second group and is read
  % as starting there.  The rf, printed between the staves at beat 2, is read
  % as the right hand's (on f''''), though it could be the left hand's.  The
  % slur into bar 89 starts near f'' of the fifth group and is read as
  % starting on it; it could start on the aes'' before it.
  \tuplet 3/2 8 { f'''16 c''' a'' aes'' des''' \ottava #1 f'''( f''''\rfz) b''' aes''' f''' d''' b'' \ottava #0 aes'' f''( d'' b' aes' f' } |  % 88
  \tuplet 3/2 8 { c''16) g'( gis' a' bes' b' c''\> cis'' d'' dis'' e'' f'' } << { \voiceTwo \tuplet 3/2 8 { fis''16 g'' a'' bes'' c'''\! d''') } } \new Voice { \voiceOne c'''8 } >> \oneVoice |  % 89
  % pp printed under the second eighth (c'' to des''); read as starting on des''
  \ottava #1 << { \voiceOne \tuplet 3/2 8 { e'''16 g''' c''' } } \new Voice { \voiceTwo c'''8 } >> \oneVoice \tuplet 3/2 8 { des'''16\pp bes''' a'' bes'' g''' fis'' g'' a'' bes'' c''' d''' e''' f''' g''' a''' } |  % 90
  \tuplet 3/2 8 { c''''16\cresc bes''' g''' e''' c''' d''' dis''' e''' f''' fis''' g''' a''' bes''' b''' c'''' cis'''' d'''' e''''\! } |  % 91
  \tuplet 3/2 8 { f''''16\sf c'''' a''' gis''' b'''\> d'''' c'''' a''' f''' } << { \voiceTwo \tuplet 3/2 8 { bes'''16 e'''' e''' a''' d'''' d''' g'''\! c'''' c''' } } \new Voice { \voiceOne bes'''8 a''' g''' } >> \oneVoice |  % 92
  << { \voiceTwo \tuplet 3/2 8 { f'''16 bes''' bes'' e''' a''' a'' d''' g''' g'' c''' f''' f'' b'' f''' f'' c''' f''' f'' } } \new Voice { \voiceOne f'''8 e''' d''' c''' b'' c''' } >> \oneVoice |  % 93
  \tuplet 3/2 8 { d'''16 g'' gis'' a'' bes'' b'' c''' cis''' d''' dis''' e''' f''' fis''' g''' gis''' a''' bes''' b''' } |  % 94
  % "crescendo" ends at the sf of bar 96
  \tuplet 3/2 8 { c''''16 c''' cis''' d'''\cresc dis''' e''' f''' fis''' g''' gis''' a''' bes''' b''' c'''' cis'''' d'''' dis'''' e'''' } |  % 95
  % Each sf prints between the staves on the beat, with an accent over
  % the left hand's low octave.
  \tuplet 3/2 8 { f''''16\sf c'''' a''' f'''-1 f'''-2 c'''-1 c''''\sf a''' f''' c'''-1 c'''-2 a''-1 a'''\sf f''' c''' a'' a'' f'' } \ottava #0 |  % 96
  % Source (both copies): f''' with three ledger lines; Peters prints f''
  % "con forza" begins at the a of beat 1.5, right of the high f''' whose
  % ledger lines fill the space above beat 1, and is read as starting there.
  % The upper staff prints an eighth rest after the left hand's a'' (under
  % c'''), besides the left hand's eighth rest in the lower staff at beat
  % 3.5; it is read as a rest of the lower layer of the upper staff.
  % 8va and slur from a''' continue into bar 98
  f'''8\sf \tuplet 3/2 8 { a16->-"con forza" c' f' } r8 \voiceOne \tuplet 3/2 8 { a'16-> c'' f'' r16 c''' f''' } << { \ottava #1 \tuplet 3/2 8 { a'''16( g''' f''' } } \new Voice { \voiceTwo r8 } >> \oneVoice |  % 97
  \repeat volta 2 {
    \ottava #1
    \tuplet 3/2 8 {
      e'''16\f f''' g''') g''( bes'' c'''-3 des'''-2-^ e''' g''')
      g''( bes'' c'''-3 des'''-2-^ e''' g''') g''( bes'' f'''
    } |  % 98
    \tuplet 3/2 8 {
      e'''16 dis''' e''' e'''' cis'''' g''') e'''-1\>( cis'''-3 e'''-5
      \ottava #0 e''-1 cis''-3 e''-5) e' cis' e' a b cis'\!
    } |  % 99
    \tuplet 3/2 8 {
      d'16\p a' fis' a( c' ees' d' a' fis') a( c' ees' d' a' fis') a c' ees'
    } |  % 100
    \tuplet 3/2 8 {
      d'16( f' aes'\cresc b'-1 d'' f'' aes'' f''-1 aes''-2 b''-1 d''' f'''
      \ottava #1 aes''' cis'''-2 d''' f''' aes'''-3 b'''-1)
    } |  % 101
    \slashedGrace d''''8
    \tuplet 3/2 8 {
      f''''16\sf e'''' d'''' c'''' bes'''-2 d'''' g''' e'''-2 c'''' c''' bes''-2 d'''
      \ottava #0 g'' e'' c''' c'' d'' e''
    } |  % 102
    \tuplet 3/2 8 {
      f''16 a'' bes'' \ottava #1 c''' f''' a''' c''''\cresc bes''' a'''
      \slashedGrace bes'''8 a'''16 g''' f'''
      \slashedGrace g'''8 f'''16 e''' d'''
      \slashedGrace e'''8 d'''16 c''' b''
    } |  % 103
    \slashedGrace c'''8
    \tuplet 3/2 8 {
      a'''16\sf r16 f'''16 \ottava #0 c''' a'' f'' c'' c''' a'' f'' c'' a'
      c'' g' e' c' bes-2 g-1
    } |  % 104
    \alternative {
      {
        \tuplet 3/2 8 {
          f16-2( f-1 a f'-5 f'-1 a' f'' f'' a'' f''' f''' a''')
        }
        \ottava #1 f''''8\sf \tuplet 3/2 { a'''16 g''' f''' } \ottava #0 |  % 105
      }
      {
        \tuplet 3/2 { f16( a c' } f'32 a' c'' f'' <f'' a'' c''' f'''>8)\arpeggio r8  % 106
      }
    }
  }
  <d'' d'''>4.-"non troppo lento" |  % 106
  <ees'' ees'''>4.\< \ottava #1 <aes'' aes'''>4. \after 8 \! <c''' c''''>4. |  % 107
  % Source: half notes without dots; Peters: dotted halves
  <f''' f''''>2.\f \after 8 \! <ees''' ees''''>4.\> |  % 108
  <des''' des''''>4( \ottava #0
  <<
    {
      \voiceOne s16 f'''8-5-> f'''->\dim f'''-> bes''8-5->
      bes''8-> bes''-> bes''16->~\!
    }
    \new Voice {
      \voiceTwo des'''16 c'''-2
      ces'''16-1 bes''-2 a''-1 aes''-2 g''-4 ges''-3
      f''16-2 e''-1 ees''-2 d''-1 des''-2 c''-1
    }
  >> \oneVoice |  % 109
  <<
    { \voiceOne bes''16) r16 r4 r4 r8 ees''4.( }
    \new Voice {
      \voiceTwo
      \slashedGrace c''8 bes'2.~-\finger "1212"\startTrillSpan bes'4.
    }
  >> \oneVoice |  % 110
  % The slur from ees'' in bar 110 ends on aes'' in bar 112.  The trill's
  % wavy line runs from bar 111 to the first beat of bar 114, so the lower
  % voice stays one voice until then.
  <<
    {
      \voiceOne
      d''4.\< f''4.\! aes''4.-> |  % 111
      \after 8 \> aes''2.->) d''4.\!( |  % 112
      ees''4.\< g''4.\! bes''4.-> |  % 113
      bes''4.->)
    }
    \new Voice {
      \voiceTwo
      \slashedGrace ces''8 bes'2.~\startTrillSpan bes'4. |  % 111
      \slashedGrace ces''8 bes'2.~ bes'4. |  % 112
      \slashedGrace c''8 bes'2.~ bes'4. |  % 113
      \afterGrace bes'4. { a'16\stopTrillSpan bes' }
    }
  >> \oneVoice
  \tuplet 11/12 { b'32( c'' des'' d'' ees'' e'' f'' fis'' g'' aes'' a'' }
  \tuplet 10/16 {
    bes''32\crescText "poco cresc." b'' c''' des''' d'''
    ees'''64 ees''' ees''' ees''' ees'''
  } |  % 114
  % The slur over the run from bar 114 ends on g''16; the poco cresc. from
  % bar 114 ends at the first hairpin.
  ees'''16-.\> g'''-. f'''-. ees'''-. d'''-. c'''-.\!
  bes''16\> a'' c''' bes'' aes'' g'')
  e''32( f'' e'' f'' e'' f'' e''\! f'' aes''16.-.) g''32( |  % 115
  % Three layers keep each tie into bar 117 in one voice: c'' comes from the
  % upper line, aes' from the lower one.
  <<
    {
      \voiceOne
      bes'4)( c''16 d'' ees''8) r8 r8 des''4-> c''8~ |  % 116
      c''4. s4.
    }
    \new Voice {
      \voiceTwo
      % Source: half note without dot; Peters: dotted half
      bes'2.-^ \slashedGrace a'8 aes'4.~ |  % 116
      aes'4. bes'4.
    }
    \new Voice {
      \voiceThree
      s2. s4. |  % 116
      f''2.
    }
  >> \oneVoice
  \clef bass
  \tuplet 8/8 { a,32\(( c ees f ges a c' ees'-"riten. quasi") }
  \clef treble
  \tuplet 5/4 { f'32( ges' a' c'' ges''\)) } |  % 117
  % Bar 118 is in a voice of its own: the trill spanner otherwise triggers
  % the cyclic-dependency error of LilyPond 2.26 once the voice crosses
  % staves.
  \new Voice {
    f''4. \grace { e''32 f'' e'' f'' e'' f'' } bes''4\cresc bes''16-> b''16->
    \acciaccatura c'''8 b''4.\!\startTrillSpan |  % 118
    \grace { ais''32\stopTrillSpan b'' }
  }
  c'''4.~-"accelerando"
  c'''16( g'' e'' c'' g' e'
  aes'16-> f' des' ces' \change Staff = "lower" aes f \change Staff = "upper" |  % 119
  \change Staff = "lower" e16 g \change Staff = "upper" c' e'
  \change Staff = "lower" ges \change Staff = "upper" ees'
  \change Staff = "lower" f16 aes \change Staff = "upper" des' f' aes aes'
  b16 d' f' b' f' f'') |  % 120
  e'16( g' c'' e'' ges' ees'') f'( aes' des'' f'' aes' aes'')
  b'( d'' f'' b'' f'' f''') |  % 121
  e''16(\cresc g'' c''' e''' ges'' ees''')
  \ottava #1 f''( aes'' des''' f''' aes'' aes''')
  b''( d''' f''' b''' f'''\! f'''') |  % 122
  % Source: no natural before b'' (both copies; natural before e''' instead);
  % Peters and the parallel bar 124 have b natural.
  e'''16( e'''' b'''-^ e'''' c'''' g''') e'''(\f c'''' fis'''-^ c'''' g''' e''')
  c'''( g''' dis'''-^ g''' e''' c''') \ottava #0 |  % 123
  g''16 e''' b''-^( e''' c''' g'') e'' c''' fis''-^( c''' g'' e'')
  c'' g'' dis''-^( g'' e'') c''( |  % 124
  g'16 e'' b'-^ e'' c'' bes' g' e' c' \change Staff = "lower" bes g e)
  % Free cadenza in place of the last three eighths of the bar
  \cadenzaOn
  c,16( bes, c e
  <<
    { \voiceOne a8-> c'16 \change Staff = "upper" e'16 }
    \new Voice { \voiceTwo s8 bes8 }
    % Spacer voice in the upper staff for the text between the staves
    \new Voice { \change Staff = "upper" s8. s16-"molto lento" }
  >> \oneVoice
  << { \voiceOne a'8-> c''16 e'' } \new Voice { \voiceTwo s8 bes'8 } >> \oneVoice
  << { \voiceOne a''8-> c'''16 e''' } \new Voice { \voiceTwo s8 bes''8 } >> \oneVoice
  a'''32 g''' fis''' g'''\< a''')
  % The left hand plays three quarters under each half note, so the tied
  % half notes are stretched by 3/2 to keep the staves together.
  \scaleDurations 3/2 { g'''2\!\startTrillSpan~ g'''2\> }
  \grace { fis'''32\stopTrillSpan g'''\! a''' }
  g'''4\fermata
  \cadenzaOff  % 125
  <<
    {
      \voiceOne a'4\p-"semplice"( a'8 |  % 125
      bes'4\crescText "e tutto crescendo" bes'8 b'4 b'8\! |  % 126
      c''4->) r8 d''4\f( c''8 |  % 127
      bes'4\> b'8 c''4 bes'8\! |  % 128
      a'4)  % 129 (beat 1; the bar continues after the voices)
    }
    \new Voice {
      \voiceTwo ees'4 ees'8 |  % 125
      e'4 e'8 f'4 f'8 |  % 126
      f'4 f'8 a'4 a'8 |  % 127
      g'4 aes'8 g'4 e'8 |  % 128
      f'4  % 129 (beat 1)
    }
  >> \oneVoice
  r8 \ottava #1 ees''''16\pp d'''' f'''' ees'''' d'''' c'''' |  % 129
  bes'''16\crescText "poco cresc." a''' c'''' bes'''\! a''' g'''
  f''' e''' g''' f''' e''' d''' \ottava #0 |  % 130
  c'''16 b'' d''' c''' bes'' a'' d''' cis''' ees''' d''' c''' a'' |  % 131
  bes''16 a'' c''' bes'' g'' d'' c'' b' d'' c'' bes' g' |  % 132
  a'16 gis' a' bes' f' a'
  % The first note of each group from here on also has a stem of its own
  % (a held quarter, printed without a dot).
  <<
    {
      % Accent printed between the staves, read on ees'4; it may belong to the bass a4
      \voiceOne ees'16( a' gis' a'\crescText "poco crescendo" bes' a' |  % 133
      e'16 bes' a' bes' c'' bes'\! f' b' ais' b' c'' b' |  % 134
      f'16 c'' b' c'' d'' c'' a' d'' cis'' d'' e'' d'' |  % 135
      d''16 g'' fis'' g'' a'' g'' g'' c''' b'' c''' d''' c''') |  % 136
    }
    \new Voice {
      \voiceTwo ees'4-> s8 |  % 133
      e'4-> s8 f'4-> s8 |  % 134
      f'4-> s8 a'4-> s8 |  % 135
      d''4-> s8 g''4-> s8 |  % 136
    }
  >> \oneVoice
  \ottava #1
  <<
    {
      \voiceOne c'''4 s8 s4. |  % 137
      e'''4 s8 s4. |  % 138
      g'''4 s8 s4. |  % 139
      a'''4 s8 s4. |  % 140
    }
    \new Voice {
      \voiceTwo c'''16\mf( f''' e''' f''' g''' f''' d''' cis''' e''' d''') g''8-> |  % 137
      e'''16( a''' gis''' a''' bes''' a''' f''' e''' g''' f''') d'''8-> |  % 138
      g'''16( c'''' b''' c'''' d'''' c'''' a'''\f gis''' bes''' a''') f'''8-> |  % 139
      a'''16( d'''' cis'''' d'''' ees'''' d'''' bes''' a''' c'''' bes''') g'''8-> |  % 140
    }
  >> \oneVoice
  % Natural printed above the second prall: its upper note is f natural
  \ottava #1 bes'''16\p e'''' g''' bes'''\prall a''' g''' fis''' c'''' c''' ees'''\prall-\markup \natural d''' c''' \ottava #0 |  % 141
  % Flats printed above both pralls: upper notes bes'' and ees''
  b''16 f''' f'' aes''\prall-\markup \flat g'' f'' e''\> bes'' bes' des''\prall-\markup \flat c'' bes'\!~ |  % 142
  bes'16 a' c'' e'' f'' a'' \ottava #1 c'''\< e''' f''' a''' c'''' e''''\! |  % 143
  \ottava #1 f''''16 e'''' ees'''' d'''' des'''' c'''' b''' bes''' a''' aes'''\dim g''' ges''' |  % 144
  f'''16 a''' aes'''\! g''' ges''' f''' e''' ees''' d''' des''' c''' b'' \ottava #0 |  % 145
  bes''16( e''' ees''' d''' des''' c''' b''\pp bes'' a'' aes'' g'' ges'') |  % 146
  f''8-. r8 r8 r4 a'16\p( a'' |  % 147
  % Low notes of the octave pairs also carry eighth stems (second voice)
  << { \voiceTwo bes'16 bes'' b' b''\< c'' c''' d'' d''' e'' e''' f''\! f''') } \new Voice { \voiceOne bes'8 b' c'' d'' e'' f'' } >> \oneVoice |  % 148
  % Hairpin printed below the lower staff (bars 149-150); kept in the upper part
  \acciaccatura g''8 g'''8-. r8 r8 << { \voiceTwo a'16( a''\< bes' bes'' b' b'' } \new Voice { \voiceOne a'8 bes' b' } >> \oneVoice |  % 149
  \ottava #1 << { \voiceTwo c''16 c''' d''\! d''' e'' e''' f'' f''' g'' g''' gis'' gis''') } \new Voice { \voiceOne c''8 d'' e'' f'' g'' gis'' } >> \oneVoice |  % 150
  \acciaccatura a''8 a'''8-. r8 r8 << { \voiceTwo a''16 a''' b'' b''' cis''' cis'''' } \new Voice { \voiceOne a''8 b'' cis''' } >> \oneVoice |  % 151
  % "crescendo" without dashes: ended by the ff in bar 154
  \ottava #1 \acciaccatura d'''8 <d''' d''''>4\cresc \acciaccatura e'''8 <e''' e''''>8 \acciaccatura f'''8 <f''' f''''>4. |  % 152
  \acciaccatura d'''8 <d''' d''''>4 \acciaccatura e'''8 <e''' e''''>8 \acciaccatura f'''8 <f''' f''''>4. |  % 153
  % 8va ends after the sixth sixteenth
  d'''16 d'''' f''' bes''' aes''' f''' \ottava #0 d'''\ff bes'' aes'' f'' d'' bes' |  % 154
  aes'16 r16 r8 r8 <d' f' gis'>4.-> |  % 155
  % a' (a flagged sixteenth, stem up) resolves the gis' of bar 155; the run
  % below it carries the slur, which begins between the heads of cis' and
  % a' and is read as starting on cis'.
  << { \voiceTwo cis'16( d' e' fis' gis' a' } \new Voice { \voiceOne a'16 } >> \oneVoice b' cis'' d'' e''\cresc fis'' gis'' |  % 156
  % "cre - scen - do" ends under d''''; 8va from the seventh sixteenth
  a''16 b'' cis''' d''' e''' fis''' \ottava #1 gis''' a''' b''' cis'''' d''''\! dis'''') |  % 157
  % The 8va line runs to the last bar line of the source page without a
  % hook, and the next page begins loco an octave lower, so the 8va ends
  % here.
  e''''16\ff-5 cis''''-4 a'''-2 e'''-1 d'''-2\sf gis''' a''' e''' cis''' a'' gis''\sf d''' \ottava #0 |  % 158
  e'''16 cis''' a'' e'' d''-^ gis'' a'' e'' cis'' a' gis'-^ d'' |  % 159
  e''16 cis'' a' e'\dim d'-^ gis' a' e' cis' a gis-^ d' \clef bass |  % 160
  e'16\p\< cis' a\! e\> gis d'\! e'\< cis' a\! e\> gis d'\! |  % 161
  e'16\pp\< cis' a\! e\> gis d'\! e'\< cis' a\! e\> gis d'\! |  % 162
  % Slur starts at the eighth e' and covers the run
  << { \voiceTwo a16(\< bes b c' cis' d'\! } \new Voice { \voiceOne e'8 } >> \oneVoice
  \clef treble dis'16 e' f' fis'\> g' gis'\! |  % 163
  a'16-"poco ritenuto" gis' a' gis' a' gis' a' gis' a' gis' a' gis' |  % 164
  a'16 gis' a' gis' a' gis') \acciaccatura bes'8 a'16\p-"a tempo"( ees' gis' ees' a' ees' |  % 165
  \acciaccatura c''8 bes'16 e' a' e' bes' e'
  <<
    {
      \voiceTwo b'16 f' r16 f' b' f' |  % 166
      c''16 f' b' f' c'' f' c'' a' ees'' a' d'' a' |  % 167
      % The dots over the first and seventh notes are read as staccato; they may
      % instead only mark the melody.
      d''16-. g' bes' g' bes' g' bes'-. g' des'' g' c'' g' |  % 168
    } \new Voice {
      \voiceOne s8 f''4->( |  % 166
      % One curve joins f''4. and f''8 with no note between them; read as a tie
      \acciaccatura d''8 f''4.)~ f''8 a''4-> |  % 167
      s8 g''4-> s8 g''4-> |  % 168
    }
  >> \oneVoice
  <<
    {
      \voiceTwo c''16-. f' a' f' a' f' r16 c' c'' c' r16 c' |  % 169
      r16 d' d'' d' r16 d' r16 e' e'' e' r16 e' |  % 170
      r16 f' f'' f' r16 f' r16 g' g'') g' r16 g' |  % 171
    } \new Voice {
      \voiceOne s8 f''4-> e'4-> f'8 |  % 169
      fis'4-> g'8 gis'4-> a'8 |  % 170
      a'4-> bes'8 b'4-> c''8 |  % 171
    }
  >>
  <<
    { \voiceOne a''4( b'8 bes' e'' g'' }
    \new Voice { \voiceTwo a''16\> a' c'' a' b' aes' bes'\! g' e'' g' g'' g' }
  >> \oneVoice |  % 172
  <<
    {
      \voiceOne a''4) b'8\pp( bes' e'' g'' |  % 173
      a''4) a''8( f'' c'') a''8( |  % 174
      e''8 c'') a''8( f'' c'') a''8 |  % 175
      c''8 a''-> cis'' a''-> d'' a''-> |  % 176
    } \new Voice {
      \voiceTwo a''16 a' c'' a' b' aes' bes' g' e'' g' g'' g' |  % 173
      a''16 a' gis' a' a'' a' f'' a' c'' a' a'' a' |  % 174
      e''16 a' c'' a'\cresc a'' a' f'' a' c'' a' a'' a' |  % 175
      c''16 a' a'' a' cis'' a' a''\! a' d'' a' a'' a' |  % 176
    }
  >> \oneVoice
  <<
    {
      \voiceOne dis''8 bes''-> ees'' b''-> dis'' bis''->(
    } \new Voice {
      \voiceTwo dis''16 a' bes'' bes' ees'' bes' b'' b' dis'' b' bis'' bis'
    }
  >> \oneVoice |  % 177
  << { \voiceOne cis'''8) } \new Voice { \voiceTwo cis''8 } >> \oneVoice
  b16( cis' eis' gis' b'\ff b'' b' cis'' eis'' gis'') |  % 178
  \ottava #1 b''16 b''' gis''' eis''' cis''' b''
  \ottava #0 gis'' eis'' cis'' b' gis' eis' |  % 179
  ais'16\mf( e' dis' a' gis' d' cis' g' fis' c'\cresc b f' |  % 180
  e'16 bes g ees' d' g bes cis' c' g a c') |  % 181
  \clef bass d'16\f aes g des'( c' ges eis b ais e\dim dis a |  % 182
  gis16 d b, gis e b, aes\> f c aes f des)\! |  % 183
  a16\p-"legatissimo"( c ees fis g d des e f c f c' |  % 184
  bes16 e aes b c' g bes cis' d' g\cresc bes f' |  % 185
  e'16 g \clef treble ees' fis' g' d' des' e' f' c' f' c'' |  % 186
  bes'16 e' aes' b' c'' g' bes' cis'' d'' g' bes' f'') |  % 187
  dis''16( e'' g' a' bes' c''-1 des''-^ e''-4 g''-1 a'' bes'' c''' |  % 188
  cis'''16-^ g''' e''' cis''' bes'' g'' e''\> cis''-4 bes' g' e'-3 cis')\! |  % 189
  % ff printed under the fifth note (f'); Peters has it on the downbeat
  d'16-1( d'' d'-1 e' f'\ff g'-1 aes'-^ b' d'' e'' f'' g'' |  % 190
  % The slur ends on the last note, short of the bar line
  gis''16-^ d''' b'' gis'' f'' d'' b'\> gis' f' d' b gis)\! |  % 191
  % The short arc over the first two notes starts at the first note and is
  % read as a slur of its own; it may instead continue the slur of bar 191,
  % which stops short of the bar line.
  a16( a') cis'\mf( g' f' d' e' bes' a' f' gis' d'' |  % 192
  c''16 a' b' f'' e'' c'' cis'' g'' f'' d'' e'' bes'' |  % 193
  % The new slur starts over the fourth note in both copies; in bar 192 it
  % starts on c sharp, the third note.
  a''16\cresc f''-1) cis''-2 a''( f'' d'' e''-> c''' a'' f'' gis'' e''' |  % 194
  c'''16-> a'' b'' g''' e''' c''' \ottava #1 cis'''-> a''' f''' d''' e''' c'''' |  % 195
  % ff printed under the tenth and eleventh notes; Peters has it on the downbeat
  a'''16) f'''( b''' f'''' c'''' f''' b''' f'''' c'''' f''' b'''\ff f'''' |  % 196
  c''''16 f''' b''' f'''' c'''' f''' b''' f'''' c'''' f''' b''' f'''') |  % 197
  % "ad libitum" starts over this chord and runs across the bar line; it may
  % be meant for bar 199.
  <f''' c''''>8-. \ottava #0 r8 r8 <a ees' fis'>4.-"ad libitum" |  % 198
  % Ad libitum, unmeasured: the source prints whole notes and quarter rests
  % in five columns, each given the time of a whole note, before the a tempo
  % upbeat.  In the third column the source prints a rest for each lower
  % voice, one above the other; the rest of the bes voice stands for both.
  \cadenzaOn
  <<
    { \voiceOne g'1~ g'1->~ g'1->~ g'1->\fermata \scaleDurations 4/1 { r4\fermata } }
    \new Voice { \voiceThree e'1~ e'1 s1*3 }
    \new Voice { \voiceTwo bes1 \scaleDurations 4/1 { r4 r4 } s1*2 }
  >> \oneVoice
  \cadenzaOff
  \partial 4.
  << { \voiceOne a'4-.\p-"a tempo"( a'8-. } \new Voice { \voiceTwo ees'4 ees'8 } >> \oneVoice |  % 199
  << { \voiceOne bes'4-. bes'8-. b'4-.\cresc f''8-. } \new Voice { \voiceTwo e'4 e'8 f'4 f'8 } >> \oneVoice |  % 200
  % "ritenuto" is printed under the lower staff
  << { \voiceOne c''4->) r8 d''4-.( d''8-.\!-"ritenuto" } \new Voice { \voiceTwo f'4 f'8 a'4 a'8 } >> \oneVoice |  % 201
  % Source: the last chord has no flag (BSB the same); Peters prints an
  % eighth, as the lower staff has; read <bes' c'' g''>8
  <bes' d''>4-. <bes' d'' bes''>8-.\arpeggio <a' c'' a''>4-.\arpeggio <bes' c'' g''>8-.\arpeggio |  % 202
  % "pp a tempo vivacissimo" begins under the rest; put on the next note
  <a' c'' f''>4\arpeggio) r8 \ottava #1 ees''''16\pp-"a tempo vivacissimo"( d'''' f'''' ees'''' d'''' c'''' |  % 203
  % 8va line ends with this bar
  bes'''16 a''' c'''' bes''' a''' g''' f''' e''' g''' f''' e''' d''' \ottava #0 |  % 204
  % Slur from bar 203 runs on
  c'''16 b'' d''' c''' bes'' a'' d''' cis''' ees''' d''' c''' a'' |  % 205
  bes''16 a'' c''' bes'' g'' d'' c'' b' d'' c'' bes' g' |  % 206
  << { \voiceOne a'16 gis' bes' a' f' a') r16 a' gis' a' bes' a' } \new Voice { \voiceTwo s4. ees'4-> ees'8 } >> \oneVoice |  % 207
  << { \voiceOne r16 bes' a' bes' c'' bes' r16 b' ais' b' c'' b' } \new Voice { \voiceTwo e'4-> e'8 f'4-> f'8 } >> \oneVoice |  % 208
  << { \voiceOne r16 c'' b' c'' d'' c'' r16 d'' cis'' d'' e'' d'' } \new Voice { \voiceTwo f'4.->-"ten." a'4-> a'8 } >> \oneVoice |  % 209
  << { \voiceOne r16 g'' fis'' g'' a'' g'' r16 c''' b'' c''' d''' c''' } \new Voice { \voiceTwo d''4-> d''8 g''4-> g''8 } >> \oneVoice |  % 210
  \ottava #1
  << { \voiceOne r16 f'''( e''' f''' g''' f''' d'''16 cis''' e''' d''' g''8) } \new Voice { \voiceTwo c'''4-> c'''8 d'''16 s16 s4 } >> \oneVoice |  % 211
  << { \voiceOne r16\f a'''( gis''' a''' bes''' a''' f'''16 e''' g''' f''' d'''8) } \new Voice { \voiceTwo e'''4-> e'''8 f'''16 s16 s4 } >> \oneVoice |  % 212
  << { \voiceOne r16\ff c'''' b''' c'''' d'''' c'''' a'''16 gis''' bes''' a''' f'''8 } \new Voice { \voiceTwo g'''4-> g'''8 a'''16 s16 s4 } >> \oneVoice |  % 213
  g'''16\pp( fis''' a''' g''') d'''8-. g'''16( fis''' a''' g''') des'''8-. |  % 214
  g'''16 fis''' a''' g''' c'''8-. f'''4-\finger "2-1"( f''''8) |  % 215
  fis'''16 a''' g''' d''' d''''8-. fis'''16 a''' g''' des''' des''''8-. |  % 216
  fis'''16 a''' g''' c''' c''''8-. gis'''16 bes''' a''' f''' f''''8-. |  % 217
  d''''16\mf( cis'''' e'''' d'''' b''' g''' des'''' c'''' ees'''' des'''' bes''' g''' |  % 218
  bes'''16 a''' c'''' bes''' g''' e''' a''' gis''' bes''' a''' f''' c''') |  % 219
  \ottava #0
  d'''16\dim( cis''' e''' d''' b'' g'' des''' c''' ees''' des''' bes'' g'' |  % 220
  bes''16 a'' c''' bes'' g'' e'' a'' gis'' bes'' a'' f'' c'') |  % 221
  d''16\p( cis'' e'' d'' b' g' des'' c'' ees'' des'' bes' g' |  % 222
  bes'16 a' c'' bes' g' e' a' gis' bes' a' f' c') |  % 223
  \clef bass
  d'16\pp( cis' e' d' b g des'\dimText "perdendosi" c' ees' des' bes g |  % 224
  bes16 a c' bes g e g fis a g e c) |  % 225
  f16( e f c a, c e dis e bes, g, bes, |  % 226 ("sino al" printed in the perdendosi dashes)
  f16\ppp e f c a, c e dis e bes, g, bes, |  % 227
  f16 e f c a, c e dis e bes, g, bes,) |  % 228
  <a, f>8 r8 r8 \clef treble <e' c''>8-. r8 r8 |  % 229
  <a f'>8-. r8 r8\fermata  % 230
  \fine
}

lower = {
  \clef bass
  r4 |  % 0
  c8 <bes c' e'> <bes c' e'> <bes c' e'> <bes c' e'> <bes c' e'> |  % 1
  c8 <bes c' e'> <bes c' e'> <bes c' e'> <bes c' e'> <bes c' e'> |  % 2
  f8 <a c' f'> <a c' f'> <a c' f'> <a c' f'> <a c' f'> |  % 3
  a,8 <a c' f'> <a c' f'> <a c' f'> <a c' es'> <a c' es'> |  % 4
  bes,8 <g bes d'> <g bes d'> <g bes d'> <g bes d'> <g bes d'> |  % 5
  c8 <g bes c'> <g bes c'> <g bes c'> <g bes c'> <g bes c'> |  % 6
  f8 <a c'> <a c'> <a c'> <a c'> <a c'> |  % 7
  f8 <a c' f'> <a c' f'> <a c' f'> <a c' f'> <a c' f'> |  % 8
  <c c'>8 <bes e'> <bes e'> <bes e'> <bes e'> <bes e'> |  % 9
  <c c'>8 <bes e'> <bes e'> <bes e'> <bes e'> <bes e'> |  % 10
  <f f'>8 <a c'> <a c'> <a c'> <a c'> <a c'> |  % 11
  <a, a>8 <f c'> <f c'> <f c'> <es c'> <es c'> |  % 12
  <bes, bes>8 <d g d'> <d g d'> <d g d'> <d g d'> <d g d'> |  % 13
  <c c'>8 <g bes e'> <g bes e'> <g bes e'> <g bes c'> <g bes c'> |  % 14
  <f, f>8 <c a c'> <c a c'> <c a c'> <c a c'> <c a c'> |  % 15
  % Natural sign before the fifth eighth: b, not bes
  <f, f>8 <a c' f'> <a c' f'> <a c' f'> <g b f'> <g b f'> |  % 16
  c8 <g c' e'> <g c' e'> <g c' e'> <g c' e'> <g c' e'> |  % 17
  cis8 <a e' g'> <a e' g'> <a e' g'> <a e' g'> <a e' g'> |  % 18
  d8 <a d' f'> <a d' f'> <a d' f'> <a d' f'> <a d' f'> |  % 19
  e8 <bes c' g'> <bes c' g'> <bes c' g'> <bes c' g'> <bes c' g'> |  % 20
  f8 <a c' f'> <a c' f'> <a c' f'> <a c' f'> <a c' f'> |  % 21
  b,8-> <g d' f'> <g d' f'> <g d' f'> <g d' f'> <g d' f'> |  % 22
  c8 <bes d'> <bes d'> <bes d'> <bes e'> <bes e'> |  % 23
  % Natural sign before the fifth eighth: b, not bes
  f,8 <a c' f'> <a c' f'> <a c' f'> <g b f'> <g b f'> |  % 24
  <c c'>8 <g e'> <g e'> <g e'> <g e'> <g e'> |  % 25
  <cis cis'>8 <a e' g'> <a e' g'> <a e' g'> <a e' g'> <a e' g'> |  % 26
  <d d'>8 <a f'> <a f'> <a f'> <a f'> <a f'> |  % 27
  <e e'>8 <bes c' g'> <bes c' g'> <bes c' g'> <bes c' g'> <bes c' g'> |  % 28
  <f f'>8 <c' a'> <c' a'> <c' a'> <c' a'> <c' a'> |  % 29
  % Naturals before both notes of the first eighth; flat before the A of the second
  <b, b>8\sustainOn <aes f'> <aes f'> <aes f'> <aes f'> <aes f'>\sustainOff |  % 30
  <c c'>8 <bes d'> <bes d'> <bes d'> <bes e'> <bes e'> |  % 31
  <a f'>4 <f, c>4\arpeggio r8  % 32
  \repeat volta 2 {
    <fis,, fis,>8( |  % 32
    <g,, g,>8 <fis, fis> <g, g> \clef treble <fis fis'> <g g'> <fis' fis''> |  % 33
    <g' g''>8) bes''16( g'' e'' c'' bes' g' e'8) \clef bass <gis,, gis,>8( |  % 34
    <a,, a,>8 <gis, gis> <a, a> \clef treble <gis gis'> <a a'> <gis' gis''> |  % 35
    <a' a''>8) r8 r4 <c' es' a'>4 \clef bass |  % 36
    % <bes d'> printed with an up stem (eighth, beamed to g') and a down stem (quarter)
    << { \voiceOne s8 r8 <bes d'>8 g'8 s4 } \new Voice { \voiceTwo bes,8 g4. g,8-. <b f'>8 } \new Voice { \voiceFour s4 <bes d'>4 s4 } >> \oneVoice |  % 37
    << { \voiceOne c8-.( \clef treble r8 <e' g'>8 c''8 bes8-.) <g' c''>8 } \new Voice { \voiceTwo s8 c'4.-> s4 } >> \oneVoice |  % 38
    << { \voiceOne a8-.( r8 <f' a'>8 c''8) s4 } \new Voice { \voiceTwo s8 c'4.-> \clef bass f8-. <a f'>8 } >> \oneVoice |  % 39
    c4\<( \grace { e8 g } e'8-.\!) r8 <c fis a>4 |  % 40
    << { \voiceOne <g bes>4 <bes c' e'>4 <bes c' g'>4\sustainOn } \new Voice { \voiceTwo c2 r4 } >> \oneVoice |  % 41
    << { \voiceOne <bes c' g'>2 \after 8. \sustainOff gis4( } \new Voice { \voiceTwo r2 r4 } >> \oneVoice |  % 42
    << { \voiceOne a4\arpeggio\sustainOn <a c'>4 <a f'>4) } \new Voice { \voiceTwo <f, c>4\arpeggio r4 r4 } >> \oneVoice |  % 43
    << { \voiceOne <a f'>2 \after 8. \sustainOff r4 } \new Voice { \voiceTwo R2. } >> \oneVoice |  % 44
    % Source ties d'8 (beamed, stem up) to a hollow d'2 with a down stem, and f'8
    % (beamed) to a dotted f'4. with a down stem; each tie is kept in one voice here.
    << { \voiceOne b,8 \clef treble s8\< s8\! as'8-^ \after 8 \! b'4\> } \new Voice { \voiceTwo s8 d'8~ d'2 } \new Voice { \voiceFour s4 f'8~ f'4. } \new Voice { \voiceTwo s2 s8 g'8 } >> \oneVoice \clef bass |  % 45
    % The hairpin of bar 46 is printed under the lower staff (left hand only);
    % the short ">" after it, at beat 3, is an accent on e'4.
    % Source ties g8 (beamed, stem up) to a hollow g2 with a down stem, and bes8
    % (beamed) to a dotted bes4. with a down stem; each tie is kept in one voice here.
    << { \voiceOne r8 s8\< s8 des'8\! e'4-> } \new Voice { \voiceTwo c8 g8~ g2 } \new Voice { \voiceFour s4 bes8~ bes4. } \new Voice { \voiceTwo s2 s8 c'8 } >> \oneVoice |  % 46
    % Source prints f' (beat 2.5) and c' (beat 3) as quarters with up stems;
    % written here as tied eighths in chords to keep the slur in one voice.
    % Natural on g (beat 3.5) is a courtesy natural
    << { \voiceOne f,8 \clef treble c''8( bes'8 f'8->~ <c'->~ f'>8 <c'~ e'>8 } \new Voice { \voiceTwo s8 es'8 d'8 <bes des'>8 a8 g8 } >> \oneVoice |  % 47
    << { \voiceOne <c' f'>8) } \new Voice { \voiceTwo f8 } >> \oneVoice r8 \clef bass <f, c f>4\arpeggio r8  % 48
  }
  \repeat volta 2 {
    \clef treble dis'''8( |  % 48
    % Slur printed as two curves, one above and one below the octave
    e'''8) dis''8( e''8) \clef bass dis'8( e'8) <bes,, bes,>8->( |  % 49
    <a,, a,>8->) s8 s2 |  % 50
    d,16-3 f, a, cis-3 d f a-3 cis' d'16-. r16 <des, des>8->( |  % 51
    % Hairpins and "marcato" are printed under the lower staff (left hand only)
    % Source ties g8 (beamed, stem up) to a hollow g2 with a down stem; the g8
    % is written in both voices so that the slur and the tie each stay in one voice.
    <c, c>8->) << { \voiceOne g8(\< bes8\!-"marcato" des'8 \after 8 \! <c' e'>4)~\> } \new Voice { \voiceTwo g8~ g2 } \new Voice = "p03s5low" { \voiceFour s4. c'8 bes8( } >> \oneVoice |  % 52
    << { \voiceOne <c' e'>8 <c' f'>4 <b f'>8 c'8 <g bes e'>8 } \context Voice = "p03s5low" { \voiceTwo a4) g4 c4 } >> \oneVoice |  % 53
    << { \voiceOne f'8 <c' es' a'>8 r8 <d' f' g'>4. } \new Voice { \voiceTwo f4 bes2-> } >> \oneVoice |  % 54
    % Slur into the endings: printed as two curves, one above and one below
    % the chord.
    <c c'>8 <g bes c' e'>4-> \clef treble <c' g' bes'>4-> <c'' g''>8->( |  % 55
    \alternative {
      {
        <f'' a''>8) r8 \clef bass <f, c f>4\arpeggio r8  % 56
      }
      {
        % Source: no clef at the second ending, although the bass clef of bar 56
        % is in force; the ending restarts after bar 55, where the treble clef
        % holds, and its first chord stands where <f'' a''> stands in bar 56;
        % Peters also prints no clef here.  The slur printed into <f'' a''>
        % continues the slur from <c'' g''> at the end of bar 55, which LilyPond
        % cannot draw into a second ending, so it is left out.
        \clef treble <f'' a''>8 r8 \clef bass <f, c f>4\arpeggio  % 56
      }
    }
  }
  r8-"il Basso parlando" fis8->~( |  % 56
  fis8 g4-> gis4-> a8->~ |  % 57
  a8 bes4 b4 c'8~ |  % 58
  c'8 f4) fis4->( g8~ |  % 59
  g8 e4-> f4 e8->~ |  % 60
  e8 d4 c4-> bes,8~ |  % 61
  bes,8 a,4-> g,4 f,8~ |  % 62
  f,8 e,4 dis,4 e,8~ |  % 63
  e,8 f,4 c,8) \clef treble r8 fis''8~( |  % 64
  fis''8 g''4 gis''4 a''8~ |  % 65
  a''8 bes''4 b''4 c'''8~ |  % 66
  c'''8 f''4) fis''4\( g''8~ |  % 67
  g''8 e''4 f''4 e''8~ |  % 68
  e''8 d''4 c''4 bes'8~ |  % 69
  bes'8 a'4 g'4 f'8~ |  % 70
  f'8 e'4 dis'4 e'8~ |  % 71
  e'8 f'4( c''8)\) \clef bass r8 <f,, f,>8~( |  % 72
  \repeat volta 2 {
    <f,, f,>8 <g,, g,>4 <gis,, gis,>4 <a,, a,>8~ |  % 73
    <a,, a,>8 <b,, b,>4 <c, c>4 <cis, cis>8~ |  % 74
    <cis, cis>8 <d, d>4) \clef treble e'4->( f'8->~ |  % 75
    f'8 fis'4-> g'4-> gis'8->~ |  % 76
    gis'8 a'4 gis'4 a'8~ |  % 77
    a'8 g'4 aes'4-> g'8~ |  % 78
    g'8 e'4 dis'4 e'8~ |  % 79
    \alternative {
      {
        % The source ties and slurs the last eighth back to the first note of
        % the repeat.  LilyPond draws neither back to the repeat, so the slur is
        % left out and the tie is kept for the unfolded MIDI only, which holds
        % the note.
        e'8 f'4 c''8) r8 \clef bass <f,, f,>8-\tag #'midi ~ |  % 80
      }
      {
        % Source: no clef at the second ending, although the bass clef of bar 80
        % serves only the pickup to the repeat; Peters prints a treble clef.
        \clef treble e'8\repeatTie( f'4 c''8)\fermata  % 81
      }
    }
  }
  \clef bass r4 |  % 81
  c,8 <c' e'> e, <c' e'> g, <c' e'> |  % 82
  c8 <c' e'> e <c' e'> g <c' e'> |  % 83
  f,8 << { \voiceOne <b d'>8 <a c'> } \new Voice { \voiceTwo f4 } >> \oneVoice \clef treble <b f' gis'>8( <c' a'>) <f'~ b' d''>( |  % 84
  % The stems-down sixteenths in the upper staff are read as the left hand
  % (no rests in the lower staff), as triplet sixteenths with the first
  % note of each right-hand group.
  <f' a' c''>8) \change Staff = "upper" \voiceTwo \tuplet 3/2 8 { e''16 s8 b'16 s8 gis'16 s8 e'16 s8 b16 s8 } \oneVoice \change Staff = "lower" \clef bass |  % 85
  % Source: "4 5" joined by an arc under d and e (finger substitution)
  << { \voiceOne r8 <g b> r <b d'> r <b d'> } \new Voice { \voiceTwo b,4 d-\finger "4-5" g } >> \oneVoice |  % 86
  << { \voiceOne r8 <bes c'> r <bes c'> r <bes c'> } \new Voice { \voiceTwo c4 e-\finger "4-5" g } >> \oneVoice |  % 87
  % Three voices from beat 2; the named voices continue into bar 89, where
  % the slurs and the tie end.
  << { \voiceOne <a c'>8-. <aes des'>-. <b d'>2( } \context Voice = "p05lhInner" { \voiceFour s4 aes4. g8~ } \context Voice = "p05lhBass" { \voiceTwo f8 f f2( } >> \oneVoice |  % 88
  % The slurs from bar 88 end at c' and e, and the tie at g.  The pedal
  % marks under the low a and bes go on the rests of the main voice at the
  % same moment, so that every pedal event stays in one voice (the MIDI
  % pedal performer works per voice).  The slur from a to g' (bar 91) is in
  % the named voice "p05lhLow".
  << { \voiceOne c'4) } \context Voice = "p05lhInner" { \voiceFour g4 } \context Voice = "p05lhBass" { \voiceTwo e4) } >> \oneVoice r4 \clef treble << { \voiceOne r8\sustainOn <fis' c'' ees''>8 } \context Voice = "p05lhLow" { \voiceTwo a4->( } >> \oneVoice |  % 89
  << { \voiceOne r8\sustainOff\sustainOn <g' c'' e''>8\sustainOff-\tag #'layout \p -"marcato e legato" r8 <bes' c'' e''>8 r8 <bes' c'' e''>8~ } \context Voice = "p05lhLow" { \voiceTwo bes4 e' g'-> } >> \oneVoice |  % 90
  % Three arcs lead into bar 92: a tie c''~c'', a slur e'' to f'' and a slur
  % bes' to a'.
  << { \voiceOne <bes' c'' e''>8 <c'' e''> <c'' e''> <c'' e''> r8 <c''~ e''>8( } \context Voice = "p05lhLow" { \voiceTwo g'2->) bes'4( } >> \oneVoice |  % 91
  % The tie into c'', the slur from e'' to f'' and the slur from bes' to a'
  % come in from bar 91; c'' is written with f'' so that the tie stays in
  % one voice, and the lower voice is the named voice "p05lhLow".
  % Source: no natural on the b' of the accented chord (only the sharp of
  % gis'); Peters prints it, and the right hand has b'' natural (G sharp
  % diminished seventh); read as b'.
  << { \voiceOne <c'' f''>8) <gis' b' d''>8-> <a' c''>8 <g'' e'''>16-. r16 <f'' d'''>16-. r16 <e'' c'''>16-. r16 } \context Voice = "p05lhLow" { \voiceTwo a'8) f'4 } >> \oneVoice |  % 92
  <d'' bes''>16-. r16 <c'' a''>16-. r16 <bes' g''>16-. r16 <a' f''>16-. r16 <gis' d''>16-. r16 <a' c''>16-. r16 |  % 93
  <g' b'>8 <d' d''>8-. <b b'>8-. <g g'>8-. \clef bass <f f'>8-. <d d'>8-. |  % 94
  <c c'>8 <g, g> <e, e> <c, c> <bes,, bes,> <g,, g,> |  % 95
  <f,, f,>8-> <c f a> <a,, a,>-> <c f a> <c, c>-> <c f a> |  % 96
  % The rest of beat 2.5 and the a'' (sf) print in the upper staff; Peters
  % marks the a'' "L.H.".
  <f, f>8 r8 \tuplet 3/2 8 { a16-> c' f' } \change Staff = "upper" \voiceTwo r8 a''8\sf \oneVoice \change Staff = "lower" r8 |  % 97
  \repeat volta 2 {
    c8-. <c' e'>-. g-. <c' e'>-. c-. <c' e'>-. |  % 98
    a,8-. <a cis'>-. e-. <a cis'>-. a,-. <cis e>-. |  % 99
    d,8-. <d fis>-. a,-. <d fis>-. d,-. <d fis>-. |  % 100
    g,8-. <g b> d-. <g b> g,-. <g b> |  % 101
    % The slur runs from c to the last g8, which belongs to the upper voice;
    % LilyPond cannot end a slur in another voice, so it ends on bes.
    <<
      { \voiceOne r8 g8 e' g e' g }
      \new Voice {
        \voiceTwo c4( c' \after 8 \! bes\>)
      }
    >> \oneVoice |  % 102
    a,8-. <c' f'> a-. <c' f'> b,-. <g d' f'> |  % 103
    c8 <a c' f'> r4 c,8 <e g> |  % 104
    \alternative {
      {
        <<
          {
            \voiceOne r8\sustainOn c-. c'-. \clef treble c''-.
            \tuplet 3/2 { a''16\sustainOff c''' f''' } r8 \clef bass
          }
          \new Voice { \voiceTwo f,2 }
        >> \oneVoice |  % 105
      }
      {
        f,8 r <f a c' f'>\arpeggio r  % 106
      }
    }
  }
  r4 r8 |  % 106
  aes,4-. <ees c' ees'>8\< <aes c' ees'>4 <ees c' ees'>8 <aes c' ees'>4
  <ees c' ees'>8\! |  % 107
  f,4 <f ees' f'>8 <a ees' f'>4 <f ees' f'>8 <a ees' f'>4 <f ees' f'>8 |  % 108
  bes,4 <f des' f'>8 <bes des' f'>4 <f des' f'>8 <bes des' f'>4
  <f des' f'>8 |  % 109
  <<
    {
      \voiceOne r4\sustainOn <bes g'>8 <ees' g'>4 <bes g'>8 <ees' g'>4
      <bes g'>8\sustainOff
    }
    \new Voice { \voiceTwo ees2.~ ees4. }
  >> \oneVoice |  % 110
  <<
    {
      \voiceOne
      r4\sustainOn <bes aes'>8 <d' aes'>4 <bes aes'>8 <d' aes'>4
      <bes aes'>8\sustainOff |  % 111
      r4-\tag #'layout \< <bes d'>8 r4 <bes d'>8 r4 <bes d' f'>8-\tag #'layout \! |  % 112
      r4\sustainOn-\tag #'layout \> <bes g'>8 <ees' g'>4
      <bes g'>8-\tag #'layout \! <ees' g'>4 <bes g'>8\sustainOff |  % 113
      r4 <ees' g'>8 r4 <ees' g'>8 r4 <ees' ges'>8 |  % 114
    }
    \new Voice {
      \voiceTwo
      f2.~ f4. |  % 111
      d4.\sustainOn f4. \after 4 \sustainOff aes4. |  % 112
      g2.~ g4. |  % 113
      ees4. g4. a4. |  % 114
    }
  >> \oneVoice
  \clef treble
  <<
    {
      \voiceOne
      r4 <ees' g'>8 <ees' g'>4 <ees' g'>8 <ees' aes'>4 <d' aes'>8
    }
    \new Voice { \voiceTwo <bes bes'>2.-^~ <bes bes'>4. }
  >> \oneVoice |  % 115
  <ees' f' aes'>4 <ees' f' aes'>8 <ees' g'>4 <ees' g'>8
  \clef bass
  \grace { ees32 ges } ges'4\sustainOn <ees' ges'>8\sustainOff |  % 116
  \grace { des32 f } f'4(\sustainOn <des' f'>8\sustainOff <des' f'>4
  <des' f'>8
  \clef treble
  <c' ees' f'>4 <c' ees'>8) |  % 117
  % The main voice carries the lower line, so that the slur from b,16 in bar
  % 119 reaches c8 in bar 120 within one voice.
  <<
    {
      \voiceTwo des'4 des'8 des'4 des'8 des'4 des'8 |  % 118
      c'4 c'8 c'4 c'8 \clef bass c8 r8 r16 b,16( |  % 119
    }
    \new Voice {
      % Source: no staccato on the third note; Peters has one, as the pattern
      % calls for.
      \voiceOne f'4-.( f'8-. f'4-. f'8-. <f' g'>4-. <f' g'>8-. |  % 118
      <e' g'>4 <e' g'>8 <e' g'>4 e'8) f8 s4 |  % 119
    }
  >> \oneVoice
  c8) c,8\sustainOn aes,8(\sustainOff des8) des,8\sustainOn
  \after 16 \sustainOff f8( g8) g,8-.\sustainOn \after 16 \sustainOff b8( |  % 120
  c'8) c-.\sustainOn aes(\sustainOff des') des-.\sustainOn f'(\sustainOff
  \clef treble g') g\sustainOn \after 16 \sustainOff b'( |  % 121
  c''8) c'-.\sustainOn aes'(\sustainOff des'') des'-.\sustainOn
  \after 16 \sustainOff f''( g'') g'-.\sustainOn \after 16 \sustainOff b''( |  % 122
  c'''8) r4 <c' g' bes' e''>4\arpeggio->\sustainOn r8 r4 r8 \clef bass |  % 123
  R4.*3 |  % 124
  s4. s8. s16\sustainOff s8
  \cadenzaOn
  s4. s2\sustainOn s8 s32 s32\sustainOff s16.
  c4-.\sustainOn bes-. e'-. \clef treble bes'-. e''-. bes''-. e'''\fermata\sustainOff
  \cadenzaOff  % 125
  \clef bass
  <<
    {
      \voiceOne c'4 c'8 |  % 125
      c'4 c'8 d'4 d'8 |  % 126
      <a c'>4 <a c'>8 d'4 d'8 |  % 127
      d'4 d'8 c'4 c'8 |  % 128
      c'4 r8 a4-.( a8-. |  % 129
    }
    \new Voice {
      \voiceTwo <c fis>4 <c fis>8 |  % 125
      <c g>4 <c g>8 <c gis>4 <c gis>8 |  % 126
      c4 c8 <c fis>4 <c fis>8 |  % 127
      <c g>4 <c f>8 <c e>4 <c g>8 |  % 128
      <c f>4 c8 <c fis>4 <c fis>8 |  % 129
    }
  >> \oneVoice
  <<
    {
      \voiceOne bes4-. bes8-. b4-. b8-. |  % 130
      <a c'>4.->) d'4( d'8 |  % 131
      d'4 d'8 c'4 c'8) |  % 132
    }
    \new Voice {
      \voiceTwo <c g>4 <c g>8 <c gis>4 <c gis>8 |  % 130
      c4 c8 <c fis>4 <c a>8 |  % 131
      <c g>4 <c f>8 <c e>4 <c g>8 |  % 132
    }
  >> \oneVoice
  <<
    {
      \voiceOne c'4 r8 a4-.( a8-. |  % 133
      bes4-. bes8-. b4-. b8-. |  % 134
      <a c'>4.->) d'4 d'8 |  % 135
    }
    \new Voice {
      \voiceTwo <c f>4 c8 <c fis>4 <c fis>8 |  % 133
      <c g>4 <c g>8 <c gis>4 <c gis>8 |  % 134
      c4 c8 <c fis>4 <c fis>8 |  % 135
    }
  >> \oneVoice
  bes,8-. \clef treble d'8( g'
  << { \voiceOne bes8 c' e' } \new Voice { \voiceTwo bes4. } >> \oneVoice |  % 136
  % Slur from d' in bar 136 continues to bar 140
  << { \voiceOne a8 c' f' bes d' g' } \new Voice { \voiceTwo a4. bes4. } >> \oneVoice |  % 137
  << { \voiceOne c'8 e' a' d' f' bes' } \new Voice { \voiceTwo c'4. d'4. } >> \oneVoice |  % 138
  << { \voiceOne e'8-> g' c'' f'-> a' c'' } \new Voice { \voiceTwo e'4. f'4. } >> \oneVoice |  % 139
  << { \voiceOne fis'8-> a' d'' g'-> bes' d'') } \new Voice { \voiceTwo fis'4. g'4. } >> \oneVoice |  % 140
  << { \voiceOne cis'8 bes' e'' d' a' fis'' } \new Voice { \voiceTwo cis'8 s4 d'8 s4 } >> \oneVoice |  % 141
  << { \voiceOne g8 d' b' \clef bass c g e' } \new Voice { \voiceTwo g8 s4 c8 s4 } >> \oneVoice |  % 142
  % f held from the first eighth and a from the second, both tied into the
  % chord on the fourth eighth; tieWaitForNote lets the a tie pass over c'.
  << { \voiceOne \set tieWaitForNote = ##t f8 a~ c' <a a'>4 \unset tieWaitForNote } \new Voice { \voiceTwo f4.~ f4 } >> \oneVoice r8 |  % 143
  << { \voiceOne b,8( gis d')~ <d' f'>4 } \new Voice { \voiceTwo b,8 gis4->~ gis4 } >> \oneVoice r8 |  % 144
  << { \voiceOne c8 a c'~ <c' f'>4 } \new Voice { \voiceTwo c8 a4~ a4 } >> \oneVoice r8 |  % 145
  << { \voiceOne c,8\sustainOn g bes~ <bes e'>4\sustainOff } \new Voice { \voiceTwo c,8 g4~ g4 } >> \oneVoice r8 |  % 146
  << { \voiceOne f,8\sustainOn a c' f'\sustainOff a c' } \new Voice { \voiceTwo f,4-. s2 } >> \oneVoice |  % 147
  << { \voiceOne r8 g c' e' g c' } \new Voice { \voiceTwo f2. } >> \oneVoice |  % 148
  << { \voiceOne r8 bes c' e' bes c' } \new Voice { \voiceTwo f2. } >> \oneVoice |  % 149
  << { \voiceOne r8 a c' f' a c' } \new Voice { \voiceTwo f2. } >> \oneVoice |  % 150
  << { \voiceOne e8 a cis' g' a cis' } \new Voice { \voiceTwo e8 a4. a4 } >> \oneVoice |  % 151
  << { \voiceOne d8 a d' f' a d' } \new Voice { \voiceTwo d8 a4.-> a4-> } >> \oneVoice |  % 152
  << { \voiceOne c8 a d' f' a d' } \new Voice { \voiceTwo c8 a4.-> a4-> } >> \oneVoice |  % 153
  bes,8-. r8 r8 <f aes bes f'>4.~ |  % 154
  % Slur ends between the stems of d, and bes,,; read as ending on bes,,
  <f aes bes f'>16 f'( d' bes aes f d bes, aes, f, d, bes,,) |  % 155
  a,,16( b,, cis, d, e, fis, gis, a, b, cis d e |  % 156
  fis16 gis a b cis' d' \clef treble e' fis'-3 gis' a' b'-2 bis'-1) |  % 157
  % Each sf is printed at this staff, apart from the right hand's own
  cis''16-4 e''-2 a''-1 cis'''-2 b''-1\sf e''-2 cis''-3 a'-1 e'-2 cis'-3 e'-2\sf b'-1 |  % 158
  cis'16 e' a' cis'' b'-^ e' \clef bass cis' a e cis e-^ b |  % 159
  cis16 e a cis' b-^ e cis a, e, cis, e,-^ b, |  % 160
  a,,16 e,-2 bis,-1 cis-2 b,-1 e,-2 a,, e, bis, cis b, e, |  % 161
  a,,16 e, bis, cis b, e, a,, e, bis, cis b, e, |  % 162
  a,,8 r8 r8 r4 r8 |  % 163
  R2. |  % 164
  r4 r8 c16( c' fis c' fis c' |  % 165
  c16 c' g c' g c' c d' gis d' gis d' |  % 166
  c16 c' a c' g c' c d' fis d' a d' |  % 167
  c16 d' g d' f d' c c' e c' g c' |  % 168
  c16 c' f c' c c'
  << { \voiceOne e4->) f8 } \new Voice { \voiceTwo r16 a a, a r16 a } >> \oneVoice |  % 169
  <<
    {
      \voiceOne fis4-> g8 gis4-> a8 |  % 170
      a4-> bes8 b4-> c'8 |  % 171
      f4 d'8 des' c' bes |  % 172
    } \new Voice {
      \voiceTwo r16 bes bes, bes r16 bes r16 c' c c' r16 c' |  % 170
      r16 d' d d' r16 d' r16 e' e e' r16 e' |  % 171
      % Hairpins printed below the lower staff
      f16-\tag #'layout \< f' c' f' d' f'-\tag #'layout \! des'\> e' c' e' bes e'\! |  % 172
    }
  >> \oneVoice
  <<
    {
      \voiceOne a4 d'8 des' c' bes |  % 173
      a8 s8 f8 a8 c'8 e8 |  % 174
      a8 c' ees a c' d |  % 175
    } \new Voice {
      \voiceTwo f16 f' c' f' d' f' des' e' c' e' bes e' |  % 173
      f16 f' e' f' f f' a f' c' f' e e' |  % 174
      % The source prints no accidental on the eighth and tenth notes, so the
      % flat of ees' carries; e' natural, as in the first half, is the other
      % reading.
      a16 e' c' e' ees ees' a ees' c' ees' d d' |  % 175
    }
  >> \oneVoice
  <<
    {
      \voiceOne fis16 d' cis cis' fis cis' c c' fis c' b, b |  % 176
    } \new Voice {
      \voiceTwo fis8 cis fis c fis b, |  % 176
    }
  >> \oneVoice
  <<
    {
      \voiceOne fis16 b bes, bes ges bes a, a fis a gis, gis
    } \new Voice {
      \voiceTwo fis8 bes, ges a, fis gis,
    }
  >> \oneVoice |  % 177
  << { \voiceOne cis8\sustainOn } \new Voice { \voiceTwo cis,8 } >> \oneVoice
  r8 r8 r4 <eis cis'>8( \clef treble |  % 178
  % The star stands under the tenth sixteenth of the upper part
  <gis-4 eis'-1>8 <cis'-5 gis'-2> <eis' cis''>-> <eis' cis''>->)
  \after 16 \sustainOff r8 r8 |  % 179
  \clef bass
  % Source: the second e, of the lower voice is printed as a flagged
  % eighth, which leaves that voice an eighth short (BSB the same);
  % Peters prints it without a flag; read e,4.
  << { \voiceOne fis8( b, e a, d g, } \new Voice { \voiceTwo fis,4 e, d, } >> \oneVoice |  % 180
  % Slur into bar 182 printed as two curves, one above and one below the chords
  <c, c>8 <cis, cis> <d, d> <ees, ees> <e, e> <f, ees>)( |  % 181
  <bes, d>8) ees,-. aes,-. cis-. fis-. b-. |  % 182
  % Hairpin printed under the lower staff, apart from the upper one
  e'8-.\> dis'-. d'-. des'-. c'-. b-.\! |  % 183
  c'8 \clef treble c''( b' bes' a' aes' |  % 184
  g'8 f' e' ees' d' des' |  % 185
  c'8 \clef bass c' b bes a aes |  % 186
  g8 f e ees d des) |  % 187
  % Each chord has an up-stem (eighth, beamed with the next note) and a
  % down-stem (quarter, after the bass note).
  << { \voiceOne r8 <bes c'>8-> e' r8 <g bes>8-> e' } \new Voice { \voiceTwo c8-. <bes c'>4 bes,8-. <g bes>4 } >> \oneVoice |  % 188
  << { \voiceOne r8 <e g>8-> e' r8 <cis e>8-> a } \new Voice { \voiceTwo a,8-. <e g>4 a,8 <cis e>4 } >> \oneVoice |  % 189
  << { \voiceOne r8 <f a>8-> d' r8 <f aes>8-> d' } \new Voice { \voiceTwo d8-. <f a>4 c8-. <f aes>4 } >> \oneVoice |  % 190
  << { \voiceOne r8 <d f>8-> d' r8 <gis, b,>8-> e } \new Voice { \voiceTwo b,8-. <d f>4 e,8 <gis, b,>4 } >> \oneVoice |  % 191
  a,8 <a, e>8-> <d f>8 <c-5 g-2>8-> <f a>8 <e-5 b-2>8-> |  % 192
  % Slur into bar 194 printed as two curves, one above and one below the chords
  <a c'>8 <g-5 d'-2>8-> <c' e'>8 <a e'>8-> <d' f'>8 <c' g'>8->( \clef treble |  % 193
  <f' a'>8) a16-5 e' d'-3 f' c'-5-> g' f' a' e'-5 b' |  % 194
  a'16-> c'' g'-5 d'' c'' e'' a'-> e'' d'' f'' c'' g'' |  % 195
  <f'' a''>8-. <des'' aes''>( <c'' a''> <des'' aes''> <c'' a''> <des'' aes''> |  % 196
  <c'' a''>8 <des'' aes''> <c'' a''> <des'' aes''> <c'' a''> <des'' aes''>) |  % 197
  <c'' a''>8-. r8 r8 \clef bass c4. |  % 198
  % Same five ad libitum columns as the upper part; the half rest spans
  % the last two.
  \cadenzaOn
  c1 \scaleDurations 4/1 { r4 r4 \after 4 \sustainOff r2\fermata\sustainOn }
  \cadenzaOff
  \partial 4.
  << { \voiceOne c'4 c'8 } \new Voice { \voiceTwo <c fis>4 <c fis>8 } >> \oneVoice |  % 199
  <c g c'>4 <c g c'>8 <c gis d'>4 <c gis d'>8 |  % 200
  <c a c'>4 <c a c'>8 <c fis d'>4 <c fis d'>8 |  % 201
  <c g d'>4 <c g d'>8\arpeggio <c fis ees'>4\arpeggio <c g e'>8\arpeggio |  % 202
  % "leggiero" begins under the staff just after the chord on beat 2; it
  % may be meant from the a tempo, an eighth earlier.
  <c a f'>4\arpeggio c8 << { \voiceOne <fis ees'>4\arpeggio r8 } \new Voice { \voiceTwo c4\arpeggio-"leggiero" c8 } >> \oneVoice |  % 203
  << { \voiceOne <g d'>4\arpeggio r8 <gis f'>4\arpeggio r8 } \new Voice { \voiceTwo c4\arpeggio c8 c4\arpeggio c8 } >> \oneVoice |  % 204
  << { \voiceOne <a c'>4\arpeggio r8 <fis d'>4\arpeggio r8 } \new Voice { \voiceTwo c4\arpeggio c8 c4\arpeggio c8 } >> \oneVoice |  % 205
  << { \voiceOne <g d'>4\arpeggio r8 <e c'>4\arpeggio r8 } \new Voice { \voiceTwo c4\arpeggio c8 c4\arpeggio c8 } >> \oneVoice |  % 206
  << { \voiceOne <f c'>4\arpeggio r8 <fis c'>4( <fis c'>8 } \new Voice { \voiceTwo c4\arpeggio c8 c4 c8 } >> \oneVoice |  % 207
  << { \voiceOne <g c'>4 <g c'>8 <gis d'>4 <gis d'>8 } \new Voice { \voiceTwo c4 c8 c4 c8 } >> \oneVoice |  % 208
  << { \voiceOne <a c'>4.) <fis d'>4 <fis d'>8 } \new Voice { \voiceTwo c4 c8 c4 c8 } >> \oneVoice |  % 209
  bes,8 \clef treble d'8 g'8 << { \voiceOne bes8 c' e' } \new Voice { \voiceTwo bes4. } >> \oneVoice |  % 210
  << { \voiceOne a8 c' f' bes d' g' } \new Voice { \voiceTwo a4. bes4. } >> \oneVoice |  % 211
  << { \voiceOne c'8-> e' a' d'-> f' bes' } \new Voice { \voiceTwo c'4. d'4. } >> \oneVoice |  % 212
  << { \voiceOne e'8-> g' c'' f'-> a' c'' } \new Voice { \voiceTwo e'4. f'4. } >> \oneVoice |  % 213
  \clef bass
  << { \voiceOne r8 <b d' g'> <b d' g'> r8 <bes des' g'> <bes des' g'> } \new Voice { \voiceTwo f4.-> f4.-> } >> \oneVoice |  % 214
  << { \voiceOne r8 <bes c' e'> <bes c' e'> r8 <a c' f'> <a c' f'> } \new Voice { \voiceTwo f4.-> f4.-> } >> \oneVoice |  % 215
  << { \voiceOne r8 <b d' g'> <b d' g'> r8 <bes des' g'> <bes des' g'> } \new Voice { \voiceTwo f4.-> f4.-> } >> \oneVoice |  % 216
  << { \voiceOne r8 <bes c' e'> <bes c' e'> r8 <a c' f'> <a c' f'> } \new Voice { \voiceTwo f4.-> f4.-> } >> \oneVoice |  % 217
  << { \voiceOne r8 <b d'>8 g' r8 <bes des'> g' } \new Voice { \voiceTwo f4. f4. } \new Voice { \voiceTwo s8 <b d'>4 s8 <bes des'>4 } >> \oneVoice |  % 218
  << { \voiceOne r8 <bes c'>8 e' r8 <a c'> f' } \new Voice { \voiceTwo f4. f4. } \new Voice { \voiceTwo s8 <bes c'>4 s8 <a c'>4 } >> \oneVoice |  % 219
  << { \voiceOne r8 <b d'>8 g' r8 <bes des'> g' } \new Voice { \voiceTwo f4. f4. } \new Voice { \voiceTwo s8 <b d'>4 s8 <bes des'>4 } >> \oneVoice |  % 220
  << { \voiceOne r8 <bes c'>8 e' r8 <a c'> f' } \new Voice { \voiceTwo f4. f4. } \new Voice { \voiceTwo s8 <bes c'>4 s8 <a c'>4 } >> \oneVoice |  % 221
  << { \voiceOne r8 <b, d>8 g r8 <bes, des> g } \new Voice { \voiceTwo f,4. f,4. } \new Voice { \voiceTwo s8 <b, d>4 s8 <bes, des>4 } >> \oneVoice |  % 222
  << { \voiceOne r8 <bes, c>8 e r8 <a, c> f } \new Voice { \voiceTwo f,4. f,4. } \new Voice { \voiceTwo s8 <bes, c>4 s8 <a, c>4 } >> \oneVoice |  % 223
  << { \voiceOne f,,8 d, g, f,, des, g, } \new Voice { \voiceTwo f,,4. f,,4. } >> \oneVoice |  % 224
  << { \voiceOne f,,8 c, e, r8 c,4 } \new Voice { \voiceTwo f,,4. f,,4. } >> \oneVoice |  % 225
  << { \voiceOne r8 c,4-> r8 des,4-> } \new Voice { \voiceTwo f,,4. f,,4. } >> \oneVoice |  % 226
  << { \voiceOne r8 c,4-> r8 des,4-> } \new Voice { \voiceTwo f,,4. f,,4. } >> \oneVoice |  % 227
  % One construct over bar 228 and the first eighth of bar 229 carries the
  % tie on the low F in the lower voice.
  <<
    {
      \voiceOne r8 c,4-> r8 des,4->( |  % 228
      <f,, c,>8)
    } \new Voice { \voiceTwo f,,4. f,,4.~ | f,,8 }
  >> \oneVoice r8 r8 <c bes>8-. r8 r8 |  % 229
  <f, c>8-. r8 r8\fermata  % 230
  \fine
}

\score {
  \removeWithTag #'midi
  \new PianoStaff <<
    \new Staff = "upper" << \global \upper >>
    \new Staff = "lower" << \global \lower >>
  >>
  \layout { }
}

\score {
  \unfoldRepeats
  \removeWithTag #'layout
  \new PianoStaff <<
    \new Staff = "upper" << \global \upper >>
    \new Staff = "lower" << \global \lower >>
  >>
  \midi {
    % Each dynamic applies to both hands.  Where the hands have different
    % dynamics at the same time, the left hand's are tagged layout, and the
    % right hand's apply to both.
    \context {
      \Voice
      \remove "Dynamic_performer"
    }
    \context {
      \PianoStaff
      \consists "Dynamic_performer"
    }
  }
}
