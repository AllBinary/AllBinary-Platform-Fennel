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
(var HtmlTag {})
(tset package.loaded "org.allbinary.logic.visual.dhtml.html.HtmlTag" HtmlTag)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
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
(set HtmlTag.__index HtmlTag)
(set HtmlTag.className "HtmlTag")
(set HtmlTag.javaClassName "org.allbinary.logic.visual.dhtml.html.HtmlTag")
(fn HtmlTag._init_fields [self]
  (if (= self.otherAttributes nil)
    (do
      (set self.otherAttributes nil))))
(fn HtmlTag._jinit [self]
  (HtmlTag._init_fields self)
  (set self.otherAttributes (: (StdUtil.getInstance) "createHashMap"))
  self)
(fn HtmlTag.new [...]
  (var self (setmetatable {} HtmlTag))
  (HtmlTag._jinit self ...)
  self)
(fn HtmlTag.addAttribute [self key value]
  (self.otherAttributes:put key value)
  (values))
HtmlTag

