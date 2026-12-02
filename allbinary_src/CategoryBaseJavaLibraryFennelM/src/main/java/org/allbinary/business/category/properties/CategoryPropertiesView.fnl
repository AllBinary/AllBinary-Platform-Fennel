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
;; package org.allbinary.business.category.properties
(var CategoryPropertiesView {})
(tset package.loaded "org.allbinary.business.category.properties.CategoryPropertiesView" CategoryPropertiesView)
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
(var CategoryData (java_lazy "org.allbinary.business.category.CategoryData"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Element (java_lazy "org.w3c.dom.Element"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var CategoryPropertiesInterface (java_lazy "org.allbinary.business.category.properties.CategoryPropertiesInterface"))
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
(set CategoryPropertiesView.__index CategoryPropertiesView)
(set CategoryPropertiesView.className "CategoryPropertiesView")
(set CategoryPropertiesView.javaClassName "org.allbinary.business.category.properties.CategoryPropertiesView")
(set CategoryPropertiesView.java_implements " DomNodeInterface ")
(do
  (set CategoryPropertiesView.java_interfaces (fn []
      [DomNodeInterface])))
(fn CategoryPropertiesView._init_fields [self]
  (if (= self.categoryPropertiesInterface nil)
    (do
      (set self.categoryPropertiesInterface nil))))
(fn CategoryPropertiesView._jinit [self categoryPropertiesInterface]
  (CategoryPropertiesView._init_fields self)
  (set self.categoryPropertiesInterface categoryPropertiesInterface)
  self)
(fn CategoryPropertiesView.new [...]
  (var self (setmetatable {} CategoryPropertiesView))
  (CategoryPropertiesView._jinit self ...)
  self)
(fn CategoryPropertiesView.toXmlNode [self document]
  (var categoryNode (document:createElement (. (CategoryData.getInstance) "NAME")))
  (var newCategoryNode categoryNode)
  (newCategoryNode:setAttribute (. (CategoryData.getInstance) "LABEL") (self.categoryPropertiesInterface:getValue))
  categoryNode)
CategoryPropertiesView

