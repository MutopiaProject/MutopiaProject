\version "2.16.0"
\header {
  title = "String Quartet nr. 18 in E minor"
  subtitle = "for 2 violins, viola and cello"
  composer = "Gaetano Donizetti (1797-1848)"

  mutopiacomposer = "DonizettiG"
  mutopiainstrument = "String Quartet: Two Violins, Viola, 'Cello"
  date = "1836 (Napoli)"
  source = "Reproduction of Autograph"
  style = "Classical"
  license = "CC0-1.0"
  maintainer = "Maurizio Tomasi"
  maintainerEmail = "zio_tom78@hotmail.com"

  publishDate = "2013-12-21"
  mutopiaId = "342"
}

% Some useful macros

cresc = \markup {\italic "cresc."}
decresc = \markup {\italic "decresc."}
staccato = \markup {\italic "staccato."}
legato = \markup {\italic "legato."}

tupletNum = \revert TupletNumber #'stencil

noTupletNum = \override TupletNumber #'stencil = ##f

tupletBracket = \override TupletBracket
#'bracket-visibility = ##t

noTupletBracket = \override TupletBracket
#'bracket-visibility = ##f

smartTupletBracket = \override TupletBracket
#'bracket-visibility = #'if-no-beam

includeEdition=
#(define-void-function (parser location)()
   (cond
    ((ly:get-option 'autograph)
     (ly:parser-include-string parser "\\include \"autograph.ily\"\n"))
    (else (ly:parser-include-string parser "\\include \"edited.ily\"\n"))
    )
   )

\includeEdition
