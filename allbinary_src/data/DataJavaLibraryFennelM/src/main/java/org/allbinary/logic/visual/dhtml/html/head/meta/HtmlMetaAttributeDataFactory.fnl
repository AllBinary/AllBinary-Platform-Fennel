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
;; package org.allbinary.logic.visual.dhtml.html.head.meta
(var HtmlMetaAttributeDataFactory {})
(tset package.loaded "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeDataFactory" HtmlMetaAttributeDataFactory)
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
(var HtmlMetaAttributeData (java_lazy "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeData"))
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
(set HtmlMetaAttributeDataFactory.__index HtmlMetaAttributeDataFactory)
(set HtmlMetaAttributeDataFactory.className "HtmlMetaAttributeDataFactory")
(set HtmlMetaAttributeDataFactory.javaClassName "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeDataFactory")
(fn HtmlMetaAttributeDataFactory._init_fields [self]
  (set self.NAME (HtmlMetaAttributeData.new 0 "HTMLMETA_ATTRIBUTE_NAME"))
  (set self.HTTP_EQUIV (HtmlMetaAttributeData.new 1 "HTMLMETA_ATTRIBUTE_HTTPEQUIV"))
  (set self.CONTENT (HtmlMetaAttributeData.new 2 "HTMLMETA_ATTRIBUTE_CONTENT")))
(fn HtmlMetaAttributeDataFactory.getInstance []
  HtmlMetaAttributeDataFactory.instance_f)
(fn HtmlMetaAttributeDataFactory._jinit [self]
  (HtmlMetaAttributeDataFactory._init_fields self)
  self)
(fn HtmlMetaAttributeDataFactory.new [...]
  (var self (setmetatable {} HtmlMetaAttributeDataFactory))
  (HtmlMetaAttributeDataFactory._jinit self ...)
  self)
(set HtmlMetaAttributeDataFactory.instance_f (HtmlMetaAttributeDataFactory.new))
HtmlMetaAttributeDataFactory

