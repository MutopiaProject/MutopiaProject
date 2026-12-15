showBrackets = {
  \override TupletBracket.bracket-visibility = ##t
}

hideBrackets = {
  \override TupletBracket.bracket-visibility = ##f
}

showTripletNumber = {
  \override TupletNumber.text = #tuplet-number::calc-denominator-text
}

hideTripletNumber = {
  \set tupletNumberFormatFunction = #'()
}
