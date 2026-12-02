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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var Category {})
(tset package.loaded "org.allbinary.business.category.Category" Category)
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
(var CategoryHierarchy (java_lazy "org.allbinary.business.category.hierarchy.CategoryHierarchy"))
(var CategoryHierarchyInterface (java_lazy "org.allbinary.business.category.hierarchy.CategoryHierarchyInterface"))
(var CategoryPropertiesFactoryInterface (java_lazy "org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface"))
(var CategoryPropertiesInterface (java_lazy "org.allbinary.business.category.properties.CategoryPropertiesInterface"))
(var RootCategoryPropertiesInterface (java_lazy "org.allbinary.business.category.properties.root.RootCategoryPropertiesInterface"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var CategoryInterface (require "org.allbinary.business.category.CategoryInterface"))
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
(set Category.__index Category)
(set Category.className "Category")
(set Category.javaClassName "org.allbinary.business.category.Category")
(set Category.java_implements " CategoryInterface ")
(do
  (set Category.java_interfaces (fn []
      [CategoryInterface])))
(fn Category._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.categoryHierarchyInterface nil)
    (do
      (set self.categoryHierarchyInterface nil)))
  (if (= self.categoryPropertiesInterface nil)
    (do
      (set self.categoryPropertiesInterface nil)))
  (set self.childCategoryVector (BasicArrayListD.new))
  (set self.typeVector (BasicArrayListD.new))
  (set self.PROPERTIES 1)
  (set self.CATEGORY 0))
(fn Category._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (Category._new1 self ...)) (= count 2)
    (do
      (Category._new2 self ...)) (= count 3)
    (do
      (Category._new3 self ...))
    (do
      (error (.. "No constructor of Category takes " (.. count " arguments")))
      (values))))
(fn Category.new [...]
  (var self (setmetatable {} Category))
  (Category._jinit self ...)
  self)
(fn Category._new1 [self categoryPropertiesFactoryInterface]
  (Category._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
    (do
      (self.logUtil:putF self.commonStrings.CONSTRUCTOR self "Category(CategoryPropertiesFactoryInterface)")))
  (set self.categoryPropertiesInterface (categoryPropertiesFactoryInterface:getInstance))
  (set self.categoryHierarchyInterface (CategoryHierarchy.new self self))
  (self:log)
  self)
(fn Category._new2 [self categoryPropertiesFactoryInterface level]
  (Category._init_fields self)
  (set self.categoryPropertiesInterface (categoryPropertiesFactoryInterface:getInstance))
  (set self.categoryHierarchyInterface (CategoryHierarchy.new self self level))
  (self:log)
  self)
(fn Category._new3 [self rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface]
  (Category._init_fields self)
  (set self.categoryPropertiesInterface (categoryPropertiesFactoryInterface:getInstance))
  (set self.categoryHierarchyInterface (CategoryHierarchy.new rootCategoryInterface parentCategoryInterface))
  (self:log)
  self)
(fn Category.getKey [self]
  (self.categoryPropertiesInterface:getKey))
(fn Category.getRootFilePath [self]
  (var rootAbPath (AbPath.new Category.NOT_ROOT (. (StringUtil.getInstance) "EMPTY_STRING")))
  (var categoryInterface (self.categoryHierarchyInterface:getRoot))
  (if (: (categoryInterface:getProperties) "isRoot")
    (do
      (var rootCategoryPropertiesInterface (categoryInterface:getProperties))
      (set rootAbPath (rootCategoryPropertiesInterface:getRootFilePath))))
  rootAbPath)
(fn Category.getFilePath [self]
  (AbPath.new (.. ((. (require "allbinary_java") "to_string") (tostring (self:getRootFilePath))) ((. (require "allbinary_java") "to_string") (tostring (: (self:getProperties) "getPath" (self:getHierarchy))))) (: (self:getProperties) "getFileName")))
(fn Category.getWebAppPath [self]
  (var categoryInterface (self.categoryHierarchyInterface:getRoot))
  (: (categoryInterface:getProperties) "getWebAppPath"))
(fn Category.getPath [self]
  (self.categoryPropertiesInterface:getPath self.categoryHierarchyInterface))
(fn Category.addChildProperty [self categoryPropertiesInterface]
  (self.typeVector:add self.PROPERTIES)
  (self.childCategoryVector:add categoryPropertiesInterface))
(fn Category.addChild [self categoryInterface]
  (self:removeDuplicateChild categoryInterface)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
    (do
      (self.logUtil:putF "adding" self "addChild")))
  (var childCategoryHierarchyInterface (categoryInterface:getHierarchy))
  (childCategoryHierarchyInterface:setParent self)
  (childCategoryHierarchyInterface:setRoot (: (self:getHierarchy) "getRoot"))
  (categoryInterface:setHierarchy childCategoryHierarchyInterface)
  (self.typeVector:add self.CATEGORY)
  (self.childCategoryVector:add categoryInterface))
