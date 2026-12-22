\version "2.13.9"
mystaffsize = #15
%default settings page,font,layout
\include "style.ily"
\include "common.ily"
\include "titling.ily"

\header {
  title = "Membra Jesu nostri"
  subtitle = ""
  composer = "D.Buxtehude"
  mutopiatitle = "Membra Jesu nostri"
  mutopiacomposer = "BuxtehudeD"
  mutopiapoet = ""
  mutopiaopus = ""
  mutopiainstrument = "Voices (SSATB), 2 Violins, 5 Viols, Violone, and Basso Continuo"
  date = "1680"
  source = "manuscript voices and tabulatura Duben Collection"
  style = "Baroque"
  license = "CC-BY-SA-4.0"
  maintainer = "Martin Straeten"
  maintainerEmail = "martin.straeten@gmx.de"
  publishDate = "2010-01-08"
  mutopiaId = "1729"
}

%additional paper settings
\paper{
}
%addition Layout Params
\layout{
  \context { \RemoveEmptyStaffContext	}
  \context { \Score }
  \context { \Staff \override BassFigureContinuation #'transparent = ##t }
  \context { \Lyrics }
  \context { \FiguredBass }
  \context { \ChoirStaff }
}

mPageBreak = \pageBreak
mLineBreak = \break
mSBreak = \break

\include "A_ad_pedes.ily"
\include "B_ad_genua.ily"
\include "C_ad_manus.ily"
\include "D_ad_latus.ily"
\include "E_ad_pectus.ily"
\include "F_ad_cor.ily"
\include "G_ad_faciem.ily"
