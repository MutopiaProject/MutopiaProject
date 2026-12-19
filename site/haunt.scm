;;; Website of the Mutopia Project, which Haunt builds from the catalog that
;;; make writes.  site/site.mk runs it as
;;;
;;;   haunt build --config=site/haunt.scm
;;;
;;; with these environment variables:
;;;
;;;   CATALOG           catalog of the pieces, as site/catalog.scm writes it
;;;   OUT               directory to write the site into
;;;   SITE_URL          scheme and host of the site, for the feed
;;;   SITE_PATH         path of the site under its host, ending with a slash
;;;   FTP_URL           prefix of the links to the files of the pieces
;;;   PAGEFIND_VERSION  version of Pagefind, for the source of its scripts

(use-modules (haunt artifact)
             (haunt builder assets)
             (haunt html)
             (haunt site)
             (ice-9 format)
             (ice-9 match)
             (ice-9 regex)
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

;;; Addresses

;; Path under the site of the parts joined with slashes
(define (url . parts)
  (string-append site-path (string-join parts "/")))

(define (piece-url piece) (url "piece" (ref piece 'path) ""))
(define (composer-url key) (url "composer" key ""))
(define (instrument-url key) (url "instrument" key ""))
(define (style-url key) (url "style" key ""))
(define (collection-url key) (url "collection" key ""))
(define (typesetter-url key) (url "typesetter" key ""))

;; Kinds of pages that the search page finds, each by the directory of its
;; pages, which the filter category of Pagefind names
(define categories
  '(("piece" . "Pieces")
    ("composer" . "Composers")
    ("instrument" . "Instruments")
    ("style" . "Styles")
    ("collection" . "Collections")
    ("typesetter" . "Typesetters")))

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

(define (layout title body)
  `((doctype "html")
    (html (@ (lang "en"))
          (head (meta (@ (charset "utf-8")))
                (meta (@ (name "viewport")
                         (content "width=device-width, initial-scale=1")))
                ;; Light or dark from the first paint, before the stylesheet
                (meta (@ (name "color-scheme") (content "light dark")))
                (title ,title " | Mutopia Project")
                (link (@ (rel "stylesheet") (href ,(url "css/mutopia.css"))))
                (script (@ (src ,(url "js/theme.js"))) "")
                (script (@ (type "speculationrules")) ,speculation-rules)
                (link (@ (rel "alternate") (type "application/atom+xml")
                         (title "Latest additions") (href ,(url "feed.xml")))))
          (body
           ;; site/site.mk gives the manual this header and the footer
           ;; below, with the color-scheme, the stylesheet, and the theme
           ;; script.
           (header
            (a (@ (class "brand") (href ,site-path)) "Mutopia Project") " "
            ;; Before the menu, so that it floats on the line of the name
            ;; of the site wherever the menu goes
            (button (@ (id "theme") (type "button") (hidden "")) "Theme") " "
            (nav (@ (aria-label "Main"))
                 (a (@ (href ,(url "composer/"))) "Composers") " "
                 (a (@ (href ,(url "instrument/"))) "Instruments") " "
                 (a (@ (href ,(url "style/"))) "Styles") " "
                 (a (@ (href ,(url "collection/"))) "Collections") " "
                 (a (@ (href ,(url "typesetter/"))) "Typesetters") " "
                 (a (@ (href ,(url "latest/"))) "Latest") " "
                 (a (@ (href ,(url "search/"))) "Search") " "
                 (a (@ (href ,(url "manual/"))) "Manual")))
           (main ,@body)
           (footer (@ (class "meta"))
                   (p "Copyright © " ,build-year " Mutopia Project")
                   (p "All pieces may be freely performed, modified, and "
                      "redistributed, in their original or a modified form, "
                      "under the terms of their licenses.")
                   ;; Licenses of the scripts for GNU LibreJS
                   (p (a (@ (href ,(url "javascript/")) (data-jslicense "1"))
                         "JavaScript license information")))))))

;; Writer of a page.  sxml->html of Haunt 0.3 escapes the quotation marks
;; of the speculation rules, which their script element must hold as they
;; are, so the writer puts them back.  A page that already holds them as
;; they are is written unchanged.
(define (page->html tree port)
  (let* ((html (sxml->html-string tree))
         (escaped (sxml->html-string speculation-rules))
         (start (string-contains html escaped)))
    (display (if start
                 (string-replace html speculation-rules
                                 start (+ start (string-length escaped)))
                 html)
             port)))

(define (page file-name title body)
  (serialized-artifact file-name (layout title body) page->html))

;;; Pieces

(define (composer-name key)
  (or (assoc-ref composers key) key))

(define (typesetter-name key)
  (ref (assoc-ref typesetters key) 'name key))

(define (instrument-name key)
  (or (assoc-ref instruments key) key))

(define (style-name key)
  (or (assoc-ref styles key) key))

;; Instrument or style field from its PARTS, with the first match of each
;; key a link to the page of the key, which Pagefind takes as a value of
;; the filter KIND, instrument or style, by the name of the key.  A later
;; match of the same key, as Soprano after Voice, stays text.
(define (linked-parts kind parts name-of url-of)
  (let loop ((parts parts) (linked '()))
    (match parts
      (() '())
      ((((? string? key) . text) . rest)
       (if (member key linked)
           (cons text (loop rest linked))
           (cons `(a (@ (href ,(url-of key))
                        (data-pagefind-filter ,(string-append kind ":" (name-of key))))
                     ,text)
                 (loop rest (cons key linked)))))
      ((text . rest) (cons text (loop rest linked))))))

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

