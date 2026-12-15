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

%%% Clefs

solDeux =
#(define-music-function () ()
   (if (*use-modern-clefs*)
       #{ \clef treble #}
       #{ \clef treble #}))

solUn =
#(define-music-function () ()
   (if (*use-modern-clefs*)
       #{ \clef treble #}
       #{ \clef french #}))

utUn =
#(define-music-function () ()
   (if (*use-modern-clefs*)
       #{ \clef treble #}
       #{ \clef soprano #}))

utDeux =
#(define-music-function () ()
   (if (*use-modern-clefs*)
       #{ \clef alto #}
       #{ \clef mezzosoprano #}))

utTrois =
#(define-music-function () ()
   (if (*use-modern-clefs*)
       #{ \clef alto #}
       #{ \clef alto #}))

utQuatre =
#(define-music-function () ()
   (if (*use-modern-clefs*)
       #{ \clef "G_8" #}
       #{ \clef tenor #}))

faTrois =
#(define-music-function () ()
   (if (*use-modern-clefs*)
       #{ \clef bass #}
       #{ \clef varbaritone #}))

faQuatre =
#(define-music-function () ()
   (if (*use-modern-clefs*)
       #{ \clef bass #}
       #{ \clef bass #}))
