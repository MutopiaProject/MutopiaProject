;;; -*- coding: utf-8 -*-
;;; Instruments of the archive, one instrument form each, as schema.scm
;;; defines it: keyboards, plucked and bowed strings, winds, percussion,
;;; voices, and ensembles.  A piece takes every instrument whose name or
;;; spelling its instrument field holds, so that Voice and Piano is filed
;;; under both.  The spellings include those that are misspelled in the
;;; pieces, as Violincello.  Bass alone is no spelling, since a field may
;;; give it for a voice, as in Voice (Bass), or for a double bass.  Alto
;;; is a spelling of Voice, so a piece names the viola Viola, not Alto,
;;; its French name.

(instrument Piano "Piano" #:spellings '("Pianoforte"))
(instrument Harpsichord "Harpsichord" #:spellings '("Harpischord"))
(instrument Clavichord "Clavichord")
(instrument Keyboard "Keyboard" #:spellings '("Clavier"))
(instrument Organ "Organ" #:spellings '("Orgue"))
(instrument Harmonium "Harmonium" #:spellings '("Reed Organ"))
(instrument Accordion "Accordion")

(instrument Guitar "Guitar" #:spellings '("Guitare"))
(instrument Lute "Lute" #:spellings '("Theorbo" "Vihuela"))
(instrument Mandolin "Mandolin")
(instrument Ukulele "Ukulele")
(instrument Harp "Harp")
(instrument Koto "Koto")
(instrument Shamisen "Shamisen")

(instrument Violin "Violin"
            #:spellings '("Violine" "Violino" "Violino piccolo"))
(instrument Viola "Viola")
(instrument Viol "Viol" #:spellings '("Viola da gamba"))
(instrument Cello "Cello" #:spellings '("Violoncello" "Violincello"))
(instrument DoubleBass "Double Bass"
            #:spellings '("DoubleBass" "Contrabass" "Violone"))

(instrument Flute "Flute" #:spellings '("Piccolo"))
(instrument Recorder "Recorder")
(instrument Shakuhachi "Shakuhachi")
(instrument Cornett "Cornett")
(instrument Oboe "Oboe" #:spellings '("English Horn" "Cor anglais"))
(instrument Clarinet "Clarinet" #:spellings '("Basset Horn"))
(instrument Bassoon "Bassoon" #:spellings '("Fagotto"))
(instrument Saxophone "Saxophone"
            #:spellings '("Sax" "Soprano Saxophone" "Alto Saxophone" "Alto Sax"
                          "Tenor Saxophone" "Tenor Sax" "Baritone Saxophone"
                          "Baritone Sax"))
(instrument Horn "Horn" #:spellings '("French Horn" "Corno"))
(instrument Trumpet "Trumpet")
(instrument Trombone "Trombone"
            #:spellings '("Alto Trombone" "Tenor Trombone"))
(instrument Tuba "Tuba")
(instrument Bagpipe "Bagpipe")

(instrument Timpani "Timpani" #:spellings '("Kettledrum"))
(instrument Percussion "Percussion"
            #:spellings '("Bell" "Glockenspiel" "Triangle" "Xylophone"))

(instrument Voice "Voice"
            #:spellings '("Vocal" "Choir" "Chorus" "Chor" "Soli" "Soprano"
                          "Soprani" "Mezzo-soprano" "Alto" "Alti" "Tenor"
                          "Tenore" "Tenori" "Baritone" "Baryton" "Bassi"))

(instrument BassoContinuo "Basso Continuo"
            #:spellings '("Continuo"))
(instrument StringEnsemble "String Ensemble"
            #:spellings '("String" "String Orchestra" "String Quartet"
                          "String Quintet"))
(instrument BrassEnsemble "Brass Ensemble" #:spellings '("Brass"))
(instrument WindEnsemble "Wind Ensemble" #:spellings '("Wind"))
(instrument Orchestra "Orchestra")
