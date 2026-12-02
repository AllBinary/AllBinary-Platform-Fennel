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
;; package org.allbinary.business.category
(var CategoryView {})
(tset package.loaded "org.allbinary.business.category.CategoryView" CategoryView)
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
(var CategoryPropertiesInterface (java_lazy "org.allbinary.business.category.properties.CategoryPropertiesInterface"))
(var CategoryPropertiesView (java_lazy "org.allbinary.business.category.properties.CategoryPropertiesView"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var InterfaceUtil (java_lazy "org.allbinary.logic.java.anyType.InterfaceUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var CategoryData (java_lazy "org.allbinary.business.category.CategoryData"))
(var CategoryInterface (java_lazy "org.allbinary.business.category.CategoryInterface"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set CategoryView.__index CategoryView)
(set CategoryView.className "CategoryView")
(set CategoryView.javaClassName "org.allbinary.business.category.CategoryView")
(set CategoryView.java_implements " DomNodeInterface ")
(do
  (set CategoryView.java_interfaces (fn []
      [DomNodeInterface])))
(fn CategoryView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.categoryInterface nil)
    (do
      (set self.categoryInterface nil))))
(fn CategoryView._jinit [self categoryInterface]
  (CategoryView._init_fields self)
  (set self.categoryInterface categoryInterface)
  self)
(fn CategoryView.new [...]
  (var self (setmetatable {} CategoryView))
  (CategoryView._jinit self ...)
  self)
(fn CategoryView.getCategoryInterface [self]
  self.categoryInterface)
(fn CategoryView.toXmlNode [self document]
  (var node (document:createElement (. (CategoryData.getInstance) "NAME")))
  (var childCategoryVector (self.categoryInterface:getChildNodes))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Number Of Children: ") ((. (require "allbinary_java") "to_string") (childCategoryVector:size))) self "toXmlNode")))
  (var size (childCategoryVector:size))
  (for [i 0 (- size 1)]
    (var anyType (childCategoryVector:get i))
    (var categoryPropertiesInterface nil)
    (if (InterfaceUtil.isImplemented "CategoryPropertiesInterface" anyType)
      (do
        (set categoryPropertiesInterface anyType)) (InterfaceUtil.isImplemented "CategoryInterface" anyType)
      (do
        (var categoryInterface anyType)
        (set categoryPropertiesInterface (categoryInterface:getProperties)))
      (do
        (var isImpl (InterfaceUtil.viewAll (getmetatable anyType) (. (CommonSeps.getInstance) "NEW_LINE")))
        (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "CategoryView found unknown object.\n") ((. (require "allbinary_java") "to_string") "Show Testing:"))) ((. (require "allbinary_java") "to_string") isImpl))) 0)))
    (var childCategoryNode (: (CategoryPropertiesView.new categoryPropertiesInterface) "toXmlNode" document))
    (node:appendChild childCategoryNode))
  node)
CategoryView

