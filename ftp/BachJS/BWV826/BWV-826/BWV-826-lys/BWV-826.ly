\version "2.26.0"
\language "deutsch"
\include "Commons.ily"

\header {
  title = "Partita II"
  composer = "J. S. Bach"
  opus = "BWV 826"
  mutopiatitle = "Partita No. 2 in C minor"
  mutopiacomposer = "BachJS"
  mutopiainstrument = "Harpsichord"
  source = "Bach-Gesellschaft Ausgabe, Band 3, Leipzig: Breitkopf & Härtel, 1853"
  style = "Baroque"
  license = "CC-BY-4.0"
  maintainer = "Eugenio Giovine"
}

\score {
  \new PianoStaff <<
    \new Staff = "up" <<
      \include "Sinfonia/Global.ily"
      \new Voice { \voiceOne \include "Sinfonia/One.ily" }
      \new Voice { \voiceTwo \include "Sinfonia/Two.ily" }
      \new Voice { \voiceFour \include "Sinfonia/Three.ily" }
    >>
    \new Staff = "down" <<
      \clef "bass"
      \include "Sinfonia/Global.ily"
      \new Voice { \voiceOne \include "Sinfonia/Four.ily" }
      \new Voice { \voiceTwo \include "Sinfonia/Five.ily" }
      \new Voice { \voiceFour \include "Sinfonia/Six.ily" }
    >>
  >>
  \header {
    piece = "Sinfonia"
  }
  \layout { }
  \midi { }
}

allemande = \new PianoStaff <<
  \new Staff = "up" <<
    \include "Allemande/Global.ily"
    \new Voice { \voiceOne \include "Allemande/One.ily" }
    \new Voice { \voiceTwo \include "Allemande/Two.ily" }
    \new Voice { \voiceFour \include "Allemande/Three.ily" }
  >>
  \new Staff = "down" <<
    \clef "bass"
    \include "Allemande/Global.ily"
    \new Voice { \include "Allemande/Four.ily" }
    \new Voice { \voiceTwo \include "Allemande/Five.ily" }
  >>
>>

\score {
  \allemande
  \header {
    piece = "Allemande"
  }
  \layout {
    \context {
      \Staff
      \consists Span_arpeggio_engraver
      connectArpeggios = ##t
    }
  }
}

\score {
  \unfoldRepeats \allemande
  \midi { }
}

courante = \new PianoStaff <<
  \new Staff = "up" <<
    \include "Courante/Global.ily"
    \new Voice { \voiceOne \include "Courante/One.ily" }
    \new Voice { \voiceTwo \include "Courante/Two.ily" }
    \new Voice { \voiceFour \include "Courante/Three.ily" }
  >>
  \new Staff = "down" <<
    \clef "bass"
    \include "Courante/Global.ily"
    \new Voice { \include "Courante/Four.ily" }
    \new Voice { \voiceTwo \include "Courante/Five.ily" }
    \new Voice { \voiceFour \include "Courante/Six.ily" }
  >>
>>

\score {
  \courante
  \header {
    piece = "Courante"
  }
  \layout {
    \context {
      \Staff
      \consists Span_arpeggio_engraver
      connectArpeggios = ##t
    }
  }
}

\score {
  \unfoldRepeats \courante
  \midi { }
}

sarabande = \new PianoStaff <<
  \new Staff = "up" <<
    \include "Sarabande/Global.ily"
    \new Voice { \voiceOne \include "Sarabande/One.ily" }
    \new Voice { \voiceTwo \include "Sarabande/Two.ily" }
  >>
  \new Staff = "down" <<
    \clef "bass"
    \include "Sarabande/Global.ily"
    \new Voice { \include "Sarabande/Three.ily" }
  >>
>>

\score {
  \sarabande
  \header {
    piece = "Sarabande"
  }
  \layout { }
}

\score {
  \unfoldRepeats \sarabande
  \midi { }
}

% The following passages recur in the Rondeau.  They have no \relative
% of their own, so each takes its octaves from the note before it in
% Rondeau/One.ily or Rondeau/Three.ily, as if it were written there.

% Bars 2 to 6 of the upper staff, also bars 10 to 14, 34 to 38, 42 to 46
% and 74 to 78
rondeauUpperSequence = {
  es4 f8 |
  g8 as,8 r8 |
  f'8 g,8 r8 |
  es'8 f,8 r8 |
  d'8 es,8 r8 |
}

% Bars 8 to 15 of the upper staff, also bars 40 to 47 and 72 to 79
rondeauUpperTail = {
  h16 a16 g8 r8 |
  c'8 c,8 d8 |
  \rondeauUpperSequence
  r16 c'16 d,16 f16 c'16 h16 |
}

% Bars 2 to 15 of the upper staff, also bars 34 to 47
rondeauUpperRefrain = {
  \rondeauUpperSequence
  r8 c'16 h16 c16 d16 |
  \rondeauUpperTail
}

% Bars 3 to 6 of the lower staff, also bars 11 to 14, 35 to 38 and
% 43 to 46
rondeauLowerSequence = {
  es8 r8 f8 |
  d8 r8 es8 |
  c8 r8 d8 |
  h8 r8 \clef "bass" c8 |
}

% Bars 3 to 15 of the lower staff, also bars 35 to 47
rondeauLowerRefrain = {
  \rondeauLowerSequence
  as8 f8 d8 |
  g8 r16 f'16 es16 d16 |
  c8 r4 |
  \clef "treble" c'8 c,8 d8 |
  \rondeauLowerSequence
  as8 f8 g8 |
}

rondeau = \new PianoStaff <<
  \new Staff = "up" <<
    \include "Rondeau/Global.ily"
    \new Voice { \include "Rondeau/One.ily" }
    \new Voice { \voiceTwo \include "Rondeau/Two.ily" }
  >>
  \new Staff = "down" <<
    \clef "bass"
    \include "Rondeau/Global.ily"
    \new Voice { \include "Rondeau/Three.ily" }
  >>
>>

\score {
  \rondeau
  \header {
    piece = "Rondeau"
  }
  \layout { }
}

\score {
  \unfoldRepeats \rondeau
  \midi { }
}

capriccio = \new PianoStaff <<
  \new Staff = "up" <<
    \include "Capriccio/Global.ily"
    \new Voice { \include "Capriccio/One.ily" }
  >>
  \new Staff = "down" <<
    \clef "bass"
    \include "Capriccio/Global.ily"
    \new Voice { \voiceOne \include "Capriccio/Two.ily" }
    \new Voice { \voiceTwo \include "Capriccio/Three.ily" }
  >>
>>

\score {
  \capriccio
  \header {
    piece = "Capriccio"
  }
  \layout { }
}

\score {
  \unfoldRepeats \capriccio
  \midi { }
}
