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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set CategoryView.__index CategoryView)
(set CategoryView.className "CategoryView")
(set CategoryView.javaClassName "org.allbinary.business.category.CategoryView")
(set CategoryView.java_implements " DomNodeInterface ")
(do
  (set CategoryView.java_interfaces (fn []
      [DomNodeInterface])))
(fn CategoryView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.categoryInterface_pCategoryView nil)
    (do
      (set self.categoryInterface_pCategoryView nil))))
(fn CategoryView._jinit [self categoryInterface]
  (CategoryView._init_fields self)
  (set self.categoryInterface_pCategoryView categoryInterface)
  self)
(fn CategoryView.new [...]
  (var self (setmetatable {} CategoryView))
  (CategoryView._jinit self ...)
  self)
(fn CategoryView.getCategoryInterface [self]
  self.categoryInterface_pCategoryView)
(fn CategoryView.toXmlNode [self document]
  (var node (document:createElement (. (CategoryData.getInstance) "NAME")))
  (var childCategoryVector (self.categoryInterface_pCategoryView:getChildNodes))
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
    (do
      (self.logUtil:putF (.. "Number Of Children: " ((. (require "allbinary_java") "to_string") (childCategoryVector:size))) self "toXmlNode")))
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
        (var isImpl (InterfaceUtil.viewAll ((. (require "allbinary_java") "get_class") anyType) (. (CommonSeps.getInstance) "NEW_LINE")))
        (error ((. (require "java.lang.Exception") "new") (.. "CategoryView found unknown object.\n" (.. "Show Testing:" ((. (require "allbinary_java") "to_string") isImpl)))) 0)))
    (var childCategoryNode (: (CategoryPropertiesView.new categoryPropertiesInterface) "toXmlNode" document))
    (node:appendChild childCategoryNode))
  node)
CategoryView

