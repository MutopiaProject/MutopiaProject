;;; -*- coding: utf-8 -*-
;;; Esperanto text of the website: pairs of the English text that
;;; site/haunt.scm passes to translate or translate-nodes and its
;;; translation.  Text without a pair stays in English.  Each ~a stands for
;;; what the English text puts there, in the same order, and each {name}
;;; in a message of the search page for the value that
;;; site/static/js/search.js puts there.  A pair whose English text is a
;;; list of the text and a context, as in ("Source" "code"), translates
;;; the text in that context only: instrument and style for the names of
;;; the catalog, counted for the noun after a number of results, and code
;;; for the heading of the column of the source code on the page of the
;;; licenses of the scripts.

(;; Header and footer of every page
 ("Theme" . "Etoso")
 ("Light theme" . "Hela etoso")
 ("Dark theme" . "Malhela etoso")
 ("Language" . "Lingvo")
 ("Main" . "Ĉefa")
 ("Composers" . "Komponistoj")
 ("Instruments" . "Instrumentoj")
 ("Styles" . "Stiloj")
 ("Collections" . "Kolektoj")
 ("Typesetters" . "Notkompostistoj")
 ("Latest" . "Lastaj aldonoj")
 ("Search" . "Serĉi")
 ("Manual" . "Manlibro")
 ("Latest additions" . "Lastaj aldonoj")
 ("Copyright" . "Kopirajto")
 ("All pieces may be freely performed, modified, and redistributed, in \
their original or a modified form, under the terms of their licenses."
  . "Ĉiujn muzikaĵojn oni rajtas libere prezenti, modifi kaj redistribui, \
en ilia originala aŭ modifita formo, laŭ la kondiĉoj de iliaj permesiloj.")
 ("JavaScript license information"
  . "Informoj pri la permesiloj de JavaScript")

 ;; Home page
 ("Free sheet music" . "Liberaj partituroj")
 ("The Mutopia Project offers ~a pieces of sheet music based on editions in \
the public domain, typeset with LilyPond by volunteers.  Every piece is free \
to download, print, copy, perform, and modify."
  . "Mutopia Project proponas la partiturojn de ~a muzikaĵoj, bazitajn sur \
eldonoj en la publika havaĵo kaj kompostitajn de volontuloj per LilyPond.  \
Ĉiun muzikaĵon oni rajtas libere elŝuti, presi, kopii, prezenti kaj modifi.")
 ("Search the archive" . "Traserĉi la arkivon")
 ("More additions" . "Pliaj aldonoj")

 ;; Page of a piece
 ("First system of ~a" . "La unua sistemo de ~a")
 ("Download" . "Elŝuti")
 ("PDF, US letter" . "PDF, usona letero")
 ("LilyPond source" . "LilyPond-fontdosiero")
 ("raw" . "kruda")
 ("Details" . "Detaloj")
 ("Opus" . "Verkonumero")
 ("Lyricist" . "Teksto")
 ("Arranger" . "Aranĝo")
 ("Instrument" . "Instrumento")
 ("Style" . "Stilo")
 ("Date of composition" . "Dato de komponado")
 ("Source" . "Fonto")
 ("License" . "Permesilo")
 ("Public domain (CC0 1.0)" . "Publika havaĵo (CC0 1.0)")
 ("Creative Commons Attribution 4.0" . "Krea Komunaĵo Atribuite 4.0")
 ("Creative Commons Attribution-ShareAlike 4.0"
  . "Krea Komunaĵo Atribuite-Samkondiĉe 4.0")
 ("Typeset by" . "Notkompostado")
 ("Last updated" . "Laste ĝisdatigita")
 ("Mutopia ID" . "Identigilo ĉe Mutopia")
 ("~a, converted from ~a" . "~a, konvertita el ~a")
 ("Collection" . "Kolekto")
 ("More information" . "Pliaj informoj")

 ;; Page of a collection
 ("Book" . "Libro")
 ("Pieces" . "Muzikaĵoj")

 ;; Search page
 ("Search for" . "Serĉvortoj")
 ("Search in: " . "Serĉi en: ")
 (("piece" "counted") . "muzikaĵo")
 (("pieces" "counted") . "muzikaĵoj")
 (("composer" "counted") . "komponisto")
 (("composers" "counted") . "komponistoj")
 (("instrument" "counted") . "instrumento")
 (("instruments" "counted") . "instrumentoj")
 (("style" "counted") . "stilo")
 (("styles" "counted") . "stiloj")
 (("collection" "counted") . "kolekto")
 (("collections" "counted") . "kolektoj")
 (("typesetter" "counted") . "notkompostisto")
 (("typesetters" "counted") . "notkompostistoj")
 ("Filters" . "Filtriloj")
 ("Clear filters" . "Forigi filtrilojn")
 ("Composer" . "Komponisto")
 ("Typesetter" . "Notkompostisto")
 ("Any" . "Ajna")
 ("The search index is missing." . "Mankas la serĉindekso.")
 ("Type words from the title, composer, instrument, style, or typesetter of \
a piece, or choose a filter."
  . "Tajpu vortojn el la titolo, komponisto, instrumento, stilo aŭ \
notkompostisto de muzikaĵo, aŭ elektu filtrilon.")
 ("Type a name to search the {category}."
  . "Tajpu nomon por serĉi inter la {category}.")
 ("No {category} found." . "Neniuj {category} troviĝis.")
 ("{count} {noun} found." . "Troviĝis {count} {noun}.")
 ("{count} {noun} found, showing {first} to {last}."
  . "Troviĝis {count} {noun}; jen la {first}-a ĝis la {last}-a.")
 ("Pages" . "Paĝoj")
 ("Previous" . "Antaŭa")
 ("Next" . "Sekva")
 ("Page {page} of {pages}" . "Paĝo {page} el {pages}")
 ("The search needs JavaScript.  The pages of the ~a, ~a, ~a, ~a, and ~a \
list every piece."
  . "Por la serĉo necesas JavaScript.  La paĝoj de la ~a, ~a, ~a, ~a kaj \
~a listigas ĉiujn muzikaĵojn.")
 ("pieces" . "muzikaĵoj")
 ("composers" . "komponistoj")
 ("instruments" . "instrumentoj")
 ("styles" . "stiloj")
 ("collections" . "kolektoj")
 ("typesetters" . "notkompostistoj")

 ;; Page of the licenses of the scripts
 ("Each script that the pages run, with its license and its source."
  . "Ĉiu skripto, kiun la paĝoj rulas, kun sia permesilo kaj sia fontkodo.")
 ("Script" . "Skripto")
 (("Source" "code") . "Fontkodo")

 ;; Instruments of catalog/instruments.scm
 (("Piano" "instrument") . "Piano")
 (("Harpsichord" "instrument") . "Klaviceno")
 (("Clavichord" "instrument") . "Klavikordo")
 (("Keyboard" "instrument") . "Klavarinstrumento")
 (("Organ" "instrument") . "Orgeno")
 (("Harmonium" "instrument") . "Harmoniumo")
 (("Accordion" "instrument") . "Akordiono")
 (("Guitar" "instrument") . "Gitaro")
 (("Lute" "instrument") . "Liuto")
 (("Mandolin" "instrument") . "Mandolino")
 (("Harp" "instrument") . "Harpo")
 (("Koto" "instrument") . "Kotoo")
 (("Shamisen" "instrument") . "Ŝamiseno")
 (("Violin" "instrument") . "Violono")
 (("Viola" "instrument") . "Aldviolono")
 (("Viol" "instrument") . "Gambovjolo")
 (("Cello" "instrument") . "Violonĉelo")
 (("Double Bass" "instrument") . "Kontrabaso")
 (("Flute" "instrument") . "Fluto")
 (("Recorder" "instrument") . "Bekfluto")
 (("Shakuhachi" "instrument") . "Ŝakuhaĉo")
 (("Cornett" "instrument") . "Senpiŝtokorneto")
 (("Oboe" "instrument") . "Hobojo")
 (("Clarinet" "instrument") . "Klarneto")
 (("Bassoon" "instrument") . "Fagoto")
 (("Saxophone" "instrument") . "Saksofono")
 (("Horn" "instrument") . "Korno")
 (("Trumpet" "instrument") . "Trumpeto")
 (("Trombone" "instrument") . "Trombono")
 (("Tuba" "instrument") . "Tubjo")
 (("Bagpipe" "instrument") . "Sakŝalmo")
 (("Timpani" "instrument") . "Timbaloj")
 (("Percussion" "instrument") . "Frapinstrumentoj")
 (("Voice" "instrument") . "Voĉo")
 (("Basso Continuo" "instrument") . "Kontinua baso")
 (("String Ensemble" "instrument") . "Arĉensemblo")
 (("Brass Ensemble" "instrument") . "Latunblova ensemblo")
 (("Wind Ensemble" "instrument") . "Blovensemblo")
 (("Orchestra" "instrument") . "Orkestro")

 ;; Styles of catalog/styles.scm
 (("Renaissance" "style") . "Renesanco")
 (("Baroque" "style") . "Baroko")
 (("Classical" "style") . "Klasikismo")
 (("Romantic" "style") . "Romantikismo")
 (("Modern" "style") . "Moderna muziko")
 (("Folk" "style") . "Popola muziko")
 (("Hymn" "style") . "Himno")
 (("Gospel" "style") . "Gospelo")
 (("Song" "style") . "Kanto")
 (("March" "style") . "Marŝo")
 (("Jazz" "style") . "Ĵazo")
 (("Popular / Dance" "style") . "Populara muziko / dancmuziko")
 (("Technique" "style") . "Etudo"))
