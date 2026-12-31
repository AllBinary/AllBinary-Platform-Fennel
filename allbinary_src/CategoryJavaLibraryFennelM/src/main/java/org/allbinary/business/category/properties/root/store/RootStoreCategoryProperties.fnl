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
;; package org.allbinary.business.category.properties.root.store
(var RootStoreCategoryProperties {})
(tset package.loaded "org.allbinary.business.category.properties.root.store.RootStoreCategoryProperties" RootStoreCategoryProperties)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var CategoryData (java_lazy "org.allbinary.business.category.CategoryData"))
(var CategoryUtil (java_lazy "org.allbinary.business.category.CategoryUtil"))
(var CategoryHierarchyInterface (java_lazy "org.allbinary.business.category.hierarchy.CategoryHierarchyInterface"))
(var CategoryPropertiesInterface (java_lazy "org.allbinary.business.category.properties.CategoryPropertiesInterface"))
(var RootCategoryPropertiesInterface (java_lazy "org.allbinary.business.category.properties.root.RootCategoryPropertiesInterface"))
(var StoreFrontFactory (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontFactory"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var TransformInfoHttpInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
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
  (if jf_ret_8 jf_val_8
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
(set RootStoreCategoryProperties.__index RootStoreCategoryProperties)
(set RootStoreCategoryProperties.className "RootStoreCategoryProperties")
(set RootStoreCategoryProperties.javaClassName "org.allbinary.business.category.properties.root.store.RootStoreCategoryProperties")
(set RootStoreCategoryProperties.java_implements " RootCategoryPropertiesInterface CategoryPropertiesInterface ")
(do
  (set RootStoreCategoryProperties.java_interfaces (fn []
      [RootCategoryPropertiesInterface CategoryPropertiesInterface])))
(fn RootStoreCategoryProperties._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.pathData_pRootStoreCategoryProperties (AbPathData.getInstance))
  (if (= self.fileAbPath_pRootStoreCategoryProperties nil)
    (do
      (set self.fileAbPath_pRootStoreCategoryProperties nil)))
  (if (= self.abPath_pRootStoreCategoryProperties nil)
    (do
      (set self.abPath_pRootStoreCategoryProperties nil)))
  (if (= self.category_pRootStoreCategoryProperties nil)
    (do
      (set self.category_pRootStoreCategoryProperties nil)))
  (if (= self.isRealRoot_f_pRootStoreCategoryProperties nil)
    (do
      (set self.isRealRoot_f_pRootStoreCategoryProperties false)))
  (if (= self.webAppAbPath nil)
    (do
      (set self.webAppAbPath nil)))
  (if (= self.transformInfoInterface nil)
    (do
      (set self.transformInfoInterface nil))))
(fn RootStoreCategoryProperties._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (RootStoreCategoryProperties._new1 self ...)) (= count 2)
    (do
      (RootStoreCategoryProperties._new2 self ...))
    (do
      (error (.. "No constructor of RootStoreCategoryProperties takes " (.. count " arguments")))
      (values))))
(fn RootStoreCategoryProperties.new [...]
  (var self (setmetatable {} RootStoreCategoryProperties))
  (RootStoreCategoryProperties._jinit self ...)
  self)
(fn RootStoreCategoryProperties._new2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (java_is java_a1 "TransformInfoInterface"))) (or (= java_a2 nil) (java_is java_a2 "AbPath")))
    (do
      (RootStoreCategoryProperties._new2_1 self ...))
    (do
      (if (and (and true (or (= java_a1 nil) (java_is java_a1 "TransformInfoInterface"))) (or (= java_a2 nil) (java_is java_a2 "Node")))
        (do
          (RootStoreCategoryProperties._new2_2 self ...))
        (do
          (RootStoreCategoryProperties._new2_3 self ...))))))
(fn RootStoreCategoryProperties._new1 [self transformInfoInterface]
  (RootStoreCategoryProperties._init_fields self)
  (set self.transformInfoInterface transformInfoInterface)
  (set self.abPath_pRootStoreCategoryProperties (AbPath.createAbPath))
  (set self.category_pRootStoreCategoryProperties (. (CategoryData.getInstance) "ROOTCATEGORY"))
  (set self.isRealRoot_f_pRootStoreCategoryProperties true)
  (self:initPath)
  (self:log)
  self)
(fn RootStoreCategoryProperties._new2_1 [self transformInfoInterface categoryAbPath]
  (RootStoreCategoryProperties._init_fields self)
  (set self.transformInfoInterface transformInfoInterface)
  (set self.abPath_pRootStoreCategoryProperties categoryAbPath)
  (set self.category_pRootStoreCategoryProperties (self.pathData_pRootStoreCategoryProperties:getNameFromPath ((. (require "allbinary_java") "to_string") categoryAbPath)))
  (if (: (StringValidationUtil.getInstance) "isEmpty" self.category_pRootStoreCategoryProperties)
    (do
      (set self.isRealRoot_f_pRootStoreCategoryProperties true)
      (set self.category_pRootStoreCategoryProperties (. (CategoryData.getInstance) "ROOTCATEGORY"))))
  (self:initPath)
  (self:log)
  self)
