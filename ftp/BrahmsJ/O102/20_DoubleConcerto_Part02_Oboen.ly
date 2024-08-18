%###############################################################################
%#                               H E A D E R                                   #
%###############################################################################
%
%    Composer            : Johannes Brahms (1833 - 1897)
%    work                : Double Concerto for Violin and Violoncello
%                          in A minor (1st movement)
%    Source              : Leipzig: Breitkopf & Härtel, 1926-27. Plate J.B. 14.
%    Type of score       : Score for Oboen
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
\include "./00-Common/DoubleConcerto_Format_Part02_Oboen.ily"
\include "./01-Mvt1/m01_v03_music_OboeI.ily"
\include "./02-Mvt2/m02_v03_music_OboeI.ily"
\include "./03-Mvt3/m03_v03_music_OboeI.ily"
\include "./01-Mvt1/m01_v04_music_OboeII.ily"
\include "./02-Mvt2/m02_v04_music_OboeII.ily"
\include "./03-Mvt3/m03_v04_music_OboeII.ily"
%###############################################################################
%#                          S C O R E    S E C T I O N                         #
%###############################################################################
\book {
  \header {
    subtitle = \markup {
      \abs-fontsize #12 \sans
      \center-column {
        "Part for Oboe"
      }
    }
    subsubtitle = \markup {
      "Brahms - Concerto for Violin and Cello in A Minor"
    }
    instrument = \markup {
      "Oboe"
    }
  }
  \score {
    \new Staff <<
      \new Voice {
        \formatOboeIMvtI
      }
      \new Voice {
        \keepWithTag #'(oboeI) \tempiPartMvtI
      }
      \new Voice {
        \InCueContext \cueVoiceOboeIMvtI
      }
      \new Voice {
        \timeMvtI \nameOboeIMvtI \musicOboeIMvtI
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
        \formatOboeIMvtII
      }
      \new Voice {
        \keepWithTag #'(oboeI) \tempiPartMvtII
      }
      \new Voice {
        \InCueContext \cueVoiceOboeIMvtII
      }
      \new Voice {
        \timeMvtII \nameOboeIMvtII \musicOboeIMvtII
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
        \formatOboeIMvtIII
      }
      \new Voice {
        \keepWithTag #'(oboeI) \tempiPartMvtIII
      }
      \new Voice {
        \InCueContext \cueVoiceOboeIMvtIII
      }
      \new Voice {
        \timeMvtIII \nameOboeIMvtIII \musicOboeIMvtIII
      }
    >>
    \header {
      breakbefore = ##f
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
        \formatOboeIIMvtI
      }
      \new Voice {
        \keepWithTag #'(oboeII) \tempiPartMvtI
      }
      \new Voice {
        \InCueContext \cueVoiceOboeIIMvtI
      }
      \new Voice {
        \timeMvtI \nameOboeIIMvtI \musicOboeIIMvtI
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
        \formatOboeIIMvtII
      }
      \new Voice {
        \keepWithTag #'(oboeII) \tempiPartMvtII
      }
      \new Voice {
        \InCueContext \cueVoiceOboeIIMvtII
      }
      \new Voice {
        \timeMvtII \nameOboeIIMvtII \musicOboeIIMvtII
      }
    >>
    \header {
      breakbefore = ##t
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
        \formatOboeIIMvtIII
      }
      \new Voice {
        \keepWithTag #'(oboeII) \tempiPartMvtIII
      }
      \new Voice {
        \InCueContext \cueVoiceOboeIIMvtIII
      }
      \new Voice {
        \timeMvtIII \nameOboeIIMvtIII \musicOboeIIMvtIII
      }
    >>
    \header {
      breakbefore = ##f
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
