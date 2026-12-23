;;; Website of the Mutopia Project, which Haunt builds from the catalog that
;;; make writes.  site/site.mk runs it as
;;;
;;;   haunt build --config=site/haunt.scm
;;;
;;; with these environment variables:
;;;
;;;   CATALOG           catalog of the pieces, as site/catalog.scm writes it
;;;   MODUS_CSS         colors of the Modus themes, which site/modus.el writes
;;;   WASM              scripts that site/site.mk compiles from site/wasm
;;;   OUT               directory to write the site into
;;;   SITE_URL          scheme and host of the site, for full addresses
;;;   SITE_PATH         path of the site under its host, ending with a slash
;;;   FTP_URL           prefix of the links to the files of the pieces
;;;   PAGEFIND_VERSION  version of Pagefind, for the source of its scripts
;;;   SOUNDFONT         SoundFont of the players of the MIDI files, or
;;;                     empty for no players

(use-modules (haunt artifact)
             (haunt builder assets)
             (haunt html)
             (haunt site)
             (ice-9 format)
             (ice-9 match)
             (ice-9 popen)
             (ice-9 regex)
             (ice-9 textual-ports)
             (srfi srfi-1)
             (srfi srfi-26)
             (sxml simple))

;; The catalog and the pages are UTF-8 whatever the locale.  Guile takes the
;; encoding of the files it opens from the locale, which is C, and so ASCII,
;; in the sandbox of nix build.
(fluid-set! %default-port-encoding "UTF-8")

(define (env name default)
  (or (getenv name) default))

(define site-url (env "SITE_URL" "https://www.mutopiaproject.org"))
(define site-path (env "SITE_PATH" "/"))
(define ftp-url (env "FTP_URL" (string-append site-path "ftp")))
;; Prefix of the links to the files of the repository on its forge, or
;; empty for no such links
(define source-url (env "SOURCE_URL" ""))
;; SoundFont that the players synthesize the MIDI files with, or #f for a
;; build without one
(define soundfont
  (let ((file (env "SOUNDFONT" "")))
    (and (not (string-null? file)) file)))
;; Whether the pages of the pieces have players and the site serves the
;; SoundFont under audio/, which needs a SoundFont and the files of the
;; pieces on the site, since the browser could load the MIDI files from
;; another host only if that host allowed it
(define players?
  (and soundfont (not (string-contains ftp-url "//"))))

;; Catalog of the pieces, an association list
(define catalog
  (call-with-input-file (env "CATALOG" "build/catalog.scm") read))