(fn RootStoreCategoryProperties._new2_2 [self transformInfoInterface node]
  (RootStoreCategoryProperties._init_fields self)
  (set self.transformInfoInterface transformInfoInterface)
  (var categoryPath (CategoryUtil.getNameFromNode node))
  (set self.abPath_pRootStoreCategoryProperties (AbPath.new categoryPath (. (StringUtil.getInstance) "EMPTY_STRING")))
  (set self.category_pRootStoreCategoryProperties (self.pathData_pRootStoreCategoryProperties:getNameFromPath categoryPath))
  (if (: (StringValidationUtil.getInstance) "isEmpty" self.category_pRootStoreCategoryProperties)
    (do
      (set self.isRealRoot_f_pRootStoreCategoryProperties true)
      (set self.category_pRootStoreCategoryProperties (. (CategoryData.getInstance) "ROOTCATEGORY"))))
  (self:initPath)
  (self:log)
  self)
(fn RootStoreCategoryProperties._new2_3 [self transformInfoInterface categoryPropertiesHashMap]
  (RootStoreCategoryProperties._init_fields self)
  (set self.transformInfoInterface transformInfoInterface)
  (var categoryPath ((. (require "allbinary_java") "new_string") (categoryPropertiesHashMap:get (. (CategoryData.getInstance) "NAME"))))
  (set self.abPath_pRootStoreCategoryProperties (AbPath.new categoryPath (. (StringUtil.getInstance) "EMPTY_STRING")))
  (set self.category_pRootStoreCategoryProperties (self.pathData_pRootStoreCategoryProperties:getNameFromPath categoryPath))
  (if (: (StringValidationUtil.getInstance) "isEmpty" self.category_pRootStoreCategoryProperties)
    (do
      (set self.isRealRoot_f_pRootStoreCategoryProperties true)
      (set self.category_pRootStoreCategoryProperties (. (CategoryData.getInstance) "ROOTCATEGORY"))))
  (self:initPath)
  (self:log)
  self)
(fn RootStoreCategoryProperties.initPath [self]
  (var transformInfoHttpStoreInterface self.transformInfoInterface)
  (var storeFrontInterface (StoreFrontFactory.getInstance (transformInfoHttpStoreInterface:getStoreName)))
  (var postPath (.. ((. (require "allbinary_java") "to_string") (storeFrontInterface:getCurrentHostNamePath)) ((. (require "allbinary_java") "to_string") (storeFrontInterface:getCategoryPath))))
  (var httpServletRequest (: (transformInfoHttpStoreInterface:getPageContext) "getRequest"))
  (set self.webAppAbPath (AbPath.new (.. ((. (require "allbinary_java") "to_string") (httpServletRequest:getContextPath)) ((. (require "allbinary_java") "to_string") postPath)) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (self:setRootFilePath (AbPath.new (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getMainPath)) ((. (require "allbinary_java") "to_string") postPath)) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (values))
(fn RootStoreCategoryProperties.isRealRoot [self]
  self.isRealRoot_f_pRootStoreCategoryProperties)
(fn RootStoreCategoryProperties.isRoot [self]
  true)
(fn RootStoreCategoryProperties.getKey [self]
  (self:getValue))
(fn RootStoreCategoryProperties.setPath [self path]
  (set self.abPath_pRootStoreCategoryProperties path))
(fn RootStoreCategoryProperties.setRootFilePath [self value]
  (set self.fileAbPath_pRootStoreCategoryProperties value))
(fn RootStoreCategoryProperties.getRootFilePath [self]
  self.fileAbPath_pRootStoreCategoryProperties)
(fn RootStoreCategoryProperties.getValue [self]
  self.category_pRootStoreCategoryProperties)
(fn RootStoreCategoryProperties.getWebAppPath [self]
  self.webAppAbPath)
(fn RootStoreCategoryProperties.getPath [self categoryHierarchyInterface]
  self.abPath_pRootStoreCategoryProperties)
(fn RootStoreCategoryProperties.getFileName [self]
  (.. ((. (require "allbinary_java") "to_string") (self:getValue)) (.. ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "EXTENSION_SEP")) ((. (require "allbinary_java") "to_string") (. (CategoryData.getInstance) "UNCRYPTED_EXTENSION")))))
(fn RootStoreCategoryProperties.setValue [self value]
  (set self.category_pRootStoreCategoryProperties value))
(fn RootStoreCategoryProperties.isValid [self]
  true)
(fn RootStoreCategoryProperties.toHashMap [self]
  (var categoryHashMap (: (StdUtil.getInstance) "createHashMap"))
  (categoryHashMap:put (. (CategoryData.getInstance) "NAME") (self:getValue))
  categoryHashMap)
(fn RootStoreCategoryProperties.toVector [self]
  (var categoryVector (BasicArrayListD.new))
  (categoryVector:add (self:getValue))
  categoryVector)
(fn RootStoreCategoryProperties.toValidationInfoDoc [self]
  nil)
(fn RootStoreCategoryProperties.toValidationInfoNode [self document]
  nil)
(fn RootStoreCategoryProperties.validationInfo [self]
  nil)
(fn RootStoreCategoryProperties.log [self]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
    (do
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (StringMaker.new) "append" "filePath = ") "append" ((. (require "allbinary_java") "to_string") self.fileAbPath_pRootStoreCategoryProperties)) "append" "\npath = ") "append" ((. (require "allbinary_java") "to_string") self.abPath_pRootStoreCategoryProperties)) "append" "\ncategory = ") "append" self.category_pRootStoreCategoryProperties)) self "log()"))))
RootStoreCategoryProperties

