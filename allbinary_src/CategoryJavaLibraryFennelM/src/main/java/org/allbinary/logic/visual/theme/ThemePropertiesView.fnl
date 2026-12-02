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
;; package org.allbinary.logic.visual.theme
(var ThemePropertiesView {})
(tset package.loaded "org.allbinary.logic.visual.theme.ThemePropertiesView" ThemePropertiesView)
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
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var ThemeData (java_lazy "org.allbinary.logic.visual.theme.ThemeData"))
(var ThemeInterface (java_lazy "org.allbinary.logic.visual.theme.ThemeInterface"))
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
(set ThemePropertiesView.__index ThemePropertiesView)
(set ThemePropertiesView.className "ThemePropertiesView")
(set ThemePropertiesView.javaClassName "org.allbinary.logic.visual.theme.ThemePropertiesView")
(set ThemePropertiesView.java_implements " DomNodeInterface ")
(do
  (set ThemePropertiesView.java_interfaces (fn []
      [DomNodeInterface])))
(fn ThemePropertiesView._init_fields [self]
  (if (= self.themeInterface nil)
    (do
      (set self.themeInterface nil))))
(fn ThemePropertiesView._jinit [self themeInterface]
  (ThemePropertiesView._init_fields self)
  (set self.themeInterface themeInterface)
  self)
(fn ThemePropertiesView.new [...]
  (var self (setmetatable {} ThemePropertiesView))
  (ThemePropertiesView._jinit self ...)
  self)
(fn ThemePropertiesView.toXmlNode [self document]
  (var node (ModDomHelper.createNameValueNodes document (. (ThemeData.getInstance) "NAME") (self.themeInterface:toHashMap)))
  node)
ThemePropertiesView