;; Link to the copy of the source of PIECE, if a single LilyPond file, that
;; site/site.mk writes with .txt appended for browsers to show as text
(define (raw-source piece)
  (let ((source (ref (ref piece 'files '()) 'source)))
    (if (and source (string-suffix? ".ly" source))
        `(" (" (a (@ (href ,(string-append (file-url piece 'source) ".txt")))
                  "raw")
          ")")
        '())))

(define license-names
  '(("CC0-1.0" . "Public domain (CC0 1.0)")
    ("CC-BY-4.0" . "Creative Commons Attribution 4.0")
    ("CC-BY-SA-4.0" . "Creative Commons Attribution-ShareAlike 4.0")))

(define (license-name id)
  (or (assoc-ref license-names id) id))

(define (piece-link piece)
  `(li (a (@ (href ,(piece-url piece)))
          ,(ref piece 'title)
          ,@(let ((opus (ref piece 'opus))) (if opus `(", " ,opus) '())))
       (span (@ (class "meta"))
             " " ,(composer-name (ref piece 'composer))
             ,@(let ((instrument (ref piece 'instrument)))
                 (if instrument `(", " ,instrument) '())))))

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
                 (if subtitle `(hgroup ,heading (p ,subtitle)) heading))
              (p (a (@ (href ,(composer-url (ref piece 'composer)))
                       (data-pagefind-filter "composer"))
                    ,(composer-name (ref piece 'composer)))))
             ,@(if (ref files 'preview)
                   `((img (@ (src ,(file-url piece 'preview))
                             (alt ,(string-append "First system of " title)))))
                   '())
             (section
              (@ (data-pagefind-ignore ""))
              (h2 "Download")
              (ul ,@(filter-map
                     (lambda (kind)
                       (and (ref files (car kind))
                            `(li (a (@ (href ,(file-url piece (car kind)))) ,(cdr kind))
                                 (span (@ (class "meta"))
                                       " " ,(ref (ref piece 'files) (car kind))
                                       ", " ,(size-text (ref sizes (car kind))))
                                 ,@(if (eq? (car kind) 'source) (raw-source piece) '()))))
                     download-labels)))
             (section
              (h2 (@ (data-pagefind-ignore "")) "Details")
              (dl ,@(detail "Opus" (ref piece 'opus))
                  ,@(detail "Lyricist" (ref piece 'lyricist))
                  ,@(detail "Arranger" (ref piece 'arranger))
                  ,@(let ((parts (ref piece 'instrument-parts)))
                      (if parts
                          ;; Field as it is, for the results of the search
                          (apply term "Instrument"
                                 '(@ (data-pagefind-meta "instrument"))
                                 (linked-parts "instrument" parts
                                               instrument-name instrument-url))
                          '()))
                  ,@(let ((parts (ref piece 'style-parts)))
                      (if parts
                          (apply term "Style"
                                 (linked-parts "style" parts style-name style-url))
                          '()))
                  ,@(detail "Date of composition" (ref piece 'date))
                  ,@(detail "Source" (ref piece 'source))
                  ,@(detail "License" (license-name (ref piece 'license "")))
                  ,@(let ((names (append
                                  (map (lambda (key)
                                         `(a (@ (href ,(typesetter-url key))
                                                (data-pagefind-filter "typesetter"))
                                             ,(typesetter-name key)))
                                       (ref piece 'typesetters '()))
                                  (ref piece 'other-typesetters '()))))
                      (if (null? names)
                          '()
                          (apply term "Typeset by" (comma-separated names))))
                  ,@(let ((date (ref piece 'footer-date)))
                      (if date
                          (term "Last updated" `(time (@ (datetime ,date)) ,date))
                          '()))
                  ,@(detail "Mutopia ID" (and (ref piece 'id)
                                              (number->string (ref piece 'id))))
                  ,@(detail "LilyPond"
                            (string-append
                             (ref lilypond 'engraved "")
                             (if (ref lilypond 'converted)
                                 (string-append ", converted from "
                                                (ref lilypond 'declared ""))
                                 "")))
                  ,@(let ((keys (ref piece 'collections '())))
                      (if (null? keys)
                          '()
                          (apply term "Collection"
                                 (comma-separated
                                  (map (lambda (key)
                                         `(a (@ (href ,(collection-url key)))
                                             ,(collection-title key)))
                                       keys)))))
                  ,@(let ((info (ref piece 'more-info)))
                      (if info
                          (apply term "More information" (html-field info))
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
;; and sorts the groups by the number of their pieces.  DESCRIBE gives the
;; description of a group as a list of nodes, which its page shows between
;; its heading and its pieces, or #f.
(define* (index-pages dir heading groups label group-url
                      #:key (intro (const '())) (describe (const #f)))
  (lambda (site posts)
    (cons (page (string-append dir "/index.html") heading
                `((h1 ,heading)
                  (ul (@ (class "index"))
                      ,@(map (lambda (group)
                               `(li (a (@ (href ,(group-url (car group))))
                                       ,(label (car group)))
                                    (span (@ (class "meta"))
                                          " " ,(length (cdr group)))))
                             groups))))
          (map (lambda (group)
                 (page (string-append (substring (group-url (car group))
                                                 (string-length site-path))
                                      "index.html")
                       (label (car group))
                       (let ((count (format #f "pieces:~d" (length (cdr group))))
                             (description (describe (car group))))
                         `((header (@ (data-pagefind-body "")
                                      ,(search-category dir)
                                      (data-pagefind-meta ,count)
                                      (data-pagefind-sort ,count))
                                   (h1 ,(label (car group)))
                                   ,@(intro (car group)))
                           ,@(if description
                                 `(,@description (h2 "Pieces"))
                                 '())
                           (ul ,@(map piece-link (cdr group)))))))
               groups))))

(define (collection-title key)
  (or (any (lambda (c) (and (equal? (ref c 'key) key) (ref c 'title)))
           collections)
      key))

;; Description of the collection KEY and the downloads of its book as a
;; list of nodes, or #f when it has neither.  The relative links of the
;; description lead to the files that make copies beside the page, as do
;; the PDFs of the book.
(define (collection-description key)
  (let* ((collection (find (lambda (c) (equal? (ref c 'key) key)) collections))
         (book (and collection (ref collection 'book)))
         (nodes (append
                 (or (and collection (ref collection 'description)) '())
                 (if book
                     `((section
                        (@ (data-pagefind-ignore ""))
                        (h2 "Book")
                        (ul ,@(filter-map
                               (lambda (kind)
                                 (let ((file (ref (ref book 'files) (car kind))))
                                   (and file
                                        `(li (a (@ (href ,(url "collection" key file)))
                                                ,(cdr kind))
                                             (span (@ (class "meta"))
                                                   " " ,file ", "
                                                   ,(size-text (ref (ref book 'sizes)
                                                                    (car kind))))))))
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
   (page "index.html" "Free sheet music"
         `((h1 "Free sheet music")
           (p "The Mutopia Project offers " ,(number->string (length pieces))
              " pieces of sheet music based on editions in the public domain, "
              "typeset with LilyPond by volunteers.  Every piece is free to "
              "download, print, copy, perform, and modify.")
           (search
            (form (@ (action ,(url "search/")))
                  (label (@ (for "q")) "Search the archive") " "
                  (input (@ (id "q") (name "q") (type "search")))
                  " " (button "Search")))
           (section
            (h2 "Latest additions")
            (ul ,@(map piece-link (newest 10)))
            (p (a (@ (href ,(url "latest/"))) "More additions")))))
   (page "latest/index.html" "Latest additions"
         `((h1 "Latest additions")
           (ul ,@(map piece-link (newest 50)))))
   ;; Search form, which js/search.js fills in from the index of Pagefind:
   ;; a link to each category with the number of its results, and the
   ;; filters of the pieces.  It has no button, since the results follow
   ;; the words as they are typed, and Enter still submits a form with a
   ;; single text field.
   (page "search/index.html" "Search"
         `((h1 "Search")
           (search
            (form (@ (id "search-form") (action ,(url "search/"))
                     (data-pagefind ,(url "pagefind/pagefind.js")))
                  (p (label (@ (for "q")) "Search for") " "
                     (input (@ (id "q") (name "q") (type "search")
                               (list "search-suggestions")))
                     ,(search-suggestions))
                  (input (@ (type "hidden") (name "type") (value "piece")))
                  (p (@ (id "search-categories") (hidden ""))
                     "Search in: "
                     ,@(append-map (lambda (category)
                                     `((a (@ (href ,(url "search/"))
                                             (data-category ,(car category)))
                                          ,(cdr category))
                                       " "))
                                   categories))
                  (fieldset (@ (id "search-filters") (hidden ""))
                            (legend "Filters")
                            ,@(map (lambda (filter)
                                     `(label ,(cdr filter) " "
                                             (select (@ (name ,(car filter)))
                                                     (option (@ (value "")) "Any"))))
                                   piece-filters))))
           (p (output (@ (id "search-status")) ""))
           (ol (@ (id "search-results")) "")
           (nav (@ (id "search-pages") (aria-label "Pages")) "")
           (noscript
            (p "The search needs JavaScript.  The pages of the "
               (a (@ (href ,(url "composer/"))) "composers") ", "
               (a (@ (href ,(url "instrument/"))) "instruments") ", "
               (a (@ (href ,(url "style/"))) "styles") ", "
               (a (@ (href ,(url "collection/"))) "collections") ", and "
               (a (@ (href ,(url "typesetter/"))) "typesetters")
               " list every piece."))
           (script (@ (src ,(url "js/search.js"))) "")))
   ;; JavaScript Web Labels, which GNU LibreJS reads from the rows of the
   ;; table with this id: the script, its license, and its source
   (page "javascript/index.html" "JavaScript license information"
         `((h1 "JavaScript license information")
           (p "Each script that the pages run, with its license and its "
              "source.")
           (table (@ (id "jslicense-labels1"))
                  (thead (tr (th "Script") (th "License") (th "Source")))
                  (tbody
                   ,@(map (match-lambda
                            ((script license license-url source source-url)
                             `(tr (td (a (@ (href ,(url script))) ,script))
                                  (td (a (@ (href ,license-url)) ,license))
                                  (td (a (@ (href ,source-url)) ,source)))))
                          scripts)))))))

;; Scripts that the pages run, each with its license and source, as text
;; and an address.  Pagefind writes its scripts when it indexes the site,
;; from the source of the version that PAGEFIND_VERSION gives.
(define scripts
  (let* ((gpl "https://www.gnu.org/licenses/gpl-3.0.html")
         (version (let ((version (getenv "PAGEFIND_VERSION")))
                    (if (and version (not (string-null? version)))
                        version
                        (error "PAGEFIND_VERSION is not set"))))
         (pagefind "https://github.com/CloudCannon/pagefind/")
         (tree (string-append pagefind "tree/v" version))
         (expat (string-append pagefind "blob/v" version "/LICENSE"))
         (release (string-append "Pagefind " version)))
    `(("js/theme.js" "GPL-3.0-or-later" ,gpl "js/theme.js" ,(url "js/theme.js"))
      ("js/search.js" "GPL-3.0-or-later" ,gpl "js/search.js" ,(url "js/search.js"))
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

;;; Site

(site #:title "Mutopia Project"
      ;; Host, which Haunt requires and no builder of this file uses
      #:domain "www.mutopiaproject.org"
      #:build-directory (env "OUT" "build/site")
      #:posts-directory "site/posts"
      #:readers '()
      #:builders
      (list piece-pages
            home-pages
            feed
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
                                 '()))))
            (static-directory "site/static/css" "css")
            (static-directory "site/static/js" "js")))
