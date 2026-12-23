;;; -*- coding: utf-8 -*-
;;; Simplified Chinese text of the website: pairs of the English text that
;;; site/haunt.scm passes to translate or translate-nodes and its
;;; translation.  Text without a pair stays in English.  Each ~a stands for
;;; what the English text puts there, in the same order, and each {name}
;;; in a message of the search page for the value that
;;; site/wasm/src/search.rs puts there.  A pair whose English text is a
;;; list of the text and a context, as in ("Source" "code"), translates
;;; the text in that context only: instrument and style for the names of
;;; the catalog, counted for the noun after a number of results, and code
;;; for the heading of the column of the source code on the page of the
;;; licenses of the scripts.

(;; Header and footer of every page
 ("Theme" . "主题")
 ("Light theme" . "浅色主题")
 ("Dark theme" . "深色主题")
 ("Language" . "语言")
 ("Main" . "主要")
 ("Composers" . "作曲家")
 ("Instruments" . "乐器")
 ("Styles" . "风格")
 ("Collections" . "曲集")
 ("Typesetters" . "制谱者")
 ("Latest" . "最新收录")
 ("Search" . "搜索")
 ("Manual" . "手册")
 ("Latest additions" . "最新收录")
 ("Copyright" . "版权所有")
 ("All pieces may be freely performed, modified, and redistributed, in \
their original or a modified form, under the terms of their licenses."
  . "所有乐曲均可按各自许可证的条款，以原样或修改后的形式自由演奏、修改和再分发。")
 ("JavaScript license information" . "JavaScript 许可证信息")

 ;; Home page
 ("Free sheet music" . "自由乐谱")
 ("The Mutopia Project offers ~a pieces of sheet music based on editions in \
the public domain, typeset with LilyPond by volunteers.  Every piece is free \
to download, print, copy, perform, and modify."
  . "Mutopia Project 收录了 ~a 首乐曲的乐谱，均以公有领域的版本为底本，由志愿者用 LilyPond 排版。每首乐曲都可以自由下载、打印、复制、演奏和修改。")
 ("Search the archive" . "搜索曲库")
 ("More additions" . "查看更多")

 ;; Page of a piece
 ("First system of ~a" . "~a 的第一行乐谱")
 ("Download" . "下载")
 ("PDF, A4" . "PDF（A4）")
 ("PDF, US letter" . "PDF（US Letter）")
 ("LilyPond source" . "LilyPond 源文件")
 ("raw" . "纯文本")
 ("Play" . "播放")
 ("Pause" . "暂停")
 ("Loading the sounds" . "正在加载音色")
 ("Position" . "播放进度")
 ("Tempo" . "速度")
 (" (~a)" . "（~a）")
 ("Details" . "详细信息")
 ("Opus" . "作品号")
 ("Lyricist" . "作词")
 ("Arranger" . "改编")
 ("Instrument" . "乐器")
 ("Style" . "风格")
 ("Date of composition" . "创作时间")
 ("Source" . "底本")
 ("License" . "许可证")
 ("Public domain (CC0 1.0)" . "公有领域（CC0 1.0）")
 ("Creative Commons Attribution 4.0" . "知识共享署名 4.0")
 ("Creative Commons Attribution-ShareAlike 4.0" . "知识共享署名-相同方式共享 4.0")
 ("Typeset by" . "制谱者")
 ("Last updated" . "最后更新")
 ("Mutopia ID" . "Mutopia 编号")
 ("~a, converted from ~a" . "~a（从 ~a 转换而来）")
 ("Collection" . "曲集")
 ("More information" . "更多信息")

 ;; Page of a collection
 ("Book" . "合订本")
 ("Pieces" . "乐曲")

 ;; Search page
 ("Search for" . "关键词")
 ("Search in: " . "搜索范围：")
 (("piece" "counted") . "首乐曲")
 (("pieces" "counted") . "首乐曲")
 (("composer" "counted") . "位作曲家")
 (("composers" "counted") . "位作曲家")
 (("instrument" "counted") . "种乐器")
 (("instruments" "counted") . "种乐器")
 (("style" "counted") . "种风格")
 (("styles" "counted") . "种风格")
 (("collection" "counted") . "个曲集")
 (("collections" "counted") . "个曲集")
 (("typesetter" "counted") . "位制谱者")
 (("typesetters" "counted") . "位制谱者")
 ("Filters" . "筛选")
 ("Clear filters" . "清除筛选")
 ("{label} ({count})" . "{label}（{count}）")
 ("Composer" . "作曲家")
 ("Typesetter" . "制谱者")
 ("Any" . "不限")
 ("The search index is missing." . "找不到搜索索引。")
 ("Type words from the title, composer, instrument, style, or typesetter of \
a piece, or choose a filter."
  . "输入乐曲标题、作曲家、乐器、风格或制谱者的关键词，或选择筛选条件。")
 ("Type a name to search the {category}." . "输入名称来搜索{category}。")
 ("No {category} found." . "没有找到匹配的{category}。")
 ("{count} {noun} found." . "找到 {count} {noun}。")
 ("{count} {noun} found, showing {first} to {last}."
  . "找到 {count} {noun}，显示第 {first} 至 {last} 项。")
 ("Pages" . "分页")
 ("Previous" . "上一页")
 ("Next" . "下一页")
 ("Page {page} of {pages}" . "第 {page} 页，共 {pages} 页")
 ("The search needs JavaScript.  The pages of the ~a, ~a, ~a, ~a, and ~a \
list every piece."
  . "搜索功能需要 JavaScript。~a、~a、~a、~a和~a页面列出了所有乐曲。")
 ("pieces" . "乐曲")
 ("composers" . "作曲家")
 ("instruments" . "乐器")
 ("styles" . "风格")
 ("collections" . "曲集")
 ("typesetters" . "制谱者")

 ;; Page of the licenses of the scripts
 ("Each script that the pages run, with its license and its source."
  . "本站页面运行的所有脚本及其许可证和源代码。")
 ("Script" . "脚本")
 (("Source" "code") . "源代码")

 ;; Instruments of catalog/instruments.scm
 (("Piano" "instrument") . "钢琴")
 (("Harpsichord" "instrument") . "羽管键琴")
 (("Clavichord" "instrument") . "击弦古钢琴")
 (("Keyboard" "instrument") . "键盘乐器")
 (("Organ" "instrument") . "管风琴")
 (("Harmonium" "instrument") . "簧风琴")
 (("Accordion" "instrument") . "手风琴")
 (("Guitar" "instrument") . "吉他")
 (("Lute" "instrument") . "鲁特琴")
 (("Mandolin" "instrument") . "曼陀林")
 (("Harp" "instrument") . "竖琴")
 (("Koto" "instrument") . "日本筝")
 (("Shamisen" "instrument") . "三味线")
 (("Violin" "instrument") . "小提琴")
 (("Viola" "instrument") . "中提琴")
 (("Viol" "instrument") . "维奥尔琴")
 (("Cello" "instrument") . "大提琴")
 (("Double Bass" "instrument") . "低音提琴")
 (("Flute" "instrument") . "长笛")
 (("Recorder" "instrument") . "竖笛")
 (("Shakuhachi" "instrument") . "尺八")
 (("Cornett" "instrument") . "木管号")
 (("Oboe" "instrument") . "双簧管")
 (("Clarinet" "instrument") . "单簧管")
 (("Bassoon" "instrument") . "大管")
 (("Saxophone" "instrument") . "萨克斯管")
 (("Horn" "instrument") . "圆号")
 (("Trumpet" "instrument") . "小号")
 (("Trombone" "instrument") . "长号")
 (("Tuba" "instrument") . "大号")
 (("Bagpipe" "instrument") . "风笛")
 (("Timpani" "instrument") . "定音鼓")
 (("Percussion" "instrument") . "打击乐器")
 (("Voice" "instrument") . "人声")
 (("Basso Continuo" "instrument") . "通奏低音")
 (("String Ensemble" "instrument") . "弦乐重奏/合奏")
 (("Brass Ensemble" "instrument") . "铜管重奏/合奏")
 (("Wind Ensemble" "instrument") . "管乐重奏/合奏")
 (("Orchestra" "instrument") . "管弦乐队")

 ;; Styles of catalog/styles.scm
 (("Renaissance" "style") . "文艺复兴")
 (("Baroque" "style") . "巴洛克")
 (("Classical" "style") . "古典主义")
 (("Romantic" "style") . "浪漫主义")
 (("Modern" "style") . "现代")
 (("Folk" "style") . "民间音乐")
 (("Hymn" "style") . "赞美诗")
 (("Gospel" "style") . "福音音乐")
 (("Song" "style") . "歌曲")
 (("March" "style") . "进行曲")
 (("Jazz" "style") . "爵士乐")
 (("Popular / Dance" "style") . "流行/舞曲")
 (("Technique" "style") . "技巧练习"))
