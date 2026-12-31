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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var CategoryProperties {})
(tset package.loaded "org.allbinary.business.category.properties.CategoryProperties" CategoryProperties)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var CategoryData (java_lazy "org.allbinary.business.category.CategoryData"))
(var CategoryInterface (java_lazy "org.allbinary.business.category.CategoryInterface"))
(var CategoryUtil (java_lazy "org.allbinary.business.category.CategoryUtil"))
(var CategoryHierarchyInterface (java_lazy "org.allbinary.business.category.hierarchy.CategoryHierarchyInterface"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbSqlData (java_lazy "org.allbinary.logic.communication.sql.AbSqlData"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var CategoryPropertiesInterface (require "org.allbinary.business.category.properties.CategoryPropertiesInterface"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_13 jf_val_13
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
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
(set CategoryProperties.__index CategoryProperties)
(set CategoryProperties.className "CategoryProperties")
(set CategoryProperties.javaClassName "org.allbinary.business.category.properties.CategoryProperties")
(set CategoryProperties.java_implements " CategoryPropertiesInterface ")
(do
  (set CategoryProperties.java_interfaces (fn []
      [CategoryPropertiesInterface])))
(fn CategoryProperties._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.category_pCategoryProperties nil)
    (do
      (set self.category_pCategoryProperties nil))))
(fn CategoryProperties._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (CategoryProperties._new1 self ...))
    (do
      (error (.. "No constructor of CategoryProperties takes " (.. count " arguments")))
      (values))))
(fn CategoryProperties.new [...]
  (var self (setmetatable {} CategoryProperties))
  (CategoryProperties._jinit self ...)
  self)
(fn CategoryProperties._new1 [self ...]
  (var java_a1 ...)
  (if (and true (or (= java_a1 nil) (= (type java_a1) "string")))
    (do
      (CategoryProperties._new1_1 self ...))
    (do
      (if (and true (or (= java_a1 nil) (java_is java_a1 "Node")))
        (do
          (CategoryProperties._new1_2 self ...))
        (do
          (CategoryProperties._new1_3 self ...))))))
(fn CategoryProperties._new1_1 [self name]
  (CategoryProperties._init_fields self)
  (set self.category_pCategoryProperties name)
  self)
(fn CategoryProperties._new1_2 [self node]
  (CategoryProperties._init_fields self)
  (set self.category_pCategoryProperties (CategoryUtil.getNameFromNode node))
  self)
(fn CategoryProperties._new1_3 [self categoryPropertiesHashMap]
  (CategoryProperties._init_fields self)
  (set self.category_pCategoryProperties ((. (require "allbinary_java") "new_string") (categoryPropertiesHashMap:get (. (CategoryData.getInstance) "NAME"))))
  self)
(fn CategoryProperties.isRealRoot [self]
  false)
(fn CategoryProperties.isRoot [self]
  false)
(fn CategoryProperties.getKey [self]
  (self:getValue))
(fn CategoryProperties.getValue [self]
  self.category_pCategoryProperties)
(fn CategoryProperties.getPath [self categoryHierarchyInterface]
  (var abPathData (AbPathData.getInstance))
  (var pathStringBuffer (StringMaker.new))
  (var list_jf (BasicArrayListD.new))
  (var nextParentCategoryInterface (categoryHierarchyInterface:getParent))
  (if (not (rawequal self (nextParentCategoryInterface:getProperties)))
    (do
      (var depthIndex 0)
      (var jf_brk_40 false)
      (while (and (not jf_brk_40) (not (rawequal nextParentCategoryInterface nil)))
        (if (: (nextParentCategoryInterface:getProperties) "isRealRoot")
          (do
            (set jf_brk_40 true)))
        (when (not jf_brk_40)
          (if (: (nextParentCategoryInterface:getProperties) "isRoot")
            (do
              (list_jf:addAt 0 ((. (require "allbinary_java") "to_string") (nextParentCategoryInterface:getPath))))
            (do
              (pathStringBuffer:delete 0 (: pathStringBuffer "length"))
              (list_jf:addAt 0 ((. (require "allbinary_java") "to_string") (: (pathStringBuffer:append abPathData.SEPARATOR) "append" (: (nextParentCategoryInterface:getProperties) "getValue"))))))
          (if (rawequal nextParentCategoryInterface (: (nextParentCategoryInterface:getHierarchy) "getParent"))
            (do
              (set jf_brk_40 true)))
          (when (not jf_brk_40)
            (set nextParentCategoryInterface (: (nextParentCategoryInterface:getHierarchy) "getParent"))
            (set depthIndex (- (band (+ (+ depthIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
            (if (> depthIndex CategoryProperties.MAXDEPTH)
              (do
                (error ((. (require "java.lang.Exception") "new") "Probably Major Error") 0))))))))
  (pathStringBuffer:delete 0 (: pathStringBuffer "length"))
  (: (pathStringBuffer:append abPathData.SEPARATOR) "append" (self:getValue))
  (var size (list_jf:size))
  (for [index 0 (- size 1)]
    (pathStringBuffer:append (list_jf:get index)))
  (pathStringBuffer:append abPathData.SEPARATOR)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
    (do
      (self.logUtil:putF (.. "path = " ((. (require "allbinary_java") "to_string") ((. (require "allbinary_java") "to_string") pathStringBuffer))) self "getPath")))
  (AbPath.new ((. (require "allbinary_java") "to_string") pathStringBuffer) (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn CategoryProperties.getFileName [self]
  (.. ((. (require "allbinary_java") "to_string") (self:getValue)) (.. ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "EXTENSION_SEP")) ((. (require "allbinary_java") "to_string") (. (CategoryData.getInstance) "UNCRYPTED_EXTENSION")))))
(fn CategoryProperties.getWebAppPath [self]
  (error ((. (require "java.lang.Exception") "new") "Not Root") 0)
  (values))
(fn CategoryProperties.setValue [self value]
  (set self.category_pCategoryProperties value))
(fn CategoryProperties.isValid [self]
  (var returnBoolean false)
  (if (: (StringValidationUtil.getInstance) "isValidRequired" self.category_pCategoryProperties 1 AbSqlData.MAXSTRING)
    (do
      (set returnBoolean true)))
  returnBoolean)
(fn CategoryProperties.toHashMap [self]
  (var categoryHashMap (: (StdUtil.getInstance) "createHashMap"))
  (categoryHashMap:put (. (CategoryData.getInstance) "NAME") self.category_pCategoryProperties)
  categoryHashMap)
(fn CategoryProperties.toVector [self]
  (var categoryVector (BasicArrayListD.new))
  (categoryVector:add self.category_pCategoryProperties)
  categoryVector)
(fn CategoryProperties.toValidationInfoDoc [self]
  nil)
(fn CategoryProperties.toValidationInfoNode [self document]
  nil)
(fn CategoryProperties.validationInfo [self]
  nil)
(set CategoryProperties.MAXDEPTH 100)
CategoryProperties

