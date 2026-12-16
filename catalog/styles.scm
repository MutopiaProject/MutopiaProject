;;; -*- coding: utf-8 -*-
;;; Styles of the archive, one style form each, as schema.scm defines it:
;;; the periods in their order, then the kinds of music.  A piece takes
;;; every style whose name or spelling its style field holds, so that a
;;; field may give more than one, as in Romantic, Hymn.

(style Renaissance "Renaissance")
(style Baroque "Baroque")
(style Classical "Classical")
(style Romantic "Romantic" #:spellings '("Romanticism"))
(style Modern "Modern")

(style Folk "Folk")
(style Hymn "Hymn")
(style Gospel "Gospel")
(style Song "Song")
(style March "March")
(style Jazz "Jazz")
(style PopularDance "Popular / Dance")
(style Technique "Technique")
