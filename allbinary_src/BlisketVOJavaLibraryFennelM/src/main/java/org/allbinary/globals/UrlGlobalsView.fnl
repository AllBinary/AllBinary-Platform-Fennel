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
;; package org.allbinary.globals
(var UrlGlobalsView {})
(tset package.loaded "org.allbinary.globals.UrlGlobalsView" UrlGlobalsView)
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
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var UrlGlobalsData (java_lazy "org.allbinary.globals.UrlGlobalsData"))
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
(set UrlGlobalsView.__index UrlGlobalsView)
(set UrlGlobalsView.className "UrlGlobalsView")
(set UrlGlobalsView.javaClassName "org.allbinary.globals.UrlGlobalsView")
(set UrlGlobalsView.java_implements " DomNodeInterface ")
(do
  (set UrlGlobalsView.java_interfaces (fn []
      [DomNodeInterface])))
(fn UrlGlobalsView._jinit [self]
  self)
(fn UrlGlobalsView.new [...]
  (var self (setmetatable {} UrlGlobalsView))
  (UrlGlobalsView._jinit self ...)
  self)
(fn UrlGlobalsView.toXmlNode [self document]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put UrlGlobalsData.WEBAPPPATH (URLGLOBALS.getWebappPath))
  (var node (ModDomHelper.createNameValueNodes document UrlGlobalsData.NAME hashMap))
  node)
UrlGlobalsView

