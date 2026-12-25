%  work         : Double Concerto Op102
%  typesetter   : Sébastien MANEN
%  date         : Thursday 20 April 2023, 19:50
%###############################################################################
%#                          M U S I C   S E C T I O N                          #
%###############################################################################
musicPaukenMvtI = \relative c {
  \clef bass
  \key a \minor
  %	\transposition a
  % Bars 1 to 5
  e2\startTrillSpan_\fmarc e4\stopTrillSpan r
  e2\startTrillSpan e4\stopTrillSpan r
  a,-. r e'-. r
  e-. e-. a,-. a-.
  R1\fermata
  % Bars 6 to 10
  R1*51
  % Bars 11 to 15

  % Bars 16 to 20

  % Bars 21 to 25

  % Bars 26 to 30

  % Bars 31 to 35

  % Bars 36 to 40

  % Bars 41 to 45

  % Bars 46 to 50

  % Bars 51 to 55

  % Bars 56 to 60
  \mark \default
  a2\trill e'4 r
  a,2\trill a4 r
  R1*8
  % Bars 61 to 65

  % Bars 66 to 70

  a2\startTrillSpan-\tweak X-offset #-3.7 \f a4\stopTrillSpan r
  e'2\startTrillSpan e4\stopTrillSpan r
  a,2\startTrillSpan a4\stopTrillSpan r
  e'2\startTrillSpan a,4\stopTrillSpan r
  % Bars 71 to 75
  R1*8
  % Bars 76 to 80


  \mark \default
  R1*11
  % Bars 81 to 85

  % Bars 86 to 90



  \mark \default
  R1*7
  % Bars 91 to 95

  % Bars 96 to 100

  r2 r4 a\f~\startTrillSpan
  a\stopTrillSpan a\startTrillSpan a8-.\stopTrillSpan r r4
  r a2\trill a4\trill
  a8-. r r4 r2
  % Bars 101 to 105
  R1
  a2\trill e'4-. r
  e2\trill a,4-. r
  R1*8
  % Bars 106 to 110

  % Bars 111 to 115
  \mark \default
  R1*31
  % Bars 116 to 120

  % Bars 121 to 125

  % Bars 126 to 130

  % Bars 131 to 135

  % Bars 136 to 140

  % Bars 141 to 145

  \mark \default
  R1*29
  % Bars 146 to 150

  % Bars 151 to 155

  % Bars 156 to 160

  % Bars 161 to 165

  % Bars 166 to 170

  % Bars 171 to 175
  \mark \default
  R1*21
  % Bars 176 to 180

  % Bars 181 to 185

  % Bars 186 to 190

  % Bars 191 to 195

  \mark \default
  R1*20
  % Bars 196 to 200

  % Bars 201 to 205

  % Bars 206 to 210

  % Bars 211 to 215


  r2 r4 e'4\f\startTrillSpan~
  e\stopTrillSpan e4\trill e8-. r r4
  r4 e2\trill e4\trill
  % Bars 216 to 220
  e8-. r r4 r2
  R1 \mark \default
  R1*24
  % Bars 221 to 225

  % Bars 226 to 230

  % Bars 231 to 235

  % Bars 236 to 240

  % Bars 241 to 245
  \mark \default
  R1*28
  % Bars 246 to 250

  % Bars 251 to 255

  % Bars 256 to 260

  % Bars 261 to 265

  % Bars 266 to 270



  \mark #11
  R1*8
  % Bars 271 to 275

  % Bars 276 to 280


  e1\pp~\startTrillSpan
  e~
  e~
  % Bars 281 to 285
  e
  e4\stopTrillSpan r r2
  R1*7
  % Bars 286 to 290



  \mark \default
  a,2\ff-\tweak X-offset #-0.5 \trill e'4 r
  % Bars 291 to 295
  a,2\trill a4 r
  R1*21
  % Bars 296 to 300

  % Bars 301 to 305

  % Bars 306 to 310

  % Bars 311 to 315

  \bar "||" \mark \default
  R1*29
  % Bars 316 to 320

  % Bars 321 to 325

  % Bars 326 to 330

  % Bars 331 to 335

  % Bars 336 to 340

  % Bars 341 to 345
  \mark \default
  R1*25
  % Bars 346 to 350

  % Bars 351 to 355

  % Bars 356 to 360

  % Bars 361 to 365

  % Bars 366 to 370
  \mark \default
  R1*9
  % Bars 371 to 375




  % Bars 376 to 380
  a16\f\> a a a\! r4 a16\> a a a\! r4
  a2\startTrillSpan e'4\stopTrillSpan r
  a,16\> a a a\! r4 a16\> a a a\! r4
  a2\startTrillSpan a4\stopTrillSpan r
  r e'2-\tweak X-offset #-2.5 \sf\startTrillSpan e8-.\stopTrillSpan r
  % Bars 381 to 385
  R1
  r2 r4 a,-\tweak X-offset #-2 \sf\startTrillSpan~
  a a8-.\stopTrillSpan r r4 a\startTrillSpan~
  a\stopTrillSpan a\startTrillSpan~ a8-.\stopTrillSpan r r4
  r << e'2 {s4\startTrillSpan s\stopTrillSpan} >> e4\startTrillSpan
  % Bars 386 to 390
  e8-.\stopTrillSpan r r4 r2
  R1 \bar "||" \mark \default
  a,2-\tweak X-offset #-3.5 \sf\trill e'4 r8 a,-.
  e'4-. r8 a,-. e'4-. r
  e2\trill a,4 r8 e'-.
  % Bars 391 to 395
  a,4-. r8 e'-. a,4-. r8 a-.
  \times 2/3 {e'8 e e} \times 2/3 {e e e} \times 2/3 {e e e} \times 2/3 {e e e}
  \times 2/3 {e e e} \times 2/3 {e e e} \times 2/3 {e e e} \times 2/3 {e e e}
  \times 2/3 {e e e} \times 2/3 {e e e} \times 2/3 {e e e} \times 2/3 {e e e}
  e e r e r e r e
  % Bars 396 to 400
  a,4 r r2
  R1*29
  % Bars 401 to 405

  % Bars 406 to 410

  % Bars 411 to 415

  % Bars 416 to 420

  % Bars 421 to 425

  % Bars 426 to 430
  r4 a-.-\tweak X-offset #-1.5 \f r a-.
  r e'-. r e-.
  a,-. r a-. r
  a-. r r2
  a4-. r a-. r
  % Bar 431
  a1\trill\fermata \bar "|."
}
