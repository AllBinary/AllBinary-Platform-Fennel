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
(set RootStoreCategoryProperties.__index RootStoreCategoryProperties)
(set RootStoreCategoryProperties.className "RootStoreCategoryProperties")
(set RootStoreCategoryProperties.javaClassName "org.allbinary.business.category.properties.root.store.RootStoreCategoryProperties")
(set RootStoreCategoryProperties.java_implements " RootCategoryPropertiesInterface CategoryPropertiesInterface ")
(do
  (set RootStoreCategoryProperties.java_interfaces (fn []
      [RootCategoryPropertiesInterface CategoryPropertiesInterface])))
(fn RootStoreCategoryProperties._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.pathData (AbPathData.getInstance))
  (if (= self.fileAbPath nil)
    (do
      (set self.fileAbPath nil)))
  (if (= self.abPath nil)
    (do
      (set self.abPath nil)))
  (if (= self.category nil)
    (do
      (set self.category nil)))
  (if (= self.isRealRoot_f nil)
    (do
      (set self.isRealRoot_f false)))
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
  (set self.abPath (AbPath.createAbPath))
  (set self.category (. (CategoryData.getInstance) "ROOTCATEGORY"))
  (set self.isRealRoot_f true)
  (self:initPath)
  (self:log)
  self)
(fn RootStoreCategoryProperties._new2_1 [self transformInfoInterface categoryAbPath]
  (RootStoreCategoryProperties._init_fields self)
  (set self.transformInfoInterface transformInfoInterface)
  (set self.abPath categoryAbPath)
  (set self.category (self.pathData:getNameFromPath (tostring categoryAbPath)))
  (if (: (StringValidationUtil.getInstance) "isEmpty" self.category)
    (do
      (set self.isRealRoot_f true)
      (set self.category (. (CategoryData.getInstance) "ROOTCATEGORY"))))
  (self:initPath)
  (self:log)
  self)
(fn RootStoreCategoryProperties._new2_2 [self transformInfoInterface node]
  (RootStoreCategoryProperties._init_fields self)
  (set self.transformInfoInterface transformInfoInterface)
  (var categoryPath (CategoryUtil.getNameFromNode node))
  (set self.abPath (AbPath.new categoryPath (. (StringUtil.getInstance) "EMPTY_STRING")))
  (set self.category (self.pathData:getNameFromPath categoryPath))
  (if (: (StringValidationUtil.getInstance) "isEmpty" self.category)
    (do
      (set self.isRealRoot_f true)
      (set self.category (. (CategoryData.getInstance) "ROOTCATEGORY"))))
  (self:initPath)
  (self:log)
  self)
(fn RootStoreCategoryProperties._new2_3 [self transformInfoInterface categoryPropertiesHashMap]
  (RootStoreCategoryProperties._init_fields self)
  (set self.transformInfoInterface transformInfoInterface)
  (var categoryPath (tostring (categoryPropertiesHashMap:get (. (CategoryData.getInstance) "NAME"))))
  (set self.abPath (AbPath.new categoryPath (. (StringUtil.getInstance) "EMPTY_STRING")))
  (set self.category (self.pathData:getNameFromPath categoryPath))
  (if (: (StringValidationUtil.getInstance) "isEmpty" self.category)
    (do
      (set self.isRealRoot_f true)
      (set self.category (. (CategoryData.getInstance) "ROOTCATEGORY"))))
  (self:initPath)
  (self:log)
  self)
(fn RootStoreCategoryProperties.initPath [self]
  (var transformInfoHttpStoreInterface self.transformInfoInterface)
  (var storeFrontInterface (StoreFrontFactory.getInstance (transformInfoHttpStoreInterface:getStoreName)))
  (var postPath (+ (storeFrontInterface:getCurrentHostNamePath) (storeFrontInterface:getCategoryPath)))
  (var httpServletRequest (: (transformInfoHttpStoreInterface:getPageContext) "getRequest"))
  (set self.webAppAbPath (AbPath.new (.. ((. (require "allbinary_java") "to_string") (httpServletRequest:getContextPath)) ((. (require "allbinary_java") "to_string") postPath)) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (self:setRootFilePath (AbPath.new (.. ((. (require "allbinary_java") "to_string") (URLGLOBALS.getMainPath)) ((. (require "allbinary_java") "to_string") postPath)) (. (StringUtil.getInstance) "EMPTY_STRING")))
  (values))
(fn RootStoreCategoryProperties.isRealRoot [self]
  self.isRealRoot_f)
(fn RootStoreCategoryProperties.isRoot [self]
  true)
(fn RootStoreCategoryProperties.getKey [self]
  (self:getValue))
(fn RootStoreCategoryProperties.setPath [self path]
  (set self.abPath path))
(fn RootStoreCategoryProperties.setRootFilePath [self value]
  (set self.fileAbPath value))
(fn RootStoreCategoryProperties.getRootFilePath [self]
  self.fileAbPath)
(fn RootStoreCategoryProperties.getValue [self]
  self.category)
(fn RootStoreCategoryProperties.getWebAppPath [self]
  self.webAppAbPath)
(fn RootStoreCategoryProperties.getPath [self categoryHierarchyInterface]
  self.abPath)
(fn RootStoreCategoryProperties.getFileName [self]
  (+ (+ (self:getValue) (. (AbPathData.getInstance) "EXTENSION_SEP")) (. (CategoryData.getInstance) "UNCRYPTED_EXTENSION")))
(fn RootStoreCategoryProperties.setValue [self value]
  (set self.category value))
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
      (self.logUtil:putF (tostring (: (: (: (: (: (: (StringMaker.new) "append" "filePath = ") "append" (tostring self.fileAbPath)) "append" "\npath = ") "append" (tostring self.abPath)) "append" "\ncategory = ") "append" self.category)) self "log()"))))
RootStoreCategoryProperties

