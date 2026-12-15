
#(use-modules (srfi srfi-39) (ice-9 format))

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Paper size
%%
%% Default is A4
%% -d letter or -d paper-size=letter to use letter paper size.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

#(define *use-letter-paper*
   (make-parameter (or (ly:get-option 'letter)
                       (equal? (format #f "~a" (ly:get-option 'paper-size))
                               "letter"))))

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% \global auto include
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

global =
#(define-music-function () ()
   (let* ((global-symbol (string->symbol (format #f "global~a" (*current-piece*))))
          (global-music (ly:parser-lookup global-symbol)))
     (if (ly:music? global-music)
         global-music
         (let* ((global-file (include-pathname "global"))
                (global-music #{ \context Voice = "" \notemode { \include $global-file } #}))
           (ly:parser-define! global-symbol global-music)
           global-music))))

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Per-score tweaks
%%
%% \scoreInit inserts the music variable named after the current
%% piece, if one is defined.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

scoreInit =
#(define-music-function () ()
   (let ((tweak-music (ly:parser-lookup (string->symbol (*current-piece*)))))
     (if (ly:music? tweak-music)
         (begin ;(format #t "Using tweak \\~a~%" (*current-piece*))
           tweak-music)
         (make-music 'SequentialMusic))))

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Clefs
%%
%% -d modern-clefs to use modern (only G and F) clefs
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

#(define *use-modern-clefs* (make-parameter (ly:get-option 'modern-clefs)))

ancientClef = #(define-music-function () ()
                 (*use-modern-clefs* #f)
                 (make-music 'SequentialMusic 'void #t))

modernClef = #(define-music-function () ()
                (*use-modern-clefs* #t)
                (make-music 'SequentialMusic 'void #t))

withClefTag = #(define-music-function (music) (ly:music?)
                 #{ \removeWithTag #(*remove-clef-tag*) $music #})

%%% Voices

basDessus =
#(define-music-function (music) (ly:music?)
   (if (*use-modern-clefs*)
       #{ \clef treble $music #}
       #{ \clef soprano $music #}))

petiteHauteContre =
#(define-music-function (music) (ly:music?)
   (if (*use-modern-clefs*)
       #{ \clef treble $music #}
       #{ \clef mezzosoprano $music #}))

voixHauteContre =
#(define-music-function (music) (ly:music?)
   (if (*use-modern-clefs*)
       #{ \clef "G_8" $music #}
       #{ \clef alto $music #}))

voixTaille =
#(define-music-function (music) (ly:music?)
   (if (*use-modern-clefs*)
       #{ \clef "G_8" $music #}
       #{ \clef tenor $music #}))

%%% Instruments

dessus = #(define-music-function (music) (ly:music?)
            (if (*use-modern-clefs*)
                #{ \clef treble $music #}
                #{ \clef french $music #}))

hauteContre = #(define-music-function (music) (ly:music?)
                 (if (*use-modern-clefs*)
                     #{ \clef treble $music #}
                     #{ \clef soprano $music #}))

taille = #(define-music-function (music) (ly:music?)
            (if (*use-modern-clefs*)
                #{ \clef "G_8" $music #}
                #{ \clef mezzosoprano $music #}))

quinte = #(define-music-function (music) (ly:music?)
            (if (*use-modern-clefs*)
                #{ \clef "G_8" $music #}
                #{ \clef alto $music #}))

basse = #(define-music-function (music) (ly:music?)
           (if (*use-modern-clefs*)
               #{ \clef bass $music #}
               #{ \clef bass $music #}))

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Usual staff groups
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

dessusHauteContreTailleBasse =
#(define-music-function () ()
   #{ \new StaffGroup <<
     \newStaff << \scoreInit \global \dessus \includeNotes #"dessus" >>
     \newStaff << \global \hauteContre \includeNotes #"haute-contre" >>
     \newStaff << \global \taille \includeNotes #"taille" >>
     \newStaff << \global \basse \includeNotes #"basse" >>
   >> #})

dessusHauteContreTailleQuinteBasse =
#(define-music-function () ()
   #{ \new StaffGroup <<
     \newStaff << \scoreInit \global \dessus \includeNotes #"dessus" >>
     \newStaff << \global \hauteContre \includeNotes #"haute-contre" >>
     \newStaff << \global \taille \includeNotes #"taille" >>
     \newStaff << \global \quinte \includeNotes #"quinte" >>
     \newStaff << \global \basse \includeNotes #"basse" >>
   >> #})

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Repeats
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

firstAndSecondTime = #(define-music-function (first second) (ly:music? ly:music?)
                        #{ \set Score.repeatCommands = #'((volta "1."))
                           $first
                           \bar ":|."
                           \set Score.repeatCommands = #'((volta #f) (volta "2."))
                           $second
                           \set Score.repeatCommands = #'((volta #f))
                        #})

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Shortcuts for including scores, notes, etc.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

#(define *current-opus* (make-parameter ""))
#(define *current-piece* (make-parameter ""))
%% Directory of the file that calls \includeScore, with a final slash
#(define *score-directory* (make-parameter ""))

#(define (include-pathname name)
   (string-append (*score-directory*)
                  (if (string-null? (*current-opus*))
                      ""
                      (string-append (*current-opus*) "/"))
                  (if (string-null? (*current-piece*))
                      ""
                      (string-append (*current-piece*) "/"))
                  name ".ily"))

includeNotes =
#(define-music-function (pathname) (string?)
   (let ((include-file (include-pathname pathname)))
     #{ \context Voice = "" \notemode { \include $include-file } #}))

includeLyrics =
#(define-music-function (pathname) (string?)
   (let ((include-file (include-pathname pathname)))
     #{ \lyricmode { \include $include-file } #}))

includeFigures =
#(define-music-function (pathname) (string?)
   (let ((include-file (include-pathname pathname)))
     #{ \context Voice = "" \markupfigures \figuremode { \include $include-file } #}))

currentOpus = #(define-music-function (name) (string?)
                 (*current-opus* name)
                 (make-music 'SequentialMusic 'void #t))

#(define *include-score?* (make-parameter #t))

includeScore = #(define-music-function (name) (string?)
                  (if (*include-score?*)
                      (parameterize ((*current-piece* name)
                                     (*score-directory*
                                      (string-append
                                       (dirname (car (ly:input-file-line-char-column
                                                      (*location*))))
                                       "/")))
                        (ly:parser-parse-string (ly:parser-clone)
                                                (string-append "\\include \""
                                                               (include-pathname "score")
                                                               "\""))))
                  (make-music 'SequentialMusic 'void #t))

IncludeScores = #(define-music-function () ()
                   (*include-score?* #t)
                   (make-music 'SequentialMusic 'void #t))

dontIncludeScores = #(define-music-function () ()
                       (*include-score?* #f)
                       (make-music 'SequentialMusic 'void #t))

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Shortcuts for defining staves
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

#(use-modules (ice-9 format))
#(define gen-unique-context
   ;; Generate a uniqueSchemeContextXX symbol, that may be (hopefully) unique.
   (let ((var-idx -1))
     (lambda ()
       (set! var-idx (1+ var-idx))
       (string->symbol (format #f "uniqueSchemeContext~a"
                               (list->string (map (lambda (chr)
                                                    (integer->char (+ (char->integer #\a) (- (char->integer chr)
                                                                                             (char->integer #\0)))))
                                                  (string->list (number->string var-idx)))))))))

newStaff =
#(define-music-function (music) (ly:music?)
   #{ \new Staff << $music >> #})

newStaffWithLyrics =
#(define-music-function (music lyrics) (ly:music? ly:music?)
   (let ((name (symbol->string (gen-unique-context))))
     #{  <<
       \context Voice = $name <<
         \set Voice . autoBeaming = ##f
         $music
       >>
       \new Lyrics \lyricsto $name { $lyrics }
     >> #}))

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% Markup commands
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Scene description in titles
#(define-markup-command (medium paper props arg) (markup?)
   "Switch to medium font-series"
   (interpret-markup paper (prepend-alist-chain 'font-series 'medium props) arg))

%% for book and score titling
#(define-markup-command (when-property layout props symbol markp) (symbol? markup?)
   (if (chain-assoc-get symbol props)
       (interpret-markup layout props markp)
       (ly:make-stencil '()  '(1 . -1) '(1 . -1))))

%% vertical space skip
#(define-markup-command (vspace layout props amount) (number?)
   "This produces a invisible object taking vertical space."
   (let ((amount (* amount 3.0)))
     (if (> amount 0)
         (ly:make-stencil "" (cons -1 1) (cons 0 amount))
         (ly:make-stencil "" (cons -1 1) (cons amount amount)))))

%% Verses

#(define-markup-command (verTitre layout props arg) (markup?)
   (interpret-markup layout props
                     (markup #:column (#:vspace 1
                                                #:fill-line (#:null #:fontsize 4 arg #:null)
                                                #:vspace 0.5))))

#(define-markup-command (ver layout props markp) (markup?)
   (interpret-markup layout props
                     (markup #:fontsize 1 #:line (#:hspace 40 markp))))

#(define-markup-command (verCourt layout props markp) (markup?)
   (interpret-markup layout props
                     (markup #:fontsize 1 #:line (#:hspace 50 markp))))

#(define-markup-command (verTexte layout props markups) (markup-list?)
   (interpret-markup layout props
                     (make-column-markup (map-in-order (lambda (m)
                                                         (make-ver-markup m))
                                                       markups))))

#(define-markup-command (invisible layout props arg) (markup?)
   (interpret-markup layout props (make-with-color-markup white arg)))

#(define-markup-command (verInv layout props arg1 arg2) (markup? markup?)
   (interpret-markup layout props
                     (markup #:ver #:line (#:invisible arg1 arg2))))

#(define-markup-command (personnage layout props markp) (markup?)
   (interpret-markup layout props
                     (markup #:fill-line (#:null
                                          #:fontsize 2 #:italic markp
                                          #:null))))

#(define-markup-command (texte layout props arg) (markup?)
   (interpret-markup layout props arg))

#(define-markup-command (didascalie layout props arg) (markup?)
   (interpret-markup layout props
                     (markup #:column (#:fill-line (#:override '(linewidth . 80) #:italic arg)))))

%% Actes, scènes
#(define-markup-command (act layout props arg) (markup?)
   (interpret-markup layout props
                     (markup #:column (#:vspace 3
                                                #:fill-line (#:fontsize 6 arg)))))

#(define-markup-command (scene layout props arg) (markup?)
   (interpret-markup layout props
                     (markup #:column (#:vspace 1
                                                #:fill-line (#:fontsize 4 arg)
                                                #:vspace 1))))

#(define-markup-command (scenePersonnages layout props arg) (markup?)
   (interpret-markup layout props
                     (markup #:column (#:fill-line (#:override '(linewidth . 50)
                                                               #:italic #:fontsize 2 arg)
                                                   #:vspace 1))))

#(define-markup-command (titre layout props arg) (markup?)
   (interpret-markup layout props
                     (markup #:column (#:vspace 1
                                                #:fill-line (#:italic #:fontsize 3 arg)
                                                #:vspace 1))))

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Custos note heads
custosNote =
#(define-music-function (note) (ly:music?)
   (make-music 'SequentialMusic
               'elements (list #{
                 \once \override Voice.NoteHead.print-function =
                 #ly:text-interface::print
                 \once \override Voice.NoteHead.text =
                 #(markup #:null #:raise 0.0
                          #:musicglyph "custodes.mensural.u0")
                 \once \override Voice.Stem.print-function = ##f #}
                               note)))
