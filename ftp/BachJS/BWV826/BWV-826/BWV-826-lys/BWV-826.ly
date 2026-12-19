\version "2.26.0"
\language "deutsch"
\include "Commons.ily"
#(set-global-staff-size 17)

\header {
  title = "Partita II"
  composer = "J. S. Bach"
  opus = "BWV 826"
  mutopiatitle = "Partita No. 2 in C minor"
  mutopiacomposer = "BachJS"
  mutopiaopus = "BWV 826"
  mutopiainstrument = "Harpsichord"
  source = "Bach-Gesellschaft Ausgabe, Band 3, Leipzig: Breitkopf & Härtel, 1853"
  style = "Baroque"
  license = "Creative Commons Attribution 4.0"
  maintainer = "Eugenio Giovine"
}

\paper {
  ragged-last-bottom = ##f
}

\score {
  \new PianoStaff <<
    \new Staff = "up" <<
      \include "Sinfonia/Global.ily"
      \new Voice { \voiceOne \include "Sinfonia/One.ily" }
      \new Voice { \voiceTwo \include "Sinfonia/Two.ily" }
      \new Voice { \voiceFour \include "Sinfonia/Three.ily"}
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

\pageBreak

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

\pageBreak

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
  \layout {
    \context {
      \Score
      \override SpacingSpanner.common-shortest-duration = \musicLength 2
    }
    \context {
      \Staff
      \consists Span_arpeggio_engraver
      connectArpeggios = ##t
    }
  }
  \header {
    piece = "Courante"
  }
}

\score {
  \unfoldRepeats \courante
  \midi { }
}

\pageBreak

sarabande = \new PianoStaff <<
  \new Staff = "up" <<
    \include"Sarabande/Global.ily"
    \new Voice { \voiceOne \include"Sarabande/One.ily" }
    \new Voice { \voiceTwo \include"Sarabande/Two.ily" }
  >>
  \new Staff = "down" <<
    \clef "bass"
    \include"Sarabande/Global.ily"
    \new Voice { \include"Sarabande/Three.ily" }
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

\pageBreak

\score {
  \new PianoStaff <<
    \new Staff = "up" <<
      \include"Rondeau/Global.ily"
      \new Voice { \include"Rondeau/One.ily" }
      \new Voice { \voiceTwo \include"Rondeau/Two.ily" }
    >>
    \new Staff = "down" <<
      \clef "bass"
      \include"Rondeau/Global.ily"
      \new Voice { \include"Rondeau/Three.ily" }
    >>
  >>
  \header {
    piece = "Rondeau"
  }
  \layout { }
  \midi { }
}

\pageBreak


capriccio = \new PianoStaff <<
  \new Staff = "up" <<
    \include"Capriccio/Global.ily"
    \new Voice { \include"Capriccio/One.ily" }
  >>
  \new Staff = "down" <<
    \clef "bass"
    \include"Capriccio/Global.ily"
    \new Voice { \voiceOne \include"Capriccio/Two.ily" }
    \new Voice { \voiceTwo \include"Capriccio/Three.ily" }
  >>
>>

\score {
  \capriccio
  \header {
    piece = "Capriccio"
  }
  \layout {

  }
}

\score {
  \unfoldRepeats \capriccio
  \midi { }
}
