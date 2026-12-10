\version "2.26.0"
\language "english"

\header {
  title = "Grande Valse Brillante"
  composer = "Frédéric Chopin"
  opus = "Op. 18"
  mutopiacomposer = "ChopinFF"
  mutopiainstrument = "Piano"
  style = "Romantic"
  source = "Paris: Durand & Cie, 1915 (Edition classique, ed. Claude Debussy, Plate D. & F. 9709)"
  license = "CC0-1.0"
  maintainer = "Michael Tyznik"
  maintainerEmail = "first name at last name dot com"
  maintainerWeb = "https://tyznik.com"
}

\markup "à Mademoiselle Laura Harsford"

% Decrescendo spanner with a text of its own, for smorzando
textDecresc =
#(define-music-function (mymarkup) (markup?)
   (make-music 'DecrescendoEvent
               'span-direction START
               'span-type 'text
               'span-text mymarkup))

global = {
  \key ef \major
  \time 3/4
}


% Passages that occur more than once in the upper staff

upperThemeOpening = {
  bf4-.-1 d8-2( ef <d f>4 |
  bf4-.) ef8-2( f <ef g>4 |
  bf4-.) f'8-2( g <f af>4) |
}

upperThemeSequence = {
  <df g bf>2-5 <df g bf>8-4-. <df g bf>-. |
  <<
    {
      bf'4-4->( c8 bf af4-.-3) |
      af-4->( bf8 af g4-.-3) |
      g-4->( af8 g f4-.) |
      f-4->( g8 f ef4-.) |
    }
    \\
    {
      <df g>2 c4 |
      cf2 bf4 |
      bf2 af4 |
      af2 g4 |
    }
  >>
}

upperThemeOctaves = {
  <bf bf'>4-! d8-2( ef <d f>4) |
  <bf bf'>-! ef8-2( f <ef g>4) |
}

upperThemeMergedVoiceOne = {
  % Slurs and accents above the stems of the half notes, clear of them
  df8-\tweak padding #2.3 ->-1-\shape #'((1.0 . 1.6) (0.4 . 0.6) (0 . 0) (0 . 0)) ( bf'-4 c bf af4-.-3) |
  cf,8-\tweak padding #2.3 ->-\shape #'((1.0 . 1.6) (0.4 . 0.6) (0 . 0) (0 . 0)) ( af'-4 bf af g4-.-3) |
}

upperThemeMergedVoiceTwo = {
  \voiceOne df2 \voiceTwo c4 |
  \voiceOne cf2 \voiceTwo bf4 |
  \voiceOne bf2 \voiceTwo af4 |
}

upperLeggiermenteA = {
  ef8-.-3 ef-.-2 ef-.-1 ef-.-3 ef-. ef-. |
  % Beam below the notes and slur above them, as in the source
  f-3(_[ ef c-1 af-4 ef-2 e-1)] |
}

upperLeggiermenteB = {
  f8-.-3 f-.-2 f-.-1 f-.-3 f-. f-. |
  ef-2( af-4 c-1 ef af e-1) |
}

upperLeggiermenteC = {
  % Slur clear of the flat
  f4-5-\tweak details.accidental-collision #1000 ( ef8 df g,4-.) |
  bf-4( af8 ef c4-.) |
}

upperLeggiermente = {
  % Beam below the notes and slur above them, as in the source
  f8-3(_[ ef c-1 af-4 ef-2 e-1)] |
  \upperLeggiermenteB
  f-.-3 f-.-2 f-.-1 f-.-3 f-. f-. |
  \tuplet 3/2 { f-2\( g f } ef af-2 c4-4-.\) |
  \upperLeggiermenteC
}

upperLeggiermenteReprise = {
  \upperLeggiermenteA
  \upperLeggiermenteB
  f8-3-. f-2-. f-1-. f-.-3 f-. f-. |
}

upperDflatPhraseStart = {
  <ef' gf>2-4-5( <b d>4-1-3 |
  <c ef>-.) af8-.-3 af-. af4-^ |
}

upperDflatPhrase = {
  \upperDflatPhraseStart
  <gf' bf>2-3-5( <e g>4-1-4 |
}

upperDflatMiddle = {
  <c ef>4-.) af8-.-3 af-.-2 af4-1-^ |
  <gf' bf>2-3-5( <e g>4-1-4 |
}

upperDflatEndVoiceOne = {
  % Stems down, with the slur and fingerings above, as in the source
  \stemDown
  % Slur starting above the stem of the quarter note, clear of it
  bf,8-1-\shape #'((1.1 . 2.3) (0.9 . 2.0) (0.3 . 0.6) (0 . 0)) ( af'-5) \voiceOne gf4-4-^\(~ |
  gf4. gf8-5 f4-4-^~ |
  % Fingering clear of its stem
  f4. f8-5 ef4-\tweak self-alignment-X #RIGHT -4 |
}

upperDflatEndVoiceTwo = {
  \voiceOne bf4 \voiceTwo ef~ |
  ef af, df~ |
  df gf, gf |
}

upperGraceArpeggio = {
  g,4-!-^ \slashedGrace f'8( <ef) g,>4-! g,-! |
  af8-2( c-1 ef af c4) |
}

upperGraceChords = {
  % Fingering of the upper note, above the chord, as in the source
  % Slur of the grace note clear of the natural
  % Fingering of the grace note clear of its stem
  \slashedGrace f8-\tweak self-alignment-X #RIGHT -4-\shape #'((0 . 0) (0 . 0.15) (0 . 0.15) (0 . 0)) ( <ef^3) g,>4-! g,-! \slashedGrace f'8( <ef) g,>4-! |
  g,-! \slashedGrace f'8( <ef) g,>4-! g,-! |
}

upperConAnimaMiddle = {
  % Fingerings with ^ above the chords, as in the source
  <f af,>4-!) r8 ef-.-4 <ef^5 gf,^1>4->( |
  <c^4 e,^1>-!) r8 df-.-3 <df^2 f,^1>4->( |
}

upperConAnimaEnd = {
  <gf bf>4-!) r <bf-1 df-3>-. |
  % Fingerings clear of the ledger line
  \once \override Fingering.X-padding = #0.5
  <bf-2 gf'-5>2.->( |
  % Fingerings clear of the ledger line
  \once \override Fingering.X-padding = #0.5 <af-1 f'-4>4-!) r8 ef'-.-3 <ef-4 gf,-1>4->( |
  % Fingering 4 above the second chord, as in the source
  <f-5 af,-2>-!) r8 ef-.-3 <ef^4 gf,>4->( |
  % Fingering 4 above the second chord, as in the source
  <f af,>-!) r8 ef-.-3 <ef^4 gf,>4->( |
}

upperCodaInner = {
  <g-3>4( af8 g f4-.) |
  <f-3>4( g8 f ef4-.) |
}