;; Value of KEY in ALIST, or DEFAULT when it is missing
(define* (ref alist key #:optional (default #f))
  (let ((pair (assq key alist)))
    (if pair (cdr pair) default)))

(define pieces (ref catalog 'pieces '()))
(define composers (ref catalog 'composers '()))
(define typesetters (ref catalog 'typesetters '()))
(define instruments (ref catalog 'instruments '()))
(define styles (ref catalog 'styles '()))
(define collections (ref catalog 'collections '()))

;; Pieces by their Mutopia IDs, the first piece for an ID that two give
(define pieces-by-id
  (let ((table (make-hash-table)))
    (for-each (lambda (piece)
                (let ((id (ref piece 'id)))
                  (when (and id (not (hashv-ref table id)))
                    (hashv-set! table id piece))))
              pieces)
    table))

;;; Languages

;; Languages of the site, English first.  Each has its tag in HTML, the
;; directory of its pages under the site, and its name in itself.  Each
;; other language LANG has the text of the pages in
;; site/translations/LANG.scm and, if it has one, a translation of the
;; manual in doc/po/LANG.po.
(define languages
  '(("en" (tag . "en") (directory . "") (name . "English"))
    ("zh_CN" (tag . "zh-CN") (directory . "zh-cn/") (name . "简体中文"))))

;; Property KEY of the language LANG
(define (language-ref lang key)
  (ref (assoc-ref languages lang) key))

;; Placeholders of TEXT, each {name} and, if FORMAT? is true, each format
;; directive such as ~a, sorted
(define (placeholders text format?)
  (sort (map match:substring
             (list-matches (if format?
                               "~.|\\{[A-Za-z0-9_]+\\}"
                               "\\{[A-Za-z0-9_]+\\}")
                           text))
        string<?))

;; Entries of the translation file FILE, which stops the build unless the
;; file holds a single list, since a stray parenthesis would otherwise end
;; the list early and leave the rest of the file out without an error
(define (read-translations file)
  (call-with-input-file file
    (lambda (port)
      (let ((entries (read port)))
        (if (and (list? entries) (eof-object? (read port)))
            entries
            (error (format #f "~a: not a single list of translations"
                           file)))))))

;; ENTRIES of the translation file FILE, which stops the build at an
;; entry that is not a pair of a key and a nonempty string, whose
;; translation lacks a placeholder of the English text or adds one, or
;; whose key an earlier entry has, since such a mistake would otherwise
;; give a wrong page without an error
(define (checked-translations file entries)
  (fold (lambda (entry keys)
          (match entry
            (((? string? english) . (? string? translation))
             (check-translation file entry english translation keys))
            ((((? string? english) (? string?)) . (? string? translation))
             (check-translation file entry english translation keys))
            (_ (error (format #f "~a: not a translation: ~s" file entry)))))
        '()
        entries)
  entries)

;; KEYS with the key of ENTRY, a translation of ENGLISH into TRANSLATION
;; in FILE, after the checks of checked-translations.  Format directives
;; count only where the English text has one, since only such a text goes
;; through format or translate-nodes, and a tilde elsewhere is text.
(define (check-translation file entry english translation keys)
  (cond ((string-null? translation)
         (error (format #f "~a: empty translation: ~s" file entry)))
        ((let ((format? (string-index english #\~)))
           (not (equal? (placeholders english format?)
                        (placeholders translation format?))))
         (error (format #f "~a: placeholders differ from the English: ~s"
                        file entry)))
        ((member (car entry) keys)
         (error (format #f "~a: translated twice: ~s" file (car entry))))
        (else (cons (car entry) keys))))

;; Translations of the text of the pages into each language other than
;; English, by the English text
(define translations
  (map (lambda (lang)
         (let ((file (string-append "site/translations/" lang ".scm")))
           (cons lang (checked-translations file (read-translations file)))))
       (map car (cdr languages))))

;; Language of the pages that a builder makes, which in-each-language
;; sets
(define language (make-parameter "en"))

;; TEXT in the language of the page, or TEXT itself where it has no
;; translation.  CONTEXT tells apart two meanings of the same English
;; text, which site/translations/LANG.scm gives as a list of the text and
;; the context.
(define* (translate text #:optional context)
  (or (assoc-ref (or (assoc-ref translations (language)) '())
                 (if context (list text context) text))
      text))

;; Nodes of the sentence TEXT in the language of the page, with each ~a
;; replaced by the next of NODES, such as a link
(define (translate-nodes text . nodes)
  (let loop ((text (translate text)) (nodes nodes))
    (let ((start (string-contains text "~a")))
      (if (and start (pair? nodes))
          (cons* (substring text 0 start) (car nodes)
                 (loop (substring text (+ start 2)) (cdr nodes)))
          (list text)))))

;; NODES of English text from the catalog, such as a description, in an
;; element that declares their language on a page in another language
(define (in-english nodes)
  (if (or (null? nodes) (equal? (language) "en"))
      nodes
      `((div (@ (lang "en")) ,@nodes))))

;; TEXT of a header field, which typesetters write in English, in an inline
;; element that declares its language on a page in another language
(define (english-text text)
  (if (or (equal? (language) "en") (string-null? text))
      text
      `(span (@ (lang "en")) ,text)))

;; Builder that runs BUILDER once for each language, with the pages that
;; it makes in that language
(define (in-each-language builder)
  (lambda (site posts)
    (append-map (lambda (lang)
                  (parameterize ((language lang))
                    (builder site posts)))
                (map car languages))))

;;; Addresses

;; Path under the site of the parts joined with slashes, for a file that
;; every language shares
(define (url . parts)
  (string-append site-path (string-join parts "/")))

;; Path of a page in the language of the page, from the parts of its path
;; under the directory of the language
(define (page-url . parts)
  (string-append site-path (language-ref (language) 'directory)
                 (string-join parts "/")))

(define (piece-url piece) (page-url "piece" (ref piece 'path) ""))
(define (composer-url key) (page-url "composer" key ""))
(define (instrument-url key) (page-url "instrument" key ""))
(define (style-url key) (page-url "style" key ""))
(define (collection-url key) (page-url "collection" key ""))
(define (typesetter-url key) (page-url "typesetter" key ""))

;; Kinds of pages that the search page finds, each by the directory of its
;; pages, which the filter category of Pagefind names, with its label and
;; the noun after a number of its pages, for one page and for more, the
;; second of which also names the kind in the other messages of the page
(define categories
  '(("piece" "Pieces" "piece" "pieces")
    ("composer" "Composers" "composer" "composers")
    ("instrument" "Instruments" "instrument" "instruments")
    ("style" "Styles" "style" "styles")
    ("collection" "Collections" "collection" "collections")
    ("typesetter" "Typesetters" "typesetter" "typesetters")))

;; Filters of the pieces on the search page, which the piece pages set
(define piece-filters
  '(("composer" . "Composer")
    ("instrument" . "Instrument")
    ("style" . "Style")
    ("typesetter" . "Typesetter")))

;; Attribute that puts the page in the category KEY of the search
(define (search-category key)
  `(data-pagefind-filter ,(string-append "category:" key)))

(define (file-url piece kind)
  (string-append ftp-url "/" (ref piece 'path) "/" (ref (ref piece 'files) kind)))

;;; Layout

;; The copyright notice gives the year of the build in UTC.
;; SOURCE_DATE_EPOCH would give 1980, which Nix sets in the build sandbox
;; and the dev shell.
(define build-year (strftime "%Y" (gmtime (current-time))))

;; With these speculation rules, a browser that supports them prefetches a
;; page of the site when the pointer rests on a link to it.  The pages end
;; with a slash, and the files of the pieces, which can be large, do not.
(define speculation-rules
  (format #f "{\"prefetch\": [{\"where\": {\"href_matches\": [~s, ~s]}, \
\"eagerness\": \"moderate\"}]}"
          site-path (string-append site-path "*/")))

;; Address of the page FILE-NAME, a path that ends with index.html under
;; the directory of a language, in the language LANG
(define (address-in lang file-name)
  (string-append site-path (language-ref lang 'directory)
                 (string-drop-right file-name (string-length "index.html"))))

;; Links of the head to the page FILE-NAME in each language, which declare
;; the translations of the page to search engines, with the full addresses
;; that they require
(define (alternates file-name)
  (map (lambda (lang)
         `(link (@ (rel "alternate") (hreflang ,(language-ref lang 'tag))
                   (href ,(string-append site-url
                                         (address-in lang file-name))))))
       (map car languages)))

;; Menu of the languages of the page FILE-NAME, a disclosure widget that
;; needs no script, with a link to the page in each language
(define (language-menu file-name)
  `(details (@ (class "languages") (aria-label ,(translate "Language")))
            (summary (@ (title ,(translate "Language")))
                     ,(language-ref (language) 'name))
            (ul ,@(map (lambda (lang)
                         (let ((tag (language-ref lang 'tag)))
                           `(li (a (@ (href ,(address-in lang file-name))
                                      (hreflang ,tag) (lang ,tag)
                                      ,@(if (equal? lang (language))
                                            '((aria-current "page"))
                                            '((rel "alternate"))))
                                   ,(language-ref lang 'name)))))
                       (map car languages)))))

;; Link of the main menu to the section DIR, with the text LABEL, on the
;; page FILE-NAME.  aria-current marks the link as the page itself on the
;; first page of the section, and as the section of the page on any other
;; page in it.
(define (menu-link file-name dir label)
  `(a (@ (href ,(page-url dir ""))
         ,@(cond ((equal? file-name (string-append dir "/index.html"))
                  '((aria-current "page")))
                 ((string-prefix? (string-append dir "/") file-name)
                  '((aria-current "true")))
                 (else '())))
      ,(translate label)))

;; Header of the page FILE-NAME
(define (header file-name)
  `(header
    ;; Name of the site, which is English on a page in any language
    (a (@ (class "brand") (href ,(page-url "")) (lang "en")) "Mutopia Project")
    " "
    ;; Before the menu, so that it floats on the line of the name of the
    ;; site wherever the menu goes, as does the menu of the languages
    ;; beside it.  site/wasm/src/theme.rs labels it from its data
    ;; attributes.
    (button (@ (id "theme") (type "button") (hidden "")
               (data-light ,(translate "Light theme"))
               (data-dark ,(translate "Dark theme")))
            ,(translate "Theme"))
    " "
    ,(language-menu file-name)
    " "
    (nav (@ (aria-label ,(translate "Main")))
         ,(menu-link file-name "composer" "Composers") " "
         ,(menu-link file-name "instrument" "Instruments") " "
         ,(menu-link file-name "style" "Styles") " "
         ,(menu-link file-name "collection" "Collections") " "
         ,(menu-link file-name "typesetter" "Typesetters") " "
         ,(menu-link file-name "latest" "Latest") " "
         ,(menu-link file-name "search" "Search") " "
         ,(menu-link file-name "manual" "Manual"))))

(define (footer)
  `(footer
    (p ,(translate "Copyright") " \u00a9 " ,build-year " Mutopia Project")
    (p ,(translate "All pieces may be freely performed, modified, and \
redistributed, in their original or a modified form, under the terms of \
their licenses."))
    ;; Licenses of the scripts for GNU LibreJS
    (p (a (@ (href ,(page-url "javascript/")) (data-jslicense "1"))
          ,(translate "JavaScript license information")))))

;; Page FILE-NAME in the language of the page, with the elements HEAD at
;; the end of its head
(define* (layout file-name title body #:optional (head '()))
  `((doctype "html")
    (html (@ (lang ,(language-ref (language) 'tag)))
          (head (meta (@ (charset "utf-8")))
                (meta (@ (name "viewport")
                         (content "width=device-width, initial-scale=1")))
                ;; Light or dark from the first paint, before the stylesheet
                (meta (@ (name "color-scheme") (content "light dark")))
                (title ,title " | Mutopia Project")
                ;; Colors that the stylesheet uses
                (link (@ (rel "stylesheet") (href ,(url "css/modus.css"))))
                (link (@ (rel "stylesheet") (href ,(url "css/mutopia.css"))))
                ;; Loader of the scripts, which gives the page the theme
                ;; that the visitor chose before the first paint
                (script (@ (src ,(url "js/site.js"))) "")
                ,@(alternates file-name)
                (script (@ (type "speculationrules")) ,speculation-rules)
                (link (@ (rel "alternate") (type "application/atom+xml")
                         (title ,(translate "Latest additions"))
                         (href ,(url "feed.xml"))))
                ,@head)
          (body ,(header file-name) (main ,@body) ,(footer)))))

;; Writer of a page.  sxml->html of Haunt 0.3 escapes the text of every
;; element, but a browser takes the text of a script or a style element as
;; it is, such as the quotation marks of the speculation rules, so the
;; writer puts back the text of each.  Each of these elements that has
;; text, the speculation rules and the style of the manual, is in the
;; head, which comes first, so the first match of each text is the one to
;; put back.
(define (page->html tree port)
  (define (raw-texts node)
    (match node
      (('@ . _) '())
      (((or 'script 'style) . children) (filter string? children))
      (((? symbol?) . children) (append-map raw-texts children))
      ((nodes ...) (append-map raw-texts nodes))
      (_ '())))
  (display (fold (lambda (text html)
                   (let* ((escaped (sxml->html-string text))
                          (start (string-contains html escaped)))
                     (if start
                         (string-replace html text start
                                         (+ start (string-length escaped)))
                         html)))
                 (sxml->html-string tree)
                 (raw-texts tree))
           port))

;; Page FILE-NAME, a path that ends with index.html, under the directory
;; of the language of the page, with the elements HEAD at the end of its
;; head
(define* (page file-name title body #:optional (head '()))
  (serialized-artifact (string-append (language-ref (language) 'directory)
                                      file-name)
                       (layout file-name title body head)
                       page->html))

;;; Pieces

(define (composer-name key)
  (or (assoc-ref composers key) key))

(define (typesetter-name key)
  (ref (assoc-ref typesetters key) 'name key))

;; Names of an instrument and a style in the language of the page, which
;; site/translations/LANG.scm translates in the context instrument or style
(define (instrument-name key)
  (translate (or (assoc-ref instruments key) key) "instrument"))

(define (style-name key)
  (translate (or (assoc-ref styles key) key) "style"))

;; Instrument or style field from its PARTS, with the first match of each
;; key a link to the page of the key, which Pagefind takes as a value of
;; the filter KIND, instrument or style, by the name of the key.  Where the
;; name differs from the text, as in a translation, the link has the name
;; as its title, which Pagefind indexes, so that a search for the name
;; finds the piece.  On a page in another language, the title gives the
;; English name as well where it differs from the text too, as String
;; Ensemble for String Quartet.  A later match of the same key, as Soprano
;; after Voice, stays text.
(define (linked-parts kind parts name-of url-of)
  (let loop ((parts parts) (linked '()))
    (match parts
      (() '())
      ((((? string? key) . text) . rest)
       (if (member key linked)
           (cons (english-text text) (loop rest linked))
           (let* ((name (name-of key))
                  (english (parameterize ((language "en")) (name-of key)))
                  (title (if (or (string=? english name)
                                 (string-ci=? english text))
                             name
                             (string-append
                              name (format #f (translate " (~a)") english)))))
             (cons `(a (@ (href ,(url-of key))
                          (data-pagefind-filter ,(string-append kind ":" name))
                          ,@(if (string-ci=? title text)
                                '()
                                `((title ,title) (data-pagefind-index-attrs "title"))))
                       ,(english-text text))
                   (loop rest (cons key linked))))))
      ((text . rest) (cons (english-text text) (loop rest linked))))))

;; Names of the typesetters of a piece: those of their entries, then the
;; names that the catalog lacks, as the maintainer field gives them
(define (typesetter-names piece)
  (append (map typesetter-name (ref piece 'typesetters '()))
          (ref piece 'other-typesetters '())))

(define (size-text bytes)
  (if (< bytes 1000000)
      (format #f "~d kB" (max 1 (round (/ bytes 1000))))
      (format #f "~,1f MB" (/ bytes 1000000.0))))

(define download-labels
  '((a4 . "PDF, A4")
    (letter . "PDF, US letter")
    (midi . "MIDI")
    (source . "LilyPond source")))

;; Link to the source of PIECE, if a single LilyPond file, in the
;; repository on its forge, which serves it as plain text, in parentheses
;; after a space, which a translation may write otherwise.  The file there
;; keeps the fields mutopiaX and mutopiacomposer that the published
;; source leaves out.
(define (raw-source piece)
  (let ((source (ref (ref piece 'files '()) 'source)))
    (if (and source (string-suffix? ".ly" source)
             (not (string-null? source-url)))
        (translate-nodes
         " (~a)"
         `(a (@ (href ,(string-append source-url "/ftp/" (ref piece 'path)
                                      "/" source)))
             ,(translate "raw")))
        '())))

;; Player of the MIDI file of PIECE, after a space, for a single file in a
;; build with players: a play button, a progress bar of the load of the
;; SoundFont, and, once the file loads, a slider of the position with the
;; position and the length, and a slider of the tempo in percent.
;; site/wasm/src/player.rs shows it.
(define (player piece)
  (if (and players? (string-suffix? ".mid" (ref (ref piece 'files) 'midi)))
      `(" " (span (@ (hidden "")
                     (data-midi ,(file-url piece 'midi))
                     (data-sounds ,(url "audio" (basename soundfont)))
                     (data-synth ,(url "js/mutopia_synth.wasm"))
                     (data-processor ,(url "js/player.js")))
                  (button (@ (type "button")
                             (data-play ,(translate "Play"))
                             (data-pause ,(translate "Pause")))
                          ,(translate "Play"))
                  " " (progress (@ (hidden "")
                                   (aria-label ,(translate "Loading the sounds"))))
                  (span (@ (hidden ""))
                        " " (span (input (@ (type "range") (name "position")
                                            (aria-label ,(translate "Position"))
                                            (aria-valuetext "0:00")
                                            (min "0") (max "0") (step "any")
                                            (value "0")))
                                  " " (time (@ (datetime "PT0S")) "0:00")
                                  " / " (time (@ (datetime "PT0S")) "0:00"))
                        " " (span (label ,(translate "Tempo")
                                         ;; Firefox would otherwise restore
                                         ;; the tempo on a reload, under the
                                         ;; output of 100%
                                         " " (input (@ (type "range") (name "tempo")
                                                       (autocomplete "off")
                                                       (aria-valuetext "100%")
                                                       (min "25") (max "200")
                                                       (step "5") (value "100"))))
                                  " " (output "100%")))))
      '()))

(define license-names
  '(("CC0-1.0" . "Public domain (CC0 1.0)")
    ("CC-BY-4.0" . "Creative Commons Attribution 4.0")
    ("CC-BY-SA-4.0" . "Creative Commons Attribution-ShareAlike 4.0")))

;; Name of the license that FIELD gives by its identifier or its name in
;; license-names, in the language of the page, or FIELD itself, in
;; English, for another license
(define (license-text field)
  (match (or (assoc-ref license-names field)
             (find (cut string=? field <>) (map cdr license-names)))
    (#f (english-text field))
    (name (translate name))))

(define (piece-link piece)
  `(li (a (@ (href ,(piece-url piece)))
          ,(ref piece 'title)
          ,@(let ((opus (ref piece 'opus))) (if opus `(", " ,opus) '())))
       " " ,(composer-name (ref piece 'composer))
       ,@(let ((instrument (ref piece 'instrument)))
           (if instrument `(", " ,(english-text instrument)) '()))))

;; ITEMS with a comma between each two
(define (comma-separated items)
  (if (null? items)
      '()
      (cons (car items) (append-map (lambda (item) (list ", " item)) (cdr items)))))

;; Term LABEL and its description CONTENT in the details of a piece, with
;; spaces around them so that the search index does not run them together
(define (term label . content)
  `(" " (dt ,label) " " (dd ,@content)))

(define (detail label value)
  (if (and value (not (equal? value "")))
      (term label value)
      '()))

;; Term LABEL and the text VALUE of a header field in English, or nothing
;; without a value
(define (english-detail label value)
  (detail label (and value (english-text value))))

;; Address of the link HREF in a field: the page of the piece that a link
;; to piece-info.cgi of the old website gives the ID of, HREF itself for
;; another address from http://, https://, or mailto:, or #f for a link
;; relative to the old website
(define (link-address href)
  (let* ((match (string-match "piece-info\\.cgi\\?id=([0-9]+)$" href))
         (piece (and match (hashv-ref pieces-by-id
                                      (string->number (match:substring match 1))))))
    (cond (piece (piece-url piece))
          ((any (cut string-prefix? <> href) '("http://" "https://" "mailto:"))
           href)
          (else #f))))

;; Text of a field that holds HTML, such as many moreInfo fields, as SXML
;; nodes.  The elements a, b, blockquote, br, em, i, li, ol, p, strong, and
;; ul stay, each link with the address that link-address gives, scripts
;; and styles go, and the other elements give their text.  Text without a
;; tag, or that does not parse as XML with the entities of HTML that the
;; fields use, stays as it is.
(define (html-field text)
  (define entities
    '((nbsp . "\u00a0") (lsquo . "\u2018") (rsquo . "\u2019")
      (ldquo . "\u201c") (rdquo . "\u201d") (hellip . "\u2026")
      (copy . "\u00a9")))
  (define (contents children)
    (append-map clean (match children ((('@ . _) . rest) rest) (_ children))))
  (define (clean node)
    (match node
      ((? string?) (list node))
      (('a . children)
       (let ((href (match children
                     ((('@ . (= (cut assq 'href <>) ('href value))) . _)
                      (link-address value))
                     (_ #f))))
         (if href
             `((a (@ (href ,href)) ,@(contents children)))
             (contents children))))
      (((and tag (or 'b 'blockquote 'br 'em 'i 'li 'ol 'p 'strong 'ul)) . children)
       `((,tag ,@(contents children))))
      (((or 'script 'style) . _) '())
      ((_ . children) (contents children))
      (_ '())))
  (if (string-index text #\<)
      (catch #t
        (lambda ()
          ;; Lone & of the text, as in an address, escaped first
          (match (xml->sxml
                  (string-append
                   "<div>"
                   (regexp-substitute/global
                    #f "&([A-Za-z]+;|#[0-9]+;|#x[0-9A-Fa-f]+;)?" text
                    'pre (lambda (m) (if (match:substring m 1)
                                         (match:substring m 0)
                                         "&amp;"))
                    'post)
                   "</div>")
                  #:entities entities)
            (('*TOP* . nodes) (append-map clean nodes))))
        (const (list text)))
      (list text)))

(define (piece-page piece)
  (let* ((title (ref piece 'title (ref piece 'name)))
         (files (ref piece 'files '()))
         (sizes (ref piece 'sizes '()))
         (lilypond (ref piece 'lilypond '())))
    (page (string-append "piece/" (ref piece 'path) "/index.html") title
          `((article
             (@ (data-pagefind-body "") ,(search-category "piece"))
             (header
              ,(let ((heading `(h1 (@ (data-pagefind-meta "title")) ,title))
                     (subtitle (ref piece 'subtitle)))
                 (if subtitle
                     `(hgroup ,heading (p ,(english-text subtitle)))
                     heading))
              (p (a (@ (href ,(composer-url (ref piece 'composer)))
                       (data-pagefind-filter "composer"))
                    ,(composer-name (ref piece 'composer)))))
             ,@(if (ref files 'preview)
                   `((img (@ (src ,(file-url piece 'preview))
                             (alt ,(format #f (translate "First system of ~a")
                                           title)))))
                   '())
             (section
              (@ (data-pagefind-ignore ""))
              (h2 ,(translate "Download"))
              (ul ,@(filter-map
                     (lambda (kind)
                       (and (ref files (car kind))
                            `(li (a (@ (href ,(file-url piece (car kind))))
                                    ,(translate (cdr kind)))
                                 " " ,(ref (ref piece 'files) (car kind))
                                 ", " ,(size-text (ref sizes (car kind)))
                                 ,@(if (eq? (car kind) 'source) (raw-source piece) '())
                                 ,@(if (eq? (car kind) 'midi) (player piece) '()))))
                     download-labels)))
             (section
              (h2 (@ (data-pagefind-ignore "")) ,(translate "Details"))
              (dl ,@(detail (translate "Opus") (ref piece 'opus))
                  ,@(detail (translate "Lyricist") (ref piece 'lyricist))
                  ,@(detail (translate "Arranger") (ref piece 'arranger))
                  ,@(let ((parts (ref piece 'instrument-parts)))
                      (if parts
                          ;; Field as it is, without the titles of its
                          ;; links, for the results of the search
                          (apply term (translate "Instrument")
                                 `(@ (data-pagefind-meta
                                      ,(string-append "instrument:"
                                                      (ref piece 'instrument))))
                                 (linked-parts "instrument" parts
                                               instrument-name instrument-url))
                          '()))
                  ,@(let ((parts (ref piece 'style-parts)))
                      (if parts
                          (apply term (translate "Style")
                                 (linked-parts "style" parts style-name style-url))
                          '()))
                  ,@(english-detail (translate "Date of composition") (ref piece 'date))
                  ,@(english-detail (translate "Source") (ref piece 'source))
                  ,@(detail (translate "License")
                            (license-text (ref piece 'license "")))
                  ,@(let ((names (append
                                  (map (lambda (key)
                                         `(a (@ (href ,(typesetter-url key))
                                                (data-pagefind-filter "typesetter"))
                                             ,(typesetter-name key)))
                                       (ref piece 'typesetters '()))
                                  (ref piece 'other-typesetters '()))))
                      (if (null? names)
                          '()
                          (apply term (translate "Typeset by")
                                 (comma-separated names))))
                  ,@(let ((date (ref piece 'footer-date)))
                      (if date
                          (term (translate "Last updated")
                                `(time (@ (datetime ,date)) ,date))
                          '()))
                  ,@(detail (translate "Mutopia ID") (and (ref piece 'id)
                                                          (number->string (ref piece 'id))))
                  ,@(detail "LilyPond"
                            (if (ref lilypond 'converted)
                                (format #f (translate "~a, converted from ~a")
                                        (ref lilypond 'engraved "")
                                        (ref lilypond 'declared ""))
                                (ref lilypond 'engraved "")))
                  ,@(let ((keys (ref piece 'collections '())))
                      (if (null? keys)
                          '()
                          (apply term (translate "Collection")
                                 (comma-separated
                                  (map (lambda (key)
                                         `(a (@ (href ,(collection-url key)))
                                             ,(collection-title key)))
                                       keys)))))
                  ,@(let ((info (ref piece 'more-info)))
                      (if info
                          (apply term (translate "More information")
                                 (in-english (html-field info)))
                          '())))))))))

(define (piece-pages site posts)
  (map piece-page pieces))

;;; Indexes

;; Collections that hold engraved pieces, in the order of
;; catalog/collections.scm, each paired with its pieces in the order of
;; its IDs
(define collection-groups
  (filter-map (lambda (collection)
                (let ((members (filter-map (cut hashv-ref pieces-by-id <>)
                                           (ref collection 'ids '()))))
                  (and (pair? members) (cons (ref collection 'key) members))))
              collections))

;; Association list of each key to its pieces, in the order of the pieces.
;; KEYS gives the list of keys of a piece.
(define (group-by keys)
  (let ((table (make-hash-table)))
    (for-each (lambda (piece)
                (for-each (lambda (key)
                            (hash-set! table key
                                       (cons piece (hash-ref table key '()))))
                          (keys piece)))
              (reverse pieces))
    (sort (hash-map->list cons table)
          (lambda (a b) (string-ci<? (car a) (car b))))))

;; Pieces of each composer, instrument, and style
(define composer-groups (group-by (lambda (p) (list (ref p 'composer)))))
(define instrument-groups (group-by (lambda (p) (ref p 'instruments '()))))
(define style-groups (group-by (lambda (p) (ref p 'styles '()))))

;; Builder of an index of the groups and of one page per group.  The search
;; finds a group by its heading and INTRO, in the category DIR, and shows
;; and sorts the groups by the number of their pieces.  A heading that a
;; translation changes has the English name as its title, which Pagefind
;; indexes, so that a search for the English name finds the group in every
;; language.  DESCRIBE gives the description of a group as a list of nodes,
;; which its page shows between its heading and its pieces, or #f.
(define* (index-pages dir heading groups label group-url
                      #:key (intro (const '())) (describe (const #f)))
  (lambda (site posts)
    (cons (page (string-append dir "/index.html") (translate heading)
                `((h1 ,(translate heading))
                  (ul (@ (class "index"))
                      ,@(map (lambda (group)
                               `(li (a (@ (href ,(group-url (car group))))
                                       ,(label (car group)))
                                    " " ,(length (cdr group))))
                             groups))))
          (map (lambda (group)
                 (page (string-append (substring (group-url (car group))
                                                 (string-length (page-url "")))
                                      "index.html")
                       (label (car group))
                       (let ((count (format #f "pieces:~d" (length (cdr group))))
                             (description (describe (car group)))
                             (english (parameterize ((language "en"))
                                        (label (car group)))))
                         `((header (@ (data-pagefind-body "")
                                      ,(search-category dir)
                                      (data-pagefind-meta ,count)
                                      (data-pagefind-sort ,count))
                                   (h1 ,@(if (string=? english (label (car group)))
                                             '()
                                             `((@ (title ,english)
                                                  (data-pagefind-index-attrs "title"))))
                                       ,(label (car group)))
                                   ,@(intro (car group)))
                           ,@(if description
                                 `(,@description (h2 ,(translate "Pieces")))
                                 '())
                           (ul ,@(map piece-link (cdr group)))))))
               groups))))

(define (collection-title key)
  (or (any (lambda (c) (and (equal? (ref c 'key) key) (ref c 'title)))
           collections)
      key))

;; NODES with each relative address of a link or an image resolved against
;; the directory BASE
(define (resolve-addresses base nodes)
  (define (resolve address)
    (if (or (string-prefix? "/" address) (string-prefix? "#" address)
            (string-match "^[A-Za-z][A-Za-z0-9+.-]*:" address))
        address
        (string-append base address)))
  (define (walk node)
    (match node
      (('@ . attributes)
       `(@ ,@(map (match-lambda
                    (((and name (or 'href 'src)) address)
                     (list name (resolve address)))
                    (attribute attribute))
                  attributes)))
      (((? symbol? tag) . children) (cons tag (map walk children)))
      (_ node)))
  (map walk nodes))

;; Description of the collection KEY and the downloads of its book as a
;; list of nodes, or #f when it has neither.  The links of the description
;; and of the book lead to the files that make copies beside the English
;; page, which the page in another language shares.
(define (collection-description key)
  (let* ((collection (find (lambda (c) (equal? (ref c 'key) key)) collections))
         (book (and collection (ref collection 'book)))
         (nodes (append
                 (in-english
                  (resolve-addresses
                   (url "collection" key "")
                   (or (and collection (ref collection 'description)) '())))
                 (if book
                     `((section
                        (@ (data-pagefind-ignore ""))
                        (h2 ,(translate "Book"))
                        (ul ,@(filter-map
                               (lambda (kind)
                                 (let ((file (ref (ref book 'files) (car kind))))
                                   (and file
                                        `(li (a (@ (href ,(url "collection" key file)))
                                                ,(translate (cdr kind)))
                                             " " ,file ", "
                                             ,(size-text (ref (ref book 'sizes)
                                                              (car kind)))))))
                               download-labels))))
                     '()))))
    (and (pair? nodes) nodes)))

(define (newest n)
  (let ((dated (filter (cut ref <> 'id) pieces)))
    (take (sort dated (lambda (a b) (> (ref a 'id) (ref b 'id))))
          (min n (length dated)))))

;; Suggestions of the search box, which the browser offers as the words
;; are typed: the names of the composers, instruments, styles, and
;; collections that have pages
(define (search-suggestions)
  `(datalist
    (@ (id "search-suggestions"))
    ,@(map (lambda (name) `(option (@ (value ,name))))
           (sort (delete-duplicates
                  (append-map (lambda (groups name-of)
                                (map (compose name-of car) groups))
                              (list composer-groups instrument-groups
                                    style-groups collection-groups)
                              (list composer-name instrument-name
                                    style-name collection-title)))
                 string-ci<?))))

(define (home-pages site posts)
  (list
   (page "index.html" (translate "Free sheet music")
         `((h1 ,(translate "Free sheet music"))
           (p ,(format #f (translate "The Mutopia Project offers ~a pieces of \
sheet music based on editions in the public domain, typeset with LilyPond by \
volunteers.  Every piece is free to download, print, copy, perform, and \
modify.")
                       (length pieces)))
           (search
            (form (@ (action ,(page-url "search/")))
                  (label (@ (for "q")) ,(translate "Search the archive")) " "
                  (input (@ (id "q") (name "q") (type "search")))
                  " " (button ,(translate "Search"))))
           (section
            (h2 ,(translate "Latest additions"))
            (ul ,@(map piece-link (newest 10)))
            (p (a (@ (href ,(page-url "latest/"))) ,(translate "More additions"))))))
   (page "latest/index.html" (translate "Latest additions")
         `((h1 ,(translate "Latest additions"))
           (ul ,@(map piece-link (newest 50)))))
   ;; Search form, which site/wasm/src/search.rs fills in from the index of
   ;; Pagefind: a link to each category with the number of its results,
   ;; and the filters of the pieces.  It has no button, since the results
   ;; follow the words as they are typed, and Enter still submits a form
   ;; with a single text field.  The script takes its messages in the
   ;; language of the page from the data attributes of the elements that
   ;; show them, with each {name} for a value that it puts there.
   (page "search/index.html" (translate "Search")
         `((h1 ,(translate "Search"))
           (search
            (form (@ (id "search-form") (action ,(page-url "search/"))
                     (data-pagefind ,(url "pagefind/pagefind.js"))
                     (data-count ,(translate "{label} ({count})")))
                  (p (label (@ (for "q")) ,(translate "Search for")) " "
                     (input (@ (id "q") (name "q") (type "search")
                               (list "search-suggestions")))
                     ,(search-suggestions))
                  (input (@ (type "hidden") (name "type") (value "piece")))
                  (p (@ (id "search-categories") (hidden ""))
                     ,(translate "Search in: ")
                     ,@(append-map (match-lambda
                                     ((key label one other)
                                      `((a (@ (href ,(page-url "search/"))
                                              (data-category ,key)
                                              (data-one ,(translate one "counted"))
                                              (data-other ,(translate other "counted"))
                                              (data-plural ,(translate other)))
                                           ,(translate label))
                                        " ")))
                                   categories))
                  (fieldset (@ (id "search-filters") (hidden "")
                               (data-clear ,(translate "Clear filters")))
                            (legend ,(translate "Filters"))
                            ,@(map (lambda (filter)
                                     `(label ,(translate (cdr filter)) " "
                                             (select (@ (name ,(car filter)))
                                                     (option (@ (value ""))
                                                             ,(translate "Any")))))
                                   piece-filters))))
           (p (output
               (@ (id "search-status")
                  (data-missing ,(translate "The search index is missing."))
                  (data-prompt-piece ,(translate "Type words from the title, \
composer, instrument, style, or typesetter of a piece, or choose a filter."))
                  (data-prompt ,(translate "Type a name to search the {category}."))
                  (data-none ,(translate "No {category} found."))
                  (data-found ,(translate "{count} {noun} found."))
                  (data-found-range ,(translate "{count} {noun} found, showing \
{first} to {last}.")))
               ""))
           (ol (@ (id "search-results")) "")
           (nav (@ (id "search-pages") (aria-label ,(translate "Pages"))
                   (data-previous ,(translate "Previous"))
                   (data-next ,(translate "Next"))
                   (data-page ,(translate "Page {page} of {pages}")))
                "")
           (noscript
            (p ,@(translate-nodes
                  "The search needs JavaScript.  The pages of the ~a, ~a, ~a, \
~a, and ~a list every piece."
                  `(a (@ (href ,(page-url "composer/"))) ,(translate "composers"))
                  `(a (@ (href ,(page-url "instrument/"))) ,(translate "instruments"))
                  `(a (@ (href ,(page-url "style/"))) ,(translate "styles"))
                  `(a (@ (href ,(page-url "collection/"))) ,(translate "collections"))
                  `(a (@ (href ,(page-url "typesetter/"))) ,(translate "typesetters")))))))
   ;; JavaScript Web Labels, which GNU LibreJS reads from the rows of the
   ;; table with this id: the script, its license, and its source
   (page "javascript/index.html" (translate "JavaScript license information")
         `((h1 ,(translate "JavaScript license information"))
           (p ,(translate "Each script that the pages run, with its license and \
its source."))
           (table (@ (id "jslicense-labels1"))
                  (thead (tr (th ,(translate "Script"))
                             (th ,(translate "License"))
                             (th ,(translate "Source" "code"))))
                  (tbody
                   ,@(map (match-lambda
                            ((script license license-url source source-url)
                             `(tr (td (a (@ (href ,(url script))) ,script))
                                  (td (a (@ (href ,license-url)) ,license))
                                  (td (a (@ (href ,source-url)) ,source)))))
                          scripts)))))))

;; Scripts that the pages run, each with its license and source, as text
;; and an address.  The WebAssembly module and its JavaScript glue, which
;; site/site.mk compiles from site/wasm, have the archive of the crate as
;; their source.  Pagefind writes its scripts when it indexes the site,
;; from the source of the version that PAGEFIND_VERSION gives.
(define scripts
  (let* ((gpl "https://www.gnu.org/licenses/gpl-3.0.html")
         (crate "js/mutopia-source.tar.gz")
         (version (let ((version (getenv "PAGEFIND_VERSION")))
                    (if (and version (not (string-null? version)))
                        version
                        (error "PAGEFIND_VERSION is not set"))))
         (pagefind "https://github.com/CloudCannon/pagefind/")
         (tree (string-append pagefind "tree/v" version))
         (expat (string-append pagefind "blob/v" version "/LICENSE"))
         (release (string-append "Pagefind " version)))
    `(("js/site.js" "GPL-3.0-or-later" ,gpl "js/site.js" ,(url "js/site.js"))
      ("js/mutopia.js" "GPL-3.0-or-later" ,gpl ,crate ,(url crate))
      ("js/mutopia_bg.wasm" "GPL-3.0-or-later" ,gpl ,crate ,(url crate))
      ("js/mutopia_synth.wasm" "GPL-3.0-or-later" ,gpl ,crate ,(url crate))
      ("js/player.js" "GPL-3.0-or-later" ,gpl "js/player.js" ,(url "js/player.js"))
      ("pagefind/pagefind.js" "Expat" ,expat ,release ,tree)
      ("pagefind/pagefind-worker.js" "Expat" ,expat ,release ,tree))))

;;; Feed

(define (feed site posts)
  (define (absolute path) (string-append site-url path))
  ;; Identifier of the page at PATH under the address of the project,
  ;; whatever SITE_URL and SITE_PATH are, so that it stays when the
  ;; site moves, as RFC 4287 requires
  (define (permanent path) (string-append "https://www.mutopiaproject.org/" path))
  (define (entry piece)
    `(entry (title ,(ref piece 'title))
            (id ,(permanent (string-append "piece/" (ref piece 'path) "/")))
            (link (@ (href ,(absolute (piece-url piece)))))
            (updated ,(string-append (ref piece 'footer-date) "T00:00:00Z"))
            (author (name ,(let ((names (typesetter-names piece)))
                             (if (null? names)
                                 "Mutopia Project"
                                 (string-join names ", ")))))
            (summary ,(string-append (ref piece 'title) " by "
                                     (composer-name (ref piece 'composer))
                                     (let ((instrument (ref piece 'instrument)))
                                       (if instrument
                                           (string-append ", for " instrument)
                                           ""))))))
  (let ((latest (filter (cut ref <> 'footer-date) (newest 25))))
    (list (serialized-artifact
           "feed.xml"
           `(*TOP* (*PI* xml "version=\"1.0\" encoding=\"utf-8\"")
                   (feed (@ (xmlns "http://www.w3.org/2005/Atom"))
                         (title "Mutopia Project: latest additions")
                         (id ,(permanent ""))
                         (link (@ (rel "self") (href ,(absolute (url "feed.xml")))))
                         (link (@ (href ,(absolute site-path))))
                         ;; Latest date of the entries
                         (updated ,(string-append
                                    (fold (lambda (piece date)
                                            (let ((other (ref piece 'footer-date)))
                                              (if (string>? other date) other date)))
                                          "1970-01-01" latest)
                                    "T00:00:00Z"))
                         ,@(map entry latest)))
           (lambda (sxml port) (sxml->xml sxml port))))))

;;; Manual

;; Texinfo file of the manual in the language of the page: the translation
;; that doc/Makefile writes from its PO file, or the English manual for a
;; language without one
(define (manual-source)
  (if (file-exists? (string-append "doc/po/" (language) ".po"))
      (string-append "doc/build/" (language) "/mutopia.texi")
      "doc/mutopia.texi"))

;; Elements with the tag TAG among the children of the element NODE
(define (children tag node)
  (filter (lambda (child) (and (pair? child) (eq? (car child) tag)))
          (cdr node)))

;; HTML of the manual in the language of the page as SXML, which makeinfo
;; writes as XML with a character reference in place of each named
;; entity, so that xml->sxml reads it.  A translation sets its document
;; language, in which doc/document-strings.pm gives the words that
;; makeinfo adds, such as Next.
(define (manual-document source translated)
  (let* ((port (apply open-pipe* OPEN_READ "makeinfo"
                      "--html" "--no-split" "--output=-"
                      "--set-customization-variable" "USE_XML_SYNTAX=1"
                      "--set-customization-variable" "USE_NUMERIC_ENTITY=1"
                      `(,@(if translated
                              `("--set-customization-variable"
                                ,(string-append "documentlanguage=" (language))
                                "--init-file=./doc/document-strings.pm")
                              '())
                        ,source)))
         (xml (get-string-all port)))
    (unless (eqv? 0 (status:exit-val (close-pipe port)))
      (error "makeinfo failed on" source))
    (xml->sxml xml)))

;; Manual as one page in the layout of the other pages, with the body of
;; the HTML of makeinfo and the style element of its head, whose rules
;; hide the link beside each heading until the pointer rests on the
;; heading, among others
(define (manual site posts)
  (let* ((source (manual-source))
         (translated (not (equal? source "doc/mutopia.texi")))
         (html (car (children 'html (manual-document source translated))))
         (head (car (children 'head html)))
         (body (match (car (children 'body html))
                 (('body ('@ . _) . nodes) nodes)
                 (('body . nodes) nodes))))
    (list (page "manual/index.html" (translate "Manual")
                (if translated body (in-english body))
                (children 'style head)))))

;;; Site

(site #:title "Mutopia Project"
      ;; Host, which Haunt requires and no builder of this file uses
      #:domain "www.mutopiaproject.org"
      #:build-directory (env "OUT" "build/site")
      #:posts-directory "site/posts"
      #:readers '()
      #:builders
      (append
       (map in-each-language
            (list piece-pages
                  home-pages
                  manual
                  (index-pages "composer" "Composers" composer-groups
                               composer-name composer-url)
                  (index-pages "instrument" "Instruments" instrument-groups
                               instrument-name instrument-url)
                  (index-pages "style" "Styles" style-groups
                               style-name style-url)
                  (index-pages "collection" "Collections" collection-groups
                               collection-title collection-url
                               #:describe collection-description)
                  (index-pages "typesetter" "Typesetters"
                               (group-by (lambda (p) (ref p 'typesetters '())))
                               typesetter-name typesetter-url
                               #:intro
                               (lambda (key)
                                 (let ((web (ref (assoc-ref typesetters key) 'web)))
                                   (if web
                                       `((p (a (@ (href ,web)) ,web)))
                                       '()))))))
       (list feed
             (lambda (site posts)
               (list (verbatim-artifact (env "MODUS_CSS" "build/modus.css")
                                        "css/modus.css")))
             ;; WebAssembly module of the scripts, its JavaScript glue,
             ;; the module of the synthesizer of the MIDI files, and the
             ;; archive of their source
             (lambda (site posts)
               (map (lambda (file)
                      (verbatim-artifact (string-append (env "WASM" "build/wasm")
                                                        "/" file)
                                         (string-append "js/" file)))
                    '("mutopia.js" "mutopia_bg.wasm" "mutopia_synth.wasm"
                      "mutopia-source.tar.gz")))
             ;; SoundFont of the players
             (lambda (site posts)
               (if players?
                   (list (verbatim-artifact soundfont
                                            (string-append "audio/" (basename soundfont))))
                   '()))
             (static-directory "site/static/css" "css")
             (static-directory "site/static/js" "js"))))
