;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.logic.visual.dhtml.html
(var HtmlTags {})
(tset package.loaded "org.allbinary.logic.visual.dhtml.html.HtmlTags" HtmlTags)
(require "java.lang.String")
(fn java_lazy [name]
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var HtmlTag (java_lazy "org.allbinary.logic.visual.dhtml.html.HtmlTag"))
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set HtmlTags.__index HtmlTags)
(set HtmlTags.className "HtmlTags")
(set HtmlTags.javaClassName "org.allbinary.logic.visual.dhtml.html.HtmlTags")
(fn HtmlTags._init_fields [self]
  (if (= self.htmlTagVector nil)
    (do
      (set self.htmlTagVector nil))))
(fn HtmlTags._jinit [self]
  (HtmlTags._init_fields self)
  (set self.htmlTagVector (BasicArrayListD.new))
  self)
(fn HtmlTags.new [...]
  (var self (setmetatable {} HtmlTags))
  (HtmlTags._jinit self ...)
  self)
(fn HtmlTags.get [self index]
  (self.htmlTagVector:get index))
(fn HtmlTags.add [self htmlTag]
  (self.htmlTagVector:add htmlTag)
  (values))
(fn HtmlTags.size [self]
  (self.htmlTagVector:size))
HtmlTags