upper = \relative c'' {
  \global
  \clef treble
  \tempo "Vivo"


  bf2-^-1 bf8-.-3 bf-.-2 | %m1
  bf2-^-1 bf8-. bf-. |
  bf4-^ bf8-. bf-. bf4-^ |
  bf8-. bf-. bf4-^ bf8-. bf-. |
  \repeat volta 2 {
    \upperThemeOpening
    \upperThemeSequence
    \upperThemeOpening
    <df g bf>4. <g bf>8-4( df <g bf>) |
    % Half notes sharing note heads with the eighths, as in the source
    \mergeDifferentlyHeadedOn
    <<
      {
        % Stems down, with the slur and fingerings above, as in the source
        \stemDown
        \upperThemeMergedVoiceOne
        % Slur and accent above the stem of the half note, clear of it
        bf,8-\tweak padding #2.3 ->-\shape #'((1.0 . 1.6) (0.4 . 0.6) (0 . 0) (0 . 0)) ( g'-4 af g f4-.) |
      }
      \\
      \upperThemeMergedVoiceTwo
    >>
    \mergeDifferentlyHeadedOff
  }
  \alternative {
    { <g ef'>4-! bf8-3-. bf-2-. bf-1-. bf-2-. | }
    { <g ef'>4-! ef'8-4-. ef-3-. ef-2-. ef-1-. | }
  }
  % Text above the staff, as in the source
  ef-3-.^"leggiermente" ef-.-2 ef-.-1 ef-.-3 ef-. ef-. |
  \upperLeggiermente
  \upperLeggiermenteA
  f-.-3 f-.-2 f-.-1 f-. f-. f-. |
  ef-2( af-4 c-1 ef af e-1) |
  f-.-3 f-.-2 f-.-1 f-. f-. f-. |
  \tuplet 3/2 { f-2\( g f } ef af c4-3-.\) |
  % Slur clear of the flat
  f-5-\tweak details.accidental-collision #1000 ( ef8 df g,4-.) |
  % Chord fingerings left of the notes, as in the source
  \set fingeringOrientations = #'(left)
  % Natural above the trill, as in the source
  af2-4( <c,-2>4->\trill^\markup \natural |
  bf-1) d8-2( ef <d f>4 |
  bf4) ef8-2( f <ef g>4 |
  bf4) f'8-2( g <f af>4) |
  \upperThemeSequence
  bf8-1( d-2 ef e-4 <d f>4) |
  bf8-1( d-2 ef f <ef g>4) |
  % Slur clear of the natural
  bf8-1-\tweak details.accidental-collision #1000 ( e-2 f g <f af>4) |
  <df g bf>4.-4 <g bf>8( df <g bf>) |
  % Half notes sharing note heads with the eighths, as in the source
  \mergeDifferentlyHeadedOn
  <<
    {
      % Stems down, with the slur and fingerings above, as in the source
      \stemDown
      \upperThemeMergedVoiceOne
      % Slur and accent above the stem of the half note, clear of it
      bf,8-\tweak padding #2.3 ->-\shape #'((1.0 . 1.6) (0.4 . 0.6) (0 . 0) (0 . 0)) ( g'-4 af g f4-3 |
      ef-.) ef8-.-4 ef-.-3 ef-.-2 ef-.-1 |
    }
    \\
    {
      \upperThemeMergedVoiceTwo
      g4
    }
  >>
  \mergeDifferentlyHeadedOff
  % Text above the staff, as in the source
  ef'8-3-.^"leggiermente" ef-.-2 ef-.-1 ef-.-3 ef-. ef-. |
  \upperLeggiermente
  ef8-.-3 ef-. ef-. ef-.-3 ef-. ef-. |
  % Beam below the notes and slur above them, as in the source
  f-3(_[ ef c-1 af-4 ef-2 e-1)] |
  f-.-3 f-. f-. f-.-3 f-. f-. |
  ef-2( af-4 c-1 ef af e-1) |
  f-.-3 f-. f-. f-.-3 f-. f-. |
  \tuplet 3/2 { f-2->\( g f } ef af-2 c4-4-.\) |
  f-5( ef8 df g,4 |
  af2) af,4-1 |
  \section
  \key df \major
  \repeat volta 2 {
    <ef' gf>2-4-5( <b d>4-1-3 |
    \upperDflatMiddle
    <f af>-.-2-3) af,8-3-. af-2-. af4-1-^ |
    <ef' gf>2-4-5( <b d>4-1-3 |
    <c ef>-.) af8-.-3 af-.-2 af4-1-^ |
    <bf gf'>-2-5( <af f'>-1-5 <gf ef'>-1-4 |
    <f df'>-1-3-.) af8-3-. af-2-. af4-1-^ |
    \upperDflatPhrase
    <f af>-.-2-3) af,8-3-. af-. af4-> |
    af'
    <<
      \upperDflatEndVoiceOne
      \\
      \upperDflatEndVoiceTwo
    >>
  }
  \alternative {
    {
      << { df'-3\) } \\ { \voiceOne f, } >> af8-3-. af-2-. af4-1-^ |
    } {
      << { df\repeatTie } \\ { \voiceOne f, } >> r <f f'>-. |
    }
  }
  % Slur of the grace note clear of the natural
  % Fingering of the grace note clear of its stem
  \slashedGrace f'8-\tweak self-alignment-X #RIGHT -4-\shape #'((0 . 0) (0 . 0.15) (0 . 0.15) (0 . 0)) ( <ef) g,>4-^-!-3 g,-! \slashedGrace f'8( <ef) g,>4-! |
  \upperGraceArpeggio
  \tuplet 3/2 { af8-3->\( bf af } f d ef4-3\) |
  \upperGraceChords
  % Phrasing slur above, clear of the naturals
  \tuplet 3/2 { ef8-2^\( f ef } d-1 ef c'-5 bf-3 |
  af-2\prall g af bf c-1 df-2\) |
  % Fingering of the upper note, above the chord, as in the source
  % Slur of the grace note clear of the natural
  % Fingering of the grace note clear of its stem
  \slashedGrace f8-\tweak self-alignment-X #RIGHT -4-\shape #'((0 . 0) (0 . 0.15) (0 . 0.15) (0 . 0)) ( <ef^3) g,>4-^-! g,-! \slashedGrace f'8( <ef) g,>4 |
  \upperGraceArpeggio
  \tuplet 3/2 { af8-3\( bf af } f d ef4-3-!\) |
  \upperGraceChords
  % Text of the poco rit. spanner
  \override TextSpanner.bound-details.left.text = \markup {"poco rit. "}
  % Text not repeated after a line break
  \override TextSpanner.bound-details.left-broken.text = ##f
  af8-2\prall(\startTextSpan g af bf c-1 df |
  % One beam across the bar, as in the source
  ef[ f-1 gf g bf8.-5 af16])\stopTextSpan \caesura |
  % Chord fingerings left of the notes, as in the source
  \set fingeringOrientations = #'(left)
  \tempo "a tempo" <ef-4 gf-5>2( <b d>4-1-3 |

  \upperDflatMiddle
  <f af>-.-2-3) af,8-3-. af-. af4-^ |
  \upperDflatPhraseStart
  <bf gf'>-2-5( <af f'>-1-5 <gf ef'>-1-4 |
  <f df'>-3-.) af8-3-. af-2-. af4-1-^ |
  \upperDflatPhrase
  <f af>-.-2-3) af,8-3-. af-. af4->( |
  af')
  <<
    {
      \upperDflatEndVoiceOne
      df\)
    }
    \\
    {
      \upperDflatEndVoiceTwo
      f
    }
  >>
  df8-3-. df-2-. df4-1 |
  \repeat volta 2 {
    \tempo "con anima" <f-2 af-4> r <f-1 af-3>( |
    % Fingerings with ^ above the chords, as in the source
    \grace af16-2 \grace bf-4 <f af^3>4-.) r8 <ef^1 gf^3>( <f af>4 |
    <gf bf>-.) r <bf^1 df^3> |
    <bf^2 gf'^5>2.->( |
    <af^1 f'^4>4-!) r8 ef'-.-3 <ef^4 gf,^1>4->( |
    <f^5 af,^2>-!) r8 ef-3-. <ef^4 gf,>4->( |
    \upperConAnimaMiddle
    <f-4 af-5>-!) r8 <f^2 af^4>-. <f^1 af^3>4->( |
    \grace af16-2 \grace bf-4 <f af^3>4-!) r8 <ef-1 gf-3>( <f af>4 |
    \upperConAnimaEnd
  }
  \alternative {
    {
      % Fingering above the chord, clear of its ledger line
      <df^2 f,>) r df,,-1 |
    }
    {
      % Fingering above the chord, clear of its ledger line
      <df''^2\repeatTie f,> r f,-3 |
    }
  }
  \repeat volta 2 {
    % Slurs of the grace notes clear of the accidentals
    % Fingerings of the grace notes clear of their stems
    \acciaccatura f8-\tweak self-alignment-X #RIGHT -2 gf4-.-^ \acciaccatura { \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.7 . 0)) Slur gf8 } e4-.-1 \acciaccatura e8 f4-.-2 |
    \acciaccatura f8 gf4-.-3 \acciaccatura { \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.7 . 0)) Slur gf8 } e4-.-1 \acciaccatura e8 f4-.-2 |
    \acciaccatura f8-\tweak self-alignment-X #RIGHT -1 df'4-4-.-^ \acciaccatura df8-\tweak self-alignment-X #RIGHT -3 c4-.-2 \acciaccatura { \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.7 . 0)) Slur c8-\tweak self-alignment-X #RIGHT -3 } b4-.-2 |
    \acciaccatura cf8-\tweak self-alignment-X #RIGHT -3 bf4-.-2 \acciaccatura { \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.7 . 0)) Slur bf8 } a4-. \acciaccatura bff8 af4-. |
    \acciaccatura { \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.7 . 0)) Slur af8 } g4-. \acciaccatura aff8 gf4-. \acciaccatura gf8 f4-. |
    \acciaccatura { \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.7 . 0)) Slur f8 } e4-. \acciaccatura ff8 ef4-. \acciaccatura ef8-\tweak self-alignment-X #RIGHT -3 c4-.-1 |
    \acciaccatura c8-\tweak self-alignment-X #RIGHT -2 df4-. \acciaccatura df8 a4-.-1 \acciaccatura a8-2 bf4-.-3 |
    \acciaccatura bf8-\tweak self-alignment-X #RIGHT -2 df4-.-3 \acciaccatura df8-\tweak self-alignment-X #RIGHT -2 ef4-. \acciaccatura { \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.7 . 0)) Slur ef8 } e4-. |
    \acciaccatura e8-\tweak self-alignment-X #RIGHT -2 gf4-.-^-4 \acciaccatura gf8-\tweak self-alignment-X #RIGHT -3 e4-.-1 \acciaccatura e8-\tweak self-alignment-X #RIGHT -2 f4-.-3 |
    \acciaccatura f8-\tweak self-alignment-X #RIGHT -2 gf4-.-3 \acciaccatura { \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.7 . 0)) Slur gf8 } e4-. \acciaccatura e8 f4-. |
    \acciaccatura f8 f'4-.-^\( \acciaccatura f8 df4-.-3 \acciaccatura df8-\tweak self-alignment-X #RIGHT -3 bf4-.-2 |
    % Fingering of the last note inside the phrasing slur, clear of it
    \acciaccatura bf8-\tweak self-alignment-X #RIGHT -3 gf4-.-1 \acciaccatura gf8-\tweak self-alignment-X #RIGHT -4 ef4-.-2 \acciaccatura ef8-\tweak self-alignment-X #RIGHT -2 c4-.-\tweak avoid-slur #'inside -1\) |
    \acciaccatura gf'8-\tweak self-alignment-X #RIGHT -3 f4-.-2 \acciaccatura { \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.7 . 0)) Slur f8-\tweak self-alignment-X #RIGHT -3 } e4-.-2 \acciaccatura ff8 ef4-. |
    \acciaccatura { \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.7 . 0)) Slur ef8 } d4-. \acciaccatura eff8 df4-. \acciaccatura df8 c4-. |
    \acciaccatura c8 cf4-. \acciaccatura cf8 bf4-. \acciaccatura bf8 a4-. |
    \acciaccatura bff8 af4-. \acciaccatura af8 g4-. \acciaccatura aff8 gf4-. |
    % Fingerings with ^ above the chords, as in the source
    <f af>4-^ r8 <f^2 af^4>8 <f^1 af^3>4->\( |
    \grace af16-2 \grace bf-4 <f af^3>4-!\) r8 <ef^1 gf^3>\( <f af>4 |
    <gf bf>-!\) r <bf^1 df^3>-. |
    <bf-2 gf'-5>2.->( |
    <af-1 f'-4>4-!) r8 ef'-.-3 <ef^4 gf,^1>4->( |
    <f af,>-!) r8 ef-.-3 <ef^4 gf,>4->( |
    \upperConAnimaMiddle
    <f^4 af^5>-!) r8 <f^2 af^4>-. <f^1 af^3>4( |
    \grace af16-2 \grace bf-4 <f af^3>4-!) r8 <ef^1 gf^3>( <f af>4 |
    \upperConAnimaEnd
  }

  \alternative {
    {
      <df f,>-!) r f,\laissezVibrer |
    }
    {
      <df'\repeatTie f,>-! r df,8-3 df-2 |
    }
  }
  df-1( ef-3 df-2 c df d |
  f2-5 ef4) |
  af,8-1( bf-3 af-2 g af a |
  % Beams grouped as in the source
  % Slur clear of the flat
  bf4-4 gf8-.-2) bf-3-\tweak details.accidental-collision #1000 ([ cf-1 c-2] |
  df\prall[ c-1 df-2 bf')] af-4( gf |
  f2-1 ef4-3) |
  % Tuplet number below, clear of the fingering 3
  \tupletDown
  \tuplet 3/2 { af,8-1\( bf-3 af-2 } g af-3 cf-5 bf |
  \tupletNeutral
  gf-.-2\) c,-1( df f-1 gf bf) |
  df-4\( ef df-3 c-1 df d |
  % Fingering of the grace note clear of its stem
  % Fingering of the half note inside the phrasing slur, clear of it
  \acciaccatura d8-\tweak self-alignment-X #RIGHT -2 f2-\tweak avoid-slur #'inside -4 ef4\) |
  af,8-1( bf-3 af\prall g-1 af a |
  % Beams grouped as in the source
  % Slur clear of the flat
  bf4-4 gf8-2-.) bf-3-\tweak details.accidental-collision #1000 ([ cf-1 c-2)] |
  % Phrasing slur clear of the flat
  df\prall-\tweak details.accidental-collision #1000 \( c-1 \tuplet 3/2 { df-2 cf'-5\) bf-3-. } \tuplet 3/2 { bf-4 af gf } |
  f2-1( ef4-3) |
  % Tuplet number below, clear of the fingering 3
  \tupletDown
  \tuplet 3/2 { af,8-1\( bf-3 af-2 } g af-3 cf-5 bf |
  \tupletNeutral
  gf4-.-2\) r bf8-3-. bf-2-. |
  bf4-.-1 r bf8-. bf-. |
  bf4-. r bf8-. bf-.|
  bf4-. <bf bf'>8-. <bf bf'>-. <bf bf'>4-. |
  <bf bf'>8-. <bf bf'>-. <bf bf'>4-. <bf bf'>8-. <bf bf'>-. |
  <bf bf'>4-. r <bf, f' bf>8-. <bf bf'>-. |
  <bf e bf'>4-. r <bf ef bf'>8-. <bf bf'>-. |
  <bf d bf'>4-. <bf bf'>8-. <bf bf'>-. <bf bf'>4-. |
  <bf bf'>8-. <bf bf'>-. <bf bf'>4-. <bf bf'>8-. <bf bf'>-. |
  \section
  \key ef \major <bf bf'>4-! d'8-2( ef <d f>4 |
  bf-!) ef8-2( f <ef g>4 |
  bf-!) f'8-2( g <f af>4) |
  \upperThemeSequence
  \upperThemeOctaves
  <bf bf'>-! f'8( g <f af>4) |
  <df g bf>4. <g bf>8-4( df-1 <g bf>) |
  % Half notes sharing note heads with the eighths, as in the source
  \mergeDifferentlyHeadedOn
  <<
    {
      % Stems down, with the slur and fingerings above, as in the source
      \stemDown
      \upperThemeMergedVoiceOne
      % Slur and accent above the stem of the half note, clear of it
      bf,8-\tweak padding #2.3 ->-\shape #'((1.0 . 1.6) (0.4 . 0.6) (0 . 0) (0 . 0)) ( g'-4 af g f4 |
      ef-.)
    }
    \\
    {
      \upperThemeMergedVoiceTwo
      g4
    }
  >>
  \mergeDifferentlyHeadedOff
  % Text above the staff as in the source, clear of the span bar
  ef'8-4-.^"leggiermente" ef-3-. ef-2-. ef-1-. |
  \upperLeggiermenteReprise
  \tuplet 3/2 { f-2->( g f } ef af-2 c4-.) |
  \upperLeggiermenteC
  \upperLeggiermenteReprise
  \tuplet 3/2 { f8-2->( g f } ef af c4-4) |
  % Slur clear of the flat
  f-5-\tweak details.accidental-collision #1000 ( ef8 df g,4-.) |
  % Chord fingerings left of the notes, as in the source
  \set fingeringOrientations = #'(left)
  % Natural above the trill, as in the source
  af r <c,-2>->(\trill^\markup \natural |
  bf-.-1) d8-2( ef <d f>4 |
  bf-.) ef8-2( f <ef g>4 |
  bf-.-1) f'8-2( g <f af>4) |
  \upperThemeSequence
  \upperThemeOctaves
  <bf bf'>-! f'8-2( g <f af>4) |
  <df g bf>-^ r r |
  R2. |
  r4 r <df g bf>8-.-4 <df g bf>-. |
  <<
    {
      bf'4->-4( c8 bf af4-3-.) |
      af-4->( bf8 af g4-.) |
      g-4->( af8 g f4-.) |
    }
    \\
    {
      <df g>2 c4 |
      cf2 bf4 |
      bf2 af4 |
    }
  >>
  R2. \caesura |
  \tempo "a tempo" R2.*4 |
  \barNumberCheck 247
  ef8-4-. ef-3-. ef-2-. ef-1-. ef4-4-^ |
  g,8-1( bf ef g-1 c4-4-^) |
  % Slurs of the grace notes clear of the accidentals
  % Fingerings of the grace notes clear of their stems
  \acciaccatura { \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.7 . 0)) Slur c8-\tweak self-alignment-X #RIGHT -3 } b4-.-2 \acciaccatura cf8-\tweak self-alignment-X #RIGHT -3 bf4-2-. \acciaccatura bf8-3 a4-.-2 |
  \acciaccatura bff8 af4-. \acciaccatura af8 g4-. \acciaccatura g8 f4-. |
  ef8-4-. ef-. ef-. ef-.-1 ef4---2 |
  c8-1( ef af c-1 f4---4) |
  \acciaccatura g8-\tweak self-alignment-X #RIGHT -3 f4-.-2 \acciaccatura { \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.7 . 0)) Slur f8-\tweak self-alignment-X #RIGHT -3 } e4-.-2 \acciaccatura ff8 ef4-. |
  \acciaccatura ef8 d4-. \acciaccatura eff8 df4-. \acciaccatura df8 c4-. |
  cf8-.-3 cf-.-2 cf-.-1 cf-.-3 cf-. cf-. |
  % Slur clear of the flat
  af-2-\tweak details.accidental-collision #1000 ( cf-1 d f cf'4) |
  \acciaccatura cf8-\tweak self-alignment-X #RIGHT -3 bf4-.-2 \acciaccatura { \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.7 . 0)) Slur bf8-\tweak self-alignment-X #RIGHT -3 } a4-.-2 \acciaccatura bff8 af4-. |
  \acciaccatura af8 g4-. \acciaccatura aff8 gf4-. \acciaccatura gf8 f4-. |
  \acciaccatura f8 g'4-.-3 \acciaccatura g8 f4-. \acciaccatura { \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.7 . 0)) Slur f8 } e4-. |
  \acciaccatura ff8 ef4-. \acciaccatura ef8 d4-. \acciaccatura eff8 df4-. |
  \acciaccatura df8 c4-. \acciaccatura { \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.7 . 0)) Slur c8 } b4-. \acciaccatura cf8 bf4-. |
  \acciaccatura { \shape #'((0 . 0) (0 . 0) (-0.5 . 0) (-0.7 . 0)) Slur bf8 } a4-. \acciaccatura bff8 af4-. \acciaccatura af8 f4-. |
  <ef ef'>-!-^ g8-2( af <g bf>4) |
  % Slur clear of the double flat
  <ef ef'>-!-^ gf8-\tweak details.accidental-collision #1000 ( af <gf bff>4) |
  <ef ef'>-!-^ f8( g <f af>4) |
  <g bf bf,>2-^ <g bf bf,>8-. <g bf bf,>-. |
  <<
    {
      <bf bf,>2.-^ |
      <bf bf,>-^ |
      % Chord fingerings left of the notes, as in the source
      \set fingeringOrientations = #'(left)
      <g-5>2->( <f-5>4-.) |
      <f-5>2->( <ef-5>4-.) |
      <ef ef,>2.-> |
      <ef ef,>-> |
      <ef ef,>-> |
      <bf g bf,>2-^ <bf g bf,>8-. <bf g bf,>-. |
      <bf bf,>2.-^ |
      <bf bf,>2.-^ |
      cf8-5-. cf-4-. cf-3-. cf-2-. cf-1-. cf-3-. |
      cf8-5( bf g ef bf4-.-1) |
      <bf bf'>2.-^ |
      <bf bf'>-^ |
      c'8-5-. c-4-. c-3-. c-2-. c-1-. c-3-. |
      c-5( bf g ef bf4-1-.) |
      cf'8-5-. cf-. cf-. cf-. cf-1-. cf-3-. |
    }
    \\
    {
      % Chord fingerings left of the notes, as in the source
      \set fingeringOrientations = #'(left)
      % Fingering above the note, as in the source
      <g'-3>4( af8 g f4-.^2) |
      <f-3>( g8 f ef4-.) |
      bf-2( c8-3 bf-2 af4-.-1) |
      af-2( bf8-3 af-2 g4-.) |
      ef( af8-2 bf <af c>4-.) |
      ef( af8 bf <af cf>4-.) |
      ef( g8 af <g bf>4-.) |
      s2. |
      \upperCodaInner
      d8 s8 s4 s |
      s2. |
      \upperCodaInner
      d8 s8 s2 |
      s2. |
      d8 s8 s2 |
    }
  >>
  cf'8-5( bf af f d4-.) |
  g'8(-5 f d cf af4-.) |
  cf'8-5( af f d cf4-.) |
  % Ottava 8 clear of the fingering and the slur
  \tweak extra-offset #'(0 . 2) \ottava 1
  % Slur clear of the flat
  cf''8-4-\tweak details.accidental-collision #1000 ( g-2 cf-5 af-3 f d-1 |
  \ottava 0
  cf-4 g-2 cf-5 af f d |
  cf-4 g-2 cf-5 af f d |
  \change Staff = "lower"
  \voiceOne
  cf-4 g cf-5 af f d |
  % Fingerings under the cross-staff slur, clear of the accelerando and the ottava above it
  \override Fingering.avoid-slur = #'inside
  ef) r g-1( af bf c-1 |
  \oneVoice
  \change Staff = "upper"
  d ef f-1 g af a-1 |
  % Accelerando clear of the cross-staff slur
  \once \override Score.MetronomeMark.outside-staff-padding = #2
  \tempo "accelerando" c-4 bf-3 g af bf c-1 |
  d ef f-1 g af a-1 |
  c-4 bf g-1 af bf c-1 |
  % Ottava 8 clear of the cross-staff slur
  \tweak outside-staff-padding #2 \ottava 1
  d ef f-1 g af a-1 |
  c-4 bf g-1 af a-1 bf-3 |
  c bf g-1 af a-1 bf |
  \revert Fingering.avoid-slur
  ef-!) r g,-1( af a-1 bf-3 |
  ef4-!-5) g,8( af a bf |
  ef4-!) g,8( af a bf |
  ef4-!) g,8( af a bf |
  ef4-!) g,8( af a bf |
  ef4-!) g,8( af a bf |
  ef4-.) g,8( af a bf |
  ef4-.) g,8( af a bf |
  ef4-.) \ottava 0 r r |
  R2. |
  <g,, bf ef g>4-! r r |
  <g, bf ef g>-! <g bf ef g>-! <g bf ef g>-! |
  \change Staff = "lower"
  \voiceOne ef,2.\fermata |
  % Final bar line in the upper staff too
  \change Staff = "upper"
  \fine
}

