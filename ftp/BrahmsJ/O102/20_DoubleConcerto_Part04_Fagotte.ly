%###############################################################################
%#                               H E A D E R                                   #
%###############################################################################
%
%    Composer            : Johannes Brahms (1833 - 1897)
%    work                : Double Concerto for Violin and Violoncello
%                          in A minor (1st movement)
%    Source              : Leipzig: Breitkopf & Härtel, 1926-27. Plate J.B. 14.
%    Type of score       : Score for Fagotto
%    Typesetter          : Sébastien MANEN
%    Date of initiation  : Thursday 20 April 2023, 19:50
%
%###############################################################################
%#                          I N C L U D E   F I L E S                          #
%###############################################################################
\version "2.26.0"
\include "./00-Common/DoubleConcerto_Header.ily"
\include "./00-Common/DoubleConcerto_Shortcuts.ily"
\include "./00-Common/DoubleConcerto_PaperParts.ily"
\include "./00-Common/DoubleConcerto_LayoutParts.ily"
\include "./00-Common/DoubleConcerto_timeMvt.ily"
\include "./00-Common/DoubleConcerto_NameVoice.ily"
\include "./00-Common/DoubleConcerto_CueVoice.ily"
\include "./00-Common/DoubleConcerto_Tempi.ily"
\include "./00-Common/DoubleConcerto_Format_Part04_Fagotte.ily"
\include "./01-Mvt1/m01_v07_music_FagottoI.ily"
\include "./02-Mvt2/m02_v07_music_FagottoI.ily"
\include "./03-Mvt3/m03_v07_music_FagottoI.ily"
\include "./01-Mvt1/m01_v08_music_FagottoII.ily"
\include "./02-Mvt2/m02_v08_music_FagottoII.ily"
\include "./03-Mvt3/m03_v08_music_FagottoII.ily"
%###############################################################################
%#                          S C O R E    S E C T I O N                         #
%###############################################################################
\book {
  \header {
    subtitle = \markup {
      \fontsize #3 \sans
      \center-column {
        "Part for Fagotte"
      }
    }
    subsubtitle = \markup {
      "Brahms - Concerto for Violin and Cello in A Minor"
    }
    instrument = \markup {
      "Fagotte"
    }
  }
  \score {
    \new Staff <<
      \new Voice {
        \formatFagottoIMvtI
      }
      \new Voice {
        \keepWithTag #'(fagottoI) \tempiPartMvtI
      }
      \new Voice {
        \InCueContext \cueVoiceFagottoIMvtI
      }
      \new Voice {
        \timeMvtI \nameFagottoIMvtI \musicFagottoIMvtI
      }
    >>
    \header {
      breakbefore = ##t
      piece = \markup {
        \fill-line {
          \fontsize #4
          I
        }
      }
    }
    \layout {
    }
  }
  \score {
    \new Staff <<
      \new Voice {
        \formatFagottoIMvtII
      }
      \new Voice {
        \keepWithTag #'(fagottoI) \tempiPartMvtII
      }
      \new Voice {
        \InCueContext \cueVoiceFagottoIMvtII
      }
      \new Voice {
        \timeMvtII \nameFagottoIMvtII \musicFagottoIMvtII
      }
    >>
    \header {
      breakbefore = ##f
      piece = \markup {
        \fill-line {
          \fontsize #4
          II
        }
      }
    }
    \layout {
    }
  }
  \score {
    \new Staff <<
      \new Voice {
        \formatFagottoIMvtIII
      }
      \new Voice {
        \keepWithTag #'(fagottoI) \tempiPartMvtIII
      }
      \new Voice {
        \InCueContext \cueVoiceFagottoIMvtIII
      }
      \new Voice {
        \timeMvtIII \nameFagottoIMvtIII \musicFagottoIMvtIII
      }
    >>
    \header {
      breakbefore = ##t
      piece = \markup {
        \fill-line {
          \fontsize #4
          III
        }
      }
    }
    \layout {
    }
  }
  \score {
    \new Staff <<
      \new Voice {
        \formatFagottoIIMvtI
      }
      \new Voice {
        \keepWithTag #'(fagottoII) \tempiPartMvtI
      }
      \new Voice {
        \InCueContext \cueVoiceFagottoIIMvtI
      }
      \new Voice {
        \timeMvtI \nameFagottoIIMvtI \musicFagottoIIMvtI
      }
    >>
    \header {
      breakbefore = ##t
      piece = \markup {
        \fill-line {
          \fontsize #4
          I
        }
      }
    }
    \layout {
    }
  }
  \score {
    \new Staff <<
      \new Voice {
        \formatFagottoIIMvtII
      }
      \new Voice {
        \keepWithTag #'(fagottoII) \tempiPartMvtII
      }
      \new Voice {
        \InCueContext \cueVoiceFagottoIIMvtII
      }
      \new Voice {
        \timeMvtII \nameFagottoIIMvtII \musicFagottoIIMvtII
      }
    >>
    \header {
      breakbefore = ##f
      piece = \markup {
        \fill-line {
          \fontsize #4
          II
        }
      }
    }
    \layout {
    }
  }
  \score {
    \new Staff <<
      \new Voice {
        \formatFagottoIIMvtIII
      }
      \new Voice {
        \keepWithTag #'(fagottoII) \tempiPartMvtIII
      }
      \new Voice {
        \InCueContext \cueVoiceFagottoIIMvtIII
      }
      \new Voice {
        \timeMvtIII \nameFagottoIIMvtIII \musicFagottoIIMvtIII
      }
    >>
    \header {
      breakbefore = ##t
      piece = \markup {
        \fill-line {
          \fontsize #4
          III
        }
      }
    }
    \layout {
    }
  }
}