(fn Category.getChildNodes [self]
  self.childCategoryVector)
(fn Category.removeChild [self categoryInterface]
  (var removalVector (BasicArrayListD.new))
  (var bool_return false)
  (var size (self.childCategoryVector:size))
  (for [index 0 (- size 1)]
    (if (rawequal self.CATEGORY (self.typeVector:get index))
      (do
        (var anyType (self.childCategoryVector:get index))
        (var currentCategoryInterface anyType)
        (if (rawequal (: (: (currentCategoryInterface:getProperties) "getValue") "compareTo" (: (categoryInterface:getProperties) "getValue")) 0)
          (do
            (removalVector:add currentCategoryInterface)
            (set bool_return true))))))
  (self:removal removalVector)
  bool_return)
(fn Category.removal [self removalVector]
  (var removalSize (removalVector:size))
  (for [index 0 (- removalSize 1)]
    (var anyType (removalVector:get index))
    (var objectIndex (self.childCategoryVector:indexOf anyType))
    (self.typeVector:remove objectIndex)
    (self.childCategoryVector:remove objectIndex)))
(fn Category.removeDuplicateChild [self categoryInterface]
  (var removalVector (BasicArrayListD.new))
  (var bool_return false)
  (var size (self.childCategoryVector:size))
  (var jf_brk_40 false)
  (for [index 0 (- size 1) &until jf_brk_40]
    (var anyType (self.childCategoryVector:get index))
    (if (rawequal self.PROPERTIES (self.typeVector:get index))
      (do
        (var categoryPropertiesInterface anyType)
        (if (rawequal (: (: (categoryInterface:getProperties) "getValue") "compareTo" (categoryPropertiesInterface:getValue)) 0)
          (do
            (removalVector:add categoryPropertiesInterface)
            (set bool_return true)
            (set jf_brk_40 true)))) (rawequal self.CATEGORY (self.typeVector:get index))
      (do
        (var existingCategoryInterface anyType)
        (var categoryPropertiesInterface (existingCategoryInterface:getProperties))
        (if (rawequal (: (: (categoryInterface:getProperties) "getValue") "compareTo" (categoryPropertiesInterface:getValue)) 0)
          (do
            (removalVector:add existingCategoryInterface)
            (set bool_return true)
            (set jf_brk_40 true))))))
  (self:removal removalVector)
  bool_return)
(fn Category.isLeaf [self]
  (if (rawequal self.childCategoryVector nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "Category Error") 0)))
  (if (rawequal (self.childCategoryVector:size) 0)
    (do
      true)
    (do
      false)))
(fn Category.getProperties [self]
  self.categoryPropertiesInterface)
(fn Category.setProperties [self categoryPropertiesInterface]
  (set self.categoryPropertiesInterface categoryPropertiesInterface))
(fn Category.getHierarchy [self]
  self.categoryHierarchyInterface)
(fn Category.setHierarchy [self categoryHierarchyInterface]
  (set self.categoryHierarchyInterface categoryHierarchyInterface))
(fn Category.isValid [self]
  (var jf_ret_46 false)
  (var jf_val_46 nil)
  (if (not (pick-values 1 (self.categoryPropertiesInterface:isValid)))
    (do
      false)
    (do
      (var size (self.childCategoryVector:size))
      (for [index 0 (- size 1) &until jf_ret_46]
        (var anyType (self.childCategoryVector:get index))
        (if (rawequal self.PROPERTIES (self.typeVector:get index))
          (do
            (var categoryPropertiesInterface anyType)
            (if (not (pick-values 1 (categoryPropertiesInterface:isValid)))
              (do
                (set jf_ret_46 true) (set jf_val_46 false)))) (rawequal self.CATEGORY (self.typeVector:get index))
          (do
            (var categoryInterface anyType)
            (if (not (pick-values 1 (categoryInterface:isValid)))
              (do
                (set jf_ret_46 true) (set jf_val_46 false))))))
      (if jf_ret_46 jf_val_46
        (do
        true)))))
(fn Category.toValidationInfoDoc [self]
  nil)
(fn Category.toValidationInfoNode [self document]
  nil)
(fn Category.validationInfo [self]
  nil)
(fn Category.toHashMap [self]
  (var categoryHashMap (self.categoryPropertiesInterface:toHashMap))
  categoryHashMap)
(fn Category.toVector [self]
  (var categoryVector (self.categoryPropertiesInterface:toVector))
  (categoryVector:add self.childCategoryVector)
  categoryVector)
(fn Category.log [self]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Category Name: ")
      (stringBuffer:append (self.categoryPropertiesInterface:getValue))
      (stringBuffer:append "\nPath = ")
      (stringBuffer:append (tostring (self:getPath)))
      (stringBuffer:append "\nFile Path: ")
      (stringBuffer:append (tostring (self:getFilePath)))
      (self.logUtil:putF (tostring stringBuffer) self "log()"))))
(set Category.NOT_ROOT "This is not the root so it has no file path.")
Category