% Passages that occur more than once in the lower staff

lowerThemeAEnd = {
  ef,4-. <bf' ef g> <bf ef g> |
  d,-. <bf' f' af> <bf f' af> |
}

lowerThemeA = {
  bf4-. <bf' f' af> <bf f' af> |
  \lowerThemeAEnd
}

lowerThemeB = {
  ef,4-. <bf' df g>-. e,-5( |
  f-.-4) <af f'>-. af,-. |
}

lowerThemeC = {
  bf4-. <g' ef'> <g ef'> |
  bf,-. <f' d'> <bf d> |
}

lowerThemeOctaves = {
  <ef, ef,>4-! <bf' ef g> <bf ef g> |
  <bf bf,>-! <bf d af'> <bf d af'> |
}

lowerLeggiermenteA = {
  af,4 <ef' af c> <ef af c> |
  af, <ef' af c> <ef af c> |
  af, <d af' b> <d af' b> |
}

lowerLeggiermenteB = {
  af <ef' af c> <ef af c> |
  d <af' b f'> <af b f'> |
}

lowerLeggiermente = {
  \lowerLeggiermenteA
  \lowerLeggiermenteB
  ef \clef treble <c' ef af> <c ef af> |
  \clef bass ef, \clef treble <df' ef g> <df ef g> |
}

