\version "2.24.3"
\include "header.ly"

\paper {
  line-width = 180.\mm
}

I = #(string-append "1-" instr ".ly")
II = #(string-append "2-" instr ".ly")
III = #(string-append "3-" instr ".ly")
IV = #(string-append "4-" instr ".ly")
V = #(string-append "5-" instr ".ly")
VI = #(string-append "6-" instr ".ly")
VII = #(string-append "7-" instr ".ly")
VIII = #(string-append "8-" instr ".ly")

\include \I
\include \II
\include \III
\include \IV
\include \V
\include \VI
\include \VII
\include \VIII
