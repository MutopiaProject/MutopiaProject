;;; Website of the Mutopia Project, which Haunt builds from the catalog that
;;; make writes.  site/site.mk runs it as
;;;
;;;   haunt build --config=site/haunt.scm
;;;
;;; with these environment variables:
;;;
;;;   CATALOG    catalog of the pieces, as JSON
;;;   OUT        directory to write the site into
;;;   SITE_URL   address of the site, for the feed
;;;   SITE_PATH  path of the site under its host, ending with a slash
;;;   FTP_URL    prefix of the links to the files of the pieces

(use-modules (haunt artifact)
             (haunt builder assets)
             (haunt html)
             (haunt site)
             (ice-9 format)
             (json)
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

;; Catalog, in which JSON objects are association lists with string keys
;; and arrays are vectors
(define catalog
  (call-with-input-file (env "CATALOG" "build/catalog.json") json->scm))

;; Value of KEY in a JSON object, or DEFAULT when it is missing or null
(define* (ref object key #:optional (default #f))
  (let ((value (assoc-ref object key)))
    (if (or (not value) (eq? value 'null)) default value)))

(define pieces (vector->list (ref catalog "pieces" #())))
(define composers (ref catalog "composers" '()))
(define collections (vector->list (ref catalog "collections" #())))

;;; Addresses

;; Path under the site of the parts joined with slashes
(define (url . parts)
  (string-append site-path (string-join parts "/")))

(define (slugify text)
  (string-trim-both
   (string-map (lambda (c)
                 (if (or (char-alphabetic? c) (char-numeric? c))
                     (char-downcase c)
                     #\-))
               text)
   #\-))

(define (piece-url piece) (url "piece" (ref piece "path") ""))
(define (composer-url key) (url "composer" key ""))
(define (instrument-url name) (url "instrument" (slugify name) ""))
(define (style-url name) (url "style" (slugify name) ""))
(define (collection-url key) (url "collection" key ""))

(define (file-url piece kind)
  (string-append ftp-url "/" (ref piece "path") "/" (ref (ref piece "files") kind)))

;;; Layout

(define (layout title body)
  `((doctype "html")
    (html (@ (lang "en"))
          (head (meta (@ (charset "utf-8")))
                (meta (@ (name "viewport")
                         (content "width=device-width, initial-scale=1")))
                (title ,title " | Mutopia Project")
                (link (@ (rel "stylesheet") (href ,(url "css/mutopia.css"))))
                (link (@ (rel "alternate") (type "application/atom+xml")
                         (title "Latest additions") (href ,(url "feed.xml")))))
          (body
           (header (@ (class "site"))
                   (a (@ (class "brand") (href ,site-path)) "Mutopia Project")
                   (nav (@ (aria-label "Main"))
                        (a (@ (href ,(url "composer/"))) "Composers")
                        (a (@ (href ,(url "instrument/"))) "Instruments")
                        (a (@ (href ,(url "style/"))) "Styles")
                        (a (@ (href ,(url "collection/"))) "Collections")
                        (a (@ (href ,(url "latest/"))) "Latest")
                        (a (@ (href ,(url "search/"))) "Search")
                        (a (@ (href ,(url "manual/"))) "Manual")))
           (main ,@body)
           (footer (@ (class "site"))
                   (p "Sheet music from the Mutopia Project, typeset with "
                      (a (@ (href "https://lilypond.org/")) "LilyPond")
                      " by volunteers.  Free to download, with the freedom "
                      "to distribute, modify, and perform."))))))

(define (page file-name title body)
  (serialized-artifact file-name (layout title body) sxml->html))

;;; Pieces

(define (composer-name key)
  (or (assoc-ref composers key) key))

(define (size-text bytes)
  (if (< bytes 1000000)
      (format #f "~d kB" (max 1 (round (/ bytes 1000))))
      (format #f "~,1f MB" (/ bytes 1000000.0))))

(define download-labels
  '(("a4" . "PDF, A4")
    ("letter" . "PDF, US letter")
    ("midi" . "MIDI")
    ("source" . "LilyPond source")))

(define license-names
  '(("CC0-1.0" . "Public domain (CC0 1.0)")
    ("CC-BY-4.0" . "Creative Commons Attribution 4.0")
    ("CC-BY-SA-4.0" . "Creative Commons Attribution-ShareAlike 4.0")))

(define (license-name id)
  (or (assoc-ref license-names id) id))

(define (piece-link piece)
  `(li (a (@ (href ,(piece-url piece))) ,(ref piece "title"))
       ,@(let ((opus (ref piece "opus"))) (if opus `(", " ,opus) '()))
       (span (@ (class "meta"))
             " " ,(composer-name (ref piece "composer"))
             ", " ,(ref piece "instrument" ""))))

(define (detail label value)
  (if (and value (not (equal? value "")))
      `((dt ,label) (dd ,value))
      '()))

(define (piece-page piece)
  (let* ((title (ref piece "title" (ref piece "name")))
         (files (ref piece "files" '()))
         (sizes (ref piece "sizes" '()))
         (lilypond (ref piece "lilypond" '())))
    (page (string-append "piece/" (ref piece "path") "/index.html") title
          `((article
             (@ (data-pagefind-body ""))
             (h1 (@ (data-pagefind-meta "title")) ,title)
             ,@(let ((subtitle (ref piece "subtitle")))
                 (if subtitle `((p (@ (class "subtitle")) ,subtitle)) '()))
             (p (@ (class "by"))
                (a (@ (href ,(composer-url (ref piece "composer")))
                      (data-pagefind-filter "composer"))
                   ,(composer-name (ref piece "composer"))))
             ,@(if (assoc-ref files "preview")
                   `((img (@ (class "preview") (src ,(file-url piece "preview"))
                             (alt ,(string-append "First system of " title)))))
                   '())
             (h2 "Download")
             (ul (@ (class "downloads"))
                 ,@(filter-map
                    (lambda (kind)
                      (and (assoc-ref files (car kind))
                           `(li (a (@ (href ,(file-url piece (car kind)))) ,(cdr kind))
                                (span (@ (class "meta"))
                                      " " ,(ref (ref piece "files") (car kind))
                                      ", " ,(size-text (assoc-ref sizes (car kind)))))))
                    download-labels))
             (h2 "Details")
             (dl ,@(detail "Opus" (ref piece "opus"))
                 ,@(detail "Lyricist" (ref piece "lyricist"))
                 ,@(detail "Arranger" (ref piece "arranger"))
                 (dt "Instrument")
                 (dd ,@(append-map
                        (lambda (name)
                          `((a (@ (href ,(instrument-url name))
                                  (data-pagefind-filter "instrument"))
                               ,name)
                            " "))
                        (vector->list (ref piece "instruments" #()))))
                 ,@(let ((style (ref piece "style")))
                     (if style
                         `((dt "Style")
                           (dd (a (@ (href ,(style-url style))
                                     (data-pagefind-filter "style"))
                                  ,style)))
                         '()))
                 ,@(detail "Date of composition" (ref piece "date"))
                 ,@(detail "Source" (ref piece "source"))
                 ,@(detail "License" (license-name (ref piece "license" "")))
                 ,@(detail "Typeset by" (ref piece "maintainer"))
                 ,@(detail "Published" (ref piece "published"))
                 ,@(detail "Mutopia ID" (and (ref piece "id")
                                             (number->string (ref piece "id"))))
                 ,@(detail "LilyPond"
                           (string-append
                            (ref lilypond "engraved" "")
                            (if (ref lilypond "converted")
                                (string-append ", converted from "
                                               (ref lilypond "declared" ""))
                                "")))
                 ,@(let ((keys (vector->list (ref piece "collections" #()))))
                     (if (null? keys)
                         '()
                         `((dt "Collection")
                           (dd ,@(map (lambda (key)
                                        `(a (@ (href ,(collection-url key)))
                                            ,(collection-title key)))
                                      keys)))))
                 ,@(detail "More information" (ref piece "moreInfo"))))))))

(define (piece-pages site posts)
  (map piece-page pieces))

;;; Indexes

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

;; Builder of an index of the groups and of one page per group
(define (index-pages dir heading groups label group-url)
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
                       `((h1 ,(label (car group)))
                         (ul (@ (class "pieces")) ,@(map piece-link (cdr group))))))
               groups))))

(define (collection-title key)
  (or (any (lambda (c) (and (equal? (ref c "key") key) (ref c "title")))
           collections)
      key))

(define (newest n)
  (let ((dated (filter (cut ref <> "id") pieces)))
    (take (sort dated (lambda (a b) (> (ref a "id") (ref b "id"))))
          (min n (length dated)))))

(define (home-pages site posts)
  (list
   (page "index.html" "Free sheet music"
         `((h1 "Free sheet music")
           (p "The Mutopia Project offers " ,(number->string (length pieces))
              " pieces of sheet music based on editions in the public domain, "
              "typeset with LilyPond by volunteers.  Every piece is free to "
              "download, print, copy, perform, and modify.")
           (form (@ (action ,(url "search/")) (role "search"))
                 (label (@ (for "q")) "Search the archive ")
                 (input (@ (id "q") (name "q") (type "search")))
                 (button "Search"))
           (h2 "Latest additions")
           (ul (@ (class "pieces")) ,@(map piece-link (newest 10)))
           (p (a (@ (href ,(url "latest/"))) "More additions"))))
   (page "latest/index.html" "Latest additions"
         `((h1 "Latest additions")
           (ul (@ (class "pieces")) ,@(map piece-link (newest 50)))))
   (page "search/index.html" "Search"
         `((h1 "Search")
           (link (@ (rel "stylesheet") (href ,(url "pagefind/pagefind-ui.css"))))
           (div (@ (id "search")))
           (script (@ (src ,(url "pagefind/pagefind-ui.js"))) "")
           (script (@ (src ,(url "js/search.js"))) "")))))

;;; Feed

(define (feed site posts)
  (define (absolute path) (string-append site-url path))
  (define (entry piece)
    `(entry (title ,(ref piece "title"))
            (id ,(absolute (piece-url piece)))
            (link (@ (href ,(absolute (piece-url piece)))))
            (updated ,(string-append (ref piece "published") "T00:00:00Z"))
            (author (name ,(ref piece "maintainer" "Mutopia Project")))
            (summary ,(string-append (ref piece "title") " by "
                                     (composer-name (ref piece "composer"))
                                     ", for " (ref piece "instrument" "")))))
  (let ((latest (filter (cut ref <> "published") (newest 25))))
    (list (serialized-artifact
           "feed.xml"
           `(*TOP* (*PI* xml "version=\"1.0\" encoding=\"utf-8\"")
                   (feed (@ (xmlns "http://www.w3.org/2005/Atom"))
                         (title "Mutopia Project: latest additions")
                         (id ,(absolute site-path))
                         (link (@ (rel "self") (href ,(absolute (url "feed.xml")))))
                         (link (@ (href ,(absolute site-path))))
                         (updated ,(if (null? latest)
                                       "1970-01-01T00:00:00Z"
                                       (string-append (ref (car latest) "published")
                                                      "T00:00:00Z")))
                         ,@(map entry latest)))
           (lambda (sxml port) (sxml->xml sxml port))))))

;;; Site

(site #:title "Mutopia Project"
      #:domain (env "SITE_DOMAIN" "www.mutopiaproject.org")
      #:build-directory (env "OUT" "build/site")
      #:posts-directory "site/posts"
      #:readers '()
      #:builders
      (list piece-pages
            home-pages
            feed
            (index-pages "composer" "Composers"
                         (group-by (lambda (p) (list (ref p "composer"))))
                         composer-name composer-url)
            (index-pages "instrument" "Instruments"
                         (group-by (lambda (p) (vector->list (ref p "instruments" #()))))
                         identity instrument-url)
            (index-pages "style" "Styles"
                         (group-by (lambda (p) (let ((s (ref p "style"))) (if s (list s) '()))))
                         identity style-url)
            (index-pages "collection" "Collections"
                         (group-by (lambda (p) (vector->list (ref p "collections" #()))))
                         collection-title collection-url)
            (static-directory "site/static/css" "css")
            (static-directory "site/static/js" "js")))