lowerDflatOpening = {
  % Fingerings below the chords, as in the source
  af,4-. <ef'_5 c'_2>( <af_3 gf'_1>) |
  af,-. <ef' c'>( <af gf'>) |
}

lowerDflatCadence = {
  df,4-. <f df'>( <af f'>) |
  % Fingerings below the chords, as in the source
  gf,-. <gf'_5 d'_2>( <bf_3 ef_1>) |
  af,-. <f'_5 c'_2>( <af_3 df_1>) |
}

lowerStaccatissimo = {
  <ef bf' df>4-! r <ef bf' df>-! |
  <ef bf' df>-! r <ef bf' df>-! |
  af, <ef' af c> <ef af c> |
  af, << { <af' b>4( <af c>-!) } \\ { d,8-5( f-3) ef4-4 } >> |
  % Fingering of the lower note, below the chord, as in the source
  <ef bf' df>-!_5 r <ef bf' df>-! |
}

lowerConAnima = {
  df,4-. <df' af' cf> <df af' cf> |
  gf,-. <df' gf bf> <df gf bf> |
  % Fingering of the lower note, below the chord, as in the source
  % Fingering below the stem, clear of it
  gf,-. <d'-\tweak add-stem-support ##t _4 bf'>( <ef bf'>) |
  af,-. <ef' af c> <ef af c> |
  af,-. <ef' af c> <ef af c> |
  af,-. <ef' af c> <ef af c> |
  <<
    {
      r <af df> <af df> |
    }
    \\
    {
      df,2. |
    }
  >>
  df4-. \clef treble <df' af' cf> <df af' cf> |
  \clef bass df,-. \clef treble <df' af' cf> <df af' cf> |
  gf,-. <df' gf bf> <df gf bf> |
}

lowerAcciaccatura = {
  a,4-. <f' c' ef> <f c' ef> |
  bf,-. <f' bf df> <f bf df> |
  ef-. <bf' c gf'> <bf c gf'> |
  f-. <bf df f> <bf df f> |
  f-. <a ef' f> <a ef' f> |
}

lowerDolceA = {
  cf4 <gf' af ef'> <gf af ef'> |
  <<
    { r <f cf'> <f cf'> | }
    \\
    { df2. | }
  >>
}

lowerDolceB = {
  gf,4 <df' bf'> <df bf'> |
  <<
    { r <gf df'> <gf df'> | }
    \\
    { bf,2. | }
  >>
}

lowerCodaEnd = {
  ef,4 <bf' ef g> <bf ef g> |
  ef, <bf' f' af> <bf f' af> |
}

lowerCoda = {
  ef,4 <bf' ef g> <bf ef g> |
  ef, <bf' d af'> <bf d af'> |
  \lowerCodaEnd
}

lower = \relative c {
  \global
  \clef bass

  R2.*4 | %m1
  \barNumberCheck 5
  \repeat volta 2 {
    \lowerThemeA
    \lowerThemeB
    \lowerThemeC
    <<
      {
        r4 <bf ef> <bf ef> |
      }
      \\
      {
        ef,2. |
      }
    >>
    \lowerThemeA
    \lowerThemeB
    \lowerThemeC
  }
  \alternative {
    {
      <ef, bf' ef>4 r r |
    }
    {
      <<
        { r <g ef'>( <g df'>) | }
        \\
        { ef2 ef4 | }
      >>
    }
  }
  \lowerLeggiermente
  af <c ef af> <c ef af> |
  \clef bass
  \lowerLeggiermente
  <<
    % Slur below, so that it does not read as a tie
    { r <c af'>_( <f af>) |}
    \\
    { af,2. |}
  >>
  \clef bass <bf, bf'>4-! <bf' f' af> <bf f' af> |
  ef,-! <bf' ef g> <bf ef g> |
  d,-! <bf' f' af> <bf f' af> |
  \lowerThemeB
  \lowerThemeC
  <<
    { r <bf ef> <bf ef> |}
    \\
    { ef,2. |}
  >>
  \lowerThemeA
  \lowerThemeB
  bf4-. <g' ef'> <g ef'> |
  bf,-. <f' d'> <bf d>~ |
  <ef, bf' ef> r <ef g df'> |
  \lowerLeggiermente
  <<
    { r <c ef af> <c ef af> | }
    \\
    { af2. | }
  >>
  \clef bass
  \lowerLeggiermenteA
  \lowerLeggiermenteB
  <<
    {
      r4 <af c ef> <af c ef> |
      r <bf df ef> <bf ef df> |
    }
    \\
    {
      ef,2. |
      ef2. |
    }
  >>
  % Slur starting above the stem of its first note, clear of it
  af,4-\shape #'((1.1 . 2.3) (0.7 . 1.5) (0.2 . 0.3) (0 . 0)) ( <ef' c'>) r |
  \section
  \key df \major
  \repeat volta 2 {
    \lowerDflatOpening
    % Fingerings below the chords, as in the source
    df,-. <f_5 df'_2>( <af_4 f'_1>) |
    df,-. <f df'>( <af f'>) |
    % Fingerings below the second chord, as in the source
    af,-. <ef' c'-2>( <af_3 gf'_1>) |
    af,-. <ef' c'>( <af gf'>) |
    <<
      {
        r af( c) |
        \oneVoice <df, df'>-. <f df'-2>4( <af f'>) |
      }
      \\
      { df,2. | }
    >>
    af4-. <ef' c'>( <af gf'>) |
    af,-. <ef' c'>( <af gf'>) |
    df,,-. <f' df'>( <af f'>) |
    \lowerDflatCadence
    af, <ef' af c> <ef af c> |
  }
  \alternative {
    {
      <df af' df> r r |
    }
    {
      <df af' df> r <df af' df> |
    }
  }
  \lowerStaccatissimo
  <ef bf' df>-! r <ef bf' df>-! |
  ef, <g' df'> <ef df'> |
  af, <af' c> <ef c'> |
  \lowerStaccatissimo
  <ef bf' df>-! r <ef bf' df>( |
  <af c>) r r |
  R2. |
  \lowerDflatOpening
  df,,4-. <f' df'-2>( <af f'>)-4-1 |
  df,-. <f df'>( <af f'>) |
  af,4-. <ef' c'>( <af gf'>) |
  af,-. <ef' c'>( <af gf'>) |
  <<
    {
      r af( c |
      \oneVoice <df, df'>-.) <f df'-2>4( <af f'>) |
    }
    \\
    { df,2. | }
  >>
  af4-. <ef' c'-2>( <af-3 gf'-1>) |
  af,4-. <ef' c'>( <af gf'>) |
  df,,-. <f' df'-2>( <af f'>) |
  \lowerDflatCadence
  af,-. <ef' af c> <ef af c> |
  <df af' df> r r |
  \repeat volta 2 {
    df,-. <df' af' cf> <df af' cf> |
    \lowerConAnima
    % Fingering of the lower note, below the chord, as in the source
    gf,-. <d'_4 bf'>( <ef bf'>) |
    af,-. <ef' af c> <ef af c> |
    af,-. <ef' af c> <ef af c> |
    af,-. <ef' af c> <ef af c> |
  }
  \alternative {
    {
      <df af' df> r r |
    }
    {
      <df af' df> r r \clef bass |
    }
  }
  \repeat volta 2 {
    \grace s8 bf,4-. <f' df'> <f df'> |
    \lowerAcciaccatura
    bf,-. <f' df'> <f df'> |
    bf,-. <f' df'> <f df'> |
    bf,-. <f' df'> <f df'> |
    \lowerAcciaccatura
    <bf df f> r r |
    R2. |
    df,,4-. <df' af' cf> <df af' cf> |
    \lowerConAnima
    gf,-. <d' bf'>( <ef bf'>) |
    af,-. <ef' af c> <ef af c> |
    af,-. <ef' af c> <ef af c> |
    af,-. <ef' af c> <ef af c> |
  }
  \alternative {
    {
      <df af' df>-! r r |
    }
    {
      <df af' df>-! r r | \clef bass
    }
  }
  <<
    {
      r <gf, df'> <gf df'> |
    }
    \\
    {
      bf,2. |
    }
  >>
  \lowerDolceA
  \lowerDolceB
  \lowerDolceA
  \lowerDolceB
  % Fingering of the lower note, below the chord, as in the source
  cf4 <g'_3( ef'> <af) ef'> |
  <<
    { r <f cf'> <f cf'> | }
    \\
    { df2. | }
  >>
  \lowerDolceB
  \lowerDolceA
  gf,4 <df' bf'> r |
  % Fingerings of the lower notes, below the chords, as in the source
  <bf bf,>-. r <af'_3 bf f'>->( |
  % Slur clear of the natural after the line break
  <g_4 bf e>) r <gf_4 bf ef>->-\shape #'(() ((0 . 0.35) (0 . 0.35) (0 . 0.35) (0 . 0.35))) ( |
  <f_5 bf d>) <bf, bf,>8-. <bf bf,>-. <bf bf,>4-. |
  <bf bf,>8-. <bf bf,>-. <bf bf,>4-. <bf bf,>8-. <bf bf,>-. |
  <bf bf,>4-. r <bf af'-2>( |
  <bf g'-1>) r <bf gf'>( |
  <bf f'>) r r |
  R2. |
  \section
  \key ef \major
  <bf bf,>4-! <bf' f' af> <bf f' af> |
  <ef, ef,>-! <bf' ef g> <bf ef g> |
  <bf bf,>-! <bf f' af> <bf f' af> |
  \lowerThemeB
  \lowerThemeC
  <<
    { r <bf ef> <bf ef> | }
    \\
    { ef,2. | }
  >>
  <bf bf'>4-! <bf' f' af> <bf f' af> |
  \lowerThemeOctaves
  \lowerThemeB
  bf-. <g' ef'> <g ef'> |
  bf,-. <f' d'> <bf~ d> |
  <ef, bf' ef> r <ef g df'> |
  \lowerLeggiermente
  af <c ef af> <c ef af> |
  \clef bass
  \lowerLeggiermente
  <<
    { r <c af'> <c f af> | }
    \\
    { af2. | }
  >>
  \clef bass <bf bf,>4-. <bf f' af> <bf f' af> |
  \lowerThemeAEnd
  ef,-. <bf' df g>-. e,( |
  f-.) <af f'>-. af,-. |
  \lowerThemeC
  <<
    { r <bf ef> <bf ef> | }
    \\
    { ef,2. | }
  >>
  <bf bf,>4-! <bf' f' af> <bf f' af> |
  \lowerThemeOctaves
  <bf ef, df' g>-^\arpeggio r r |
  R2. |
  r4 r e,-. |
  f-. <af f'>-. af,-. |
  bf-. <g' ef'> <g ef'> |
  bf,-. <f' bf d> <f bf d> |
  R2. |
  ef,4 <bf' g'> <bf g'>-^ |
  ef,4 <bf' g'> <bf g'>-^ |
  ef,4 <bf' g'> <bf g'>-^ |
  ef,4 <bf' g'> <bf g'>-^ |
  ef,4 <bf' g'> <bf g'> |
  ef,4 <bf' g'> <bf g'> |
  ef,4 <ef' g df'> <ef g df'> |
  <ef g df'> <ef g df'> <ef g df'> |
  ef, <ef' af c> <ef af c> |
  ef, <ef' af c> <ef af c> |
  ef, <ef' af c> <ef af c> |
  <ef af c> <ef af c> <ef af c> |
  <ef ef,> <ef af d> <ef af d> |
  <ef ef,> <ef af d> <ef af d> |
  <ef ef,> <ef af cf d> <ef af cf d> |
  <ef af cf d> <ef af cf d> <ef af cf d> |
  <ef af cf d> <ef af cf d> <ef af cf d> |
  <ef af cf d> <ef af cf d> <ef af cf d> |
  <ef af bf d> <ef af bf d> <ef af bf d> |
  <ef af bf d> <ef af bf d> <ef af bf d> |
  <ef ef,>-! \clef treble <df' ef g bf> <df ef g bf> |
  \clef bass <ef, ef,>-! \clef treble <c' ef gf bff> <c ef gf bff> |
  \clef bass <ef, ef,>-! \clef treble <cf' ef f af> <cf ef f af> |
  \clef bass <ef, ef,>-! <g bf ef g> <g bf ef g> |
  <bf, bf,>-! <af' bf d f> <af bf d f> |
  <ef ef,>-! <g bf ef> <g bf ef> |
  <bf bf,>-! <bf d af f> <bf d af f> |
  <ef, ef,>-! <ef bf' df> <ef bf' df> |
  <af af,> <af c ef,> <af c ef,> |
  <af af,> <af cf ef,> <af cf ef,> |
  ef, <bf' ef g> <bf ef g> |
  \lowerCoda
  \lowerCoda
  \lowerCodaEnd
  ef, <bf' f' af> <bf f' af> |
  ef, <bf' f' af> <bf f' af> |
  ef, <bf' f' af> <bf f' af> |
  <ef ef,> <ef af cf d> r |
  <ef af cf d> <ef af cf d> r |
  <ef af cf d> <ef af cf d> r |
  \voiceTwo R2. |
  <ef, ef,>8 r r4 r |
  \oneVoice
  R2. |
  r4 <g' bf ef> <g bf ef g> |
  <g bf ef g> <g bf ef g> <g bf ef g> |
  <g bf ef g> <g bf ef g> <g bf ef g> |
  <g bf ef g> <g bf ef g> <g bf ef g> |
  <g bf ef g> <g bf ef g> <g bf ef g> |
  <g bf ef g> <g bf ef g> <g bf ef g> |
  <g bf ef g> r r |
  <g ef ef'> r r |
  <g bf ef g> r r |
  \clef treble <bf g' bf> r r |
  <ef g ef'> r r |
  <bf g' bf> r r |
  <g' ef' g>-. r r |
  <bf g' bf>-. r r |
  <g' ef' g>-. r r |
  R2. |
  <ef bf ef,>4-! r r |
  \clef bass <ef, bf ef,>-! <ef bf ef,>-! <ef bf ef,>-! |
  \voiceTwo <ef,, ef,>2. |
  \fine
}

% Passages that occur more than once in the dynamics

dynamicsTheme = {
  s4 s s\! |
  s\sf s s |
  s\p s s |
}

dynamicsDecrescendo = {
  s4\> s s |
  s2. |
  s4 s s\! |
}

dynamicsCrescendo = {
  s4\f s s |
  s\< s s |
  s s s\! |
}

dynamicsSforzando = {
  s4\sf s s |
  \dynamicsDecrescendo
}

dynamicsLeggiermente = {
  s8\< s s s s s\! |
  s\> s s s s s\! |
  s2. |
  s8\< s s s s s\! |
  s2. |
}

dynamicsLeggiermenteEnd = {
  s4 s8\< s s4\! |
  s4\p s s |
  s s s |
}

dynamicsConAnima = {
  s4\f s s |
  s s8 s\< s4 |
  s s s\! |
  s s\parenthesize \> s\! |
}

dynamics = {
  \global

  s4\f s s |
  s2.*3 |
  \repeat volta 2 {
    s4\parenthesize \f s s\< |
    s2.|
    \dynamicsTheme
    \dynamicsDecrescendo
    \dynamicsCrescendo
    \dynamicsSforzando
  }
  \alternative {
    { s2. | }
    { s4 s\> s8 s\! | }
  }
  s4\p\< s s\! |
  s\> s s8 s\! |
  s2. |
  s4\< s s8 s\! |
  s2.*2 |
  s4\p s s |
  s s s |
  \dynamicsLeggiermente
  \dynamicsLeggiermenteEnd
  s\f s s\< |
  s s s |
  s s s\! |
  s4\sf s\> s |
  s2.*3 |
  s4 s s\! |
  s8\p s\< s s s4\! |
  s8\< s s s s4\! |
  s8\< s s s s4\! |
  \dynamicsSforzando
  s4 s8\p s s s |
  \dynamicsLeggiermente
  \dynamicsLeggiermenteEnd
  \dynamicsLeggiermente
  s4 s8\< s s4\! |
  s2. |
  s2. |
  \repeat volta 2 {
    s2\mf s4 |
    s2.*5 |
    s4\> s s\! |
    s2.*8 |
  }
  \alternative {
    { s4\sf s s | }
    { s\sf s s\ff | }
  }
  s2.*2 |
  s8\p s8 s2 |
  s2.|
  s4\f s s |
  s2. |
  s4\p\< s s |
  s s s8 s\! |
  s4\ff s s |
  s2. |
  s8\p s s2 |
  \tuplet 3/2 { s8\> s s\! } s2 |
  s4\f s s |
  s2. |
  s8\< s-"dolce" s2|
  s2. |
  s2\mf s4 |
  s2.*4 |
  s4 s8\< s s4\! |
  s\> s s\! |
  s2.*9 |
  \repeat volta 2 {
    s4\f s s |
    s4 s8 s\< s4 |
    s\! s2 |
    s4 s\parenthesize \> s\! |
    s s\p s |
    s2.*3 |
    \dynamicsConAnima
    s4 s\p s |
    s2.*2 |
  }
  \alternative {
    { s2. | }
    { s4 s s\p | }
  }
  \repeat volta 2 {
    \grace s8 s4\p s s |
    s2. |
    s4\> s s |
    s2.*2 |
    s4 s s\! |
    s\p s s |
    s\< s s |
    s2. |
    s4 s s\! |
    s2.*2 |
    % Cresc. clear of the bar line that crosses it
    % Part after a line break without text, as a plain \cresc prints it
    s4 s s-\tweak bound-details.left.text \markup \override #'(thickness . 3) \whiteout "cresc." -\tweak bound-details.left-broken.text ##f \cresc |
    s2. |
    s2. |
    s4 s s |
    \dynamicsConAnima
    s s\mf s |
    s2.*3 |
    \dynamicsConAnima
    s4 s\mf s |
    s2.*2 |
  }
  \alternative {
    { s2. | }
    { s4 s s8\p s | }
  }
  s8-"dolce" s8 s\< s s s\! |
  s2\> s4\! |
  s8 s s s\< s s\! |
  s4\> s8\! s\< s s |
  s s s s s s\! |
  s4\> s s\! |
  s2. |
  s8 s\< s4 s |
  s s s8 s\! |
  s4\> s s\! |
  s8\< s s s s s\! |
  s4\> s s\! |
  s8\< s s4 \tuplet 3/2 {s8 s s\!} |
  s4\> s s\! |
  s2.*2 |
  s4\p s s |
  s2. |
  s4 s8\ff s s4 |
  s2. |
  s4 s\p s |
  s2. |
  s4 s8\cresc s s4 |
  s s s8 s\! |
  s4\f s s |
  s s8\< s s4 |
  \dynamicsTheme
  s4\> s s |
  s2. |
  s4\! s s |
  s\sf s s |
  s\sf s s |
  s\sf s s |
  s\sf s s |
  s2. |
  s8\> s s2 |
  s s4\! |
  s s8\p s s4 |
  \dynamicsLeggiermente
  s4 s8\< s s4 |
  s\> s s |
  s s s\! |
  \dynamicsLeggiermente
  s4 s\< s\! |
  s s8\> s s4\! |
  s2. |
  \dynamicsCrescendo
  s2\sf s4 |
  s2. |
  \dynamicsDecrescendo
  s4\sf s s |
  s\sf s s |
  s\sf s8\< s s4\! |
  s\sf s s |
  s2. |
  % Text of the poco rit. spanner, clear of the bar line that crosses it
  \override TextSpanner.bound-details.left.text = \markup \override #'(thickness . 3) \whiteout "poco rit. "
  % Text not repeated after a line break
  \override TextSpanner.bound-details.left-broken.text = ##f
  s4 s s8\p\startTextSpan s |
  s4\> s s |
  s2. |
  s4 s s\!\stopTextSpan |
  s2. |
  % Pp clear of the bar line that crosses it
  s4-\tweak whiteout #3 \pp s s |
  s2.*3 |
  s8\p s s2 |
  s2. |
  s4-"poco a poco" s s |
  s s s |
  s s s |
  s s s |
  s\cresc s s |
  s s s |
  s s s |
  s\< s s\! |
  s s s\> |
  s s s\! |
  s\f s s |
  s2.*3 |
  s4\ff s8\< s s4\! |
  s s8\< s s4\! |
  s s8\< s s4\! |
  s2\sf s4 |
  s2.*4 |
  s4 s4\dim s |
  s s s |
  s s s |
  s s s |
  s2. |
  s4 s s |
  s8\p s s2 |
  s2. |
  s4\pp s s |
  s2.*3 |
  s8 s8\cresc s2 |
  s4 s s |
  s2. |
  s4 s s |
  s8\ff s s2 |
  s2.*3 |
  s8 s\p s2 |
  s2.*3 |
  s8\cresc s s2 |
  s4 s s |
  s s s8 s\! |
  s2. |
  s4 s\dim s |
  s s s |
  s s s |
  s4 s s |
  s4 s s |
  % Smorzando clear of the bar line that crosses it
  s4 s8\textDecresc \markup \override #'(thickness . 3) \whiteout "smorzando" s s4 |
  s2. |
  s2. |
  s4\! s s |
  s2. |
  s4\sf s s |
  s\ff s s |
}


% Passages that occur more than once in the pedal

% Pedal held through two bars
pedalTwoBars = {
  s4\sustainOn s s |
  s s s\sustainOff |
}

pedalTheme = {
  s4\sustainOn s s\sustainOff |
  s\sustainOn s s\sustainOff |
  s\sustainOn s s\sustainOff |
  s\sustainOn s\sustainOff s |
  s2. |
  s4\sustainOn s s\sustainOff |
  s\sustainOn s s\sustainOff |
  s2. |
  s4\sustainOn s s\sustainOff |
}

pedalLeggiermente = {
  \pedalTwoBars
  \repeat unfold 4 { s4\sustainOn s s\sustainOff | }
}

pedalDflat = {
  \repeat unfold 3 \pedalTwoBars
  s2. |
  s4\sustainOn s s\sustainOff |
  \repeat unfold 2 \pedalTwoBars
}

pedalConAnima = {
  \pedalTwoBars
  s4\sustainOn s s |
  s s\sustainOff s |
  s\sustainOn s s |
  s s s |
  s s s\sustainOff |
}

pedal = {
  \global

  s2.*4 |
  \repeat volta 2 {
    \pedalTheme
    s2.*6 |
  }
  \alternative {
    { s2. | }
    { s2. | }
  }
  \pedalLeggiermente
  s4\sustainOn s s\sustainOff |
  s2. |
  \pedalLeggiermente
  s2.*34 |
  \repeat volta 2 {
    \pedalDflat
    s2.*3 |
  }
  \alternative {
    { s2. | }
    { s2. | }
  }
  s2.*2 |
  s4\sustainOn s s\sustainOff |
  s2.*7 |
  s4\sustainOn s s\sustainOff |
  s2.*3 |
  s4\sustainOn s s\sustainOff |
  s2. |
  \pedalDflat
  s2.*4 |
  \repeat volta 2 {
    \pedalConAnima
    s4 s s |
    \pedalConAnima
  }
  \alternative {
    { s2. | }
    { s2. | }
  }
  \repeat volta 2 {
    \grace s8 s2.*8 |
    \repeat unfold 4 { s4\sustainOn s s\sustainOff | }
    s2.*4 |
    \pedalConAnima
    s4 s s |
    \pedalConAnima
  }
  \alternative {
    { s2. | }
    { s2. | }
  }
  s2.*24 |
  \pedalTheme
  s4\sustainOn s s\sustainOff |
  s\sustainOn s s\sustainOff |
  s2.*39 |
  s4\sustainOn s s |
  s2.*4 |
  s4 s s\sustainOff |
  s2.*2 |
  \pedalTwoBars
  s2.*2 |
  \repeat unfold 3 \pedalTwoBars
  \pedalLeggiermente
}



\score {
  \new PianoStaff \with { instrumentName = "Piano" }
  <<
    \new Staff = "upper" \upper
    \new Dynamics = "dynamics" \dynamics
    \new Staff = "lower" \lower
    \new Dynamics = "pedal" \pedal
  >>

  \layout {}
}

\score {
  \unfoldRepeats <<
    \new Staff = "upper" << \dynamics \upper \pedal >>
    \new Staff = "lower" << \dynamics \lower \pedal >>
  >>

  \midi {
    \context { \Staff \accepts Dynamics }
    \context { \Staff \consists "Dynamic_performer" }
    \tempo 4 = 180
  }
}
