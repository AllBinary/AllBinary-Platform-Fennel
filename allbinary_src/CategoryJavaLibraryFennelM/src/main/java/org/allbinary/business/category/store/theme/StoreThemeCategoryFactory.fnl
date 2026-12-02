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
;; package org.allbinary.business.category.store.theme
(var StoreThemeCategoryFactory {})
(tset package.loaded "org.allbinary.business.category.store.theme.StoreThemeCategoryFactory" StoreThemeCategoryFactory)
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
(var CategoryFactoryInterface (java_lazy "org.allbinary.business.category.CategoryFactoryInterface"))
(var CategoryInterface (java_lazy "org.allbinary.business.category.CategoryInterface"))
(var CategoryUtil (java_lazy "org.allbinary.business.category.CategoryUtil"))
(var CategoryPropertiesFactory (java_lazy "org.allbinary.business.category.properties.CategoryPropertiesFactory"))
(var CategoryPropertiesFactoryInterface (java_lazy "org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface"))
(var RootStoreThemeCategoryPropertiesFactory (java_lazy "org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var StoreThemeCategory (java_lazy "org.allbinary.business.category.store.theme.StoreThemeCategory"))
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
(set StoreThemeCategoryFactory.__index StoreThemeCategoryFactory)
(set StoreThemeCategoryFactory.className "StoreThemeCategoryFactory")
(set StoreThemeCategoryFactory.javaClassName "org.allbinary.business.category.store.theme.StoreThemeCategoryFactory")
(set StoreThemeCategoryFactory.java_implements " CategoryFactoryInterface ")
(do
  (set StoreThemeCategoryFactory.java_interfaces (fn []
      [CategoryFactoryInterface])))
(fn StoreThemeCategoryFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.transformInfoInterface nil)
    (do
      (set self.transformInfoInterface nil))))
(fn StoreThemeCategoryFactory._jinit [self transformInfoInterface]
  (StoreThemeCategoryFactory._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "CATEGORY"))
    (do
      (self.logUtil:putF self.commonStrings.START self "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")))
  (set self.transformInfoInterface transformInfoInterface)
  self)
(fn StoreThemeCategoryFactory.new [...]
  (var self (setmetatable {} StoreThemeCategoryFactory))
  (StoreThemeCategoryFactory._jinit self ...)
  self)
(fn StoreThemeCategoryFactory.getRootInstance_j0 [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var categoryPropertiesFactoryInterface (RootStoreThemeCategoryPropertiesFactory.new self.transformInfoInterface))
      (do
        (values "__jreturn" (StoreThemeCategory.new self.transformInfoInterface categoryPropertiesFactoryInterface 0))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "ENTITYFACTORYERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getRootInstance()" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn StoreThemeCategoryFactory.getRootInstance_j1 [self categoryAbPath]
  (var (try_ok try_error try_value) (pcall (fn []
      (var level (CategoryUtil.getPathLevel categoryAbPath))
      (var categoryPropertiesFactoryInterface (RootStoreThemeCategoryPropertiesFactory.new self.transformInfoInterface categoryAbPath))
      (do
        (values "__jreturn" (StoreThemeCategory.new self.transformInfoInterface categoryPropertiesFactoryInterface level))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "ENTITYFACTORYERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getRootInstance(String)" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn StoreThemeCategoryFactory.getRootInstance [self ...]
  (var count (select "#" ...))
  (if (= count 0)
    (do
      (self:getRootInstance_j0 ...))
    (do
      (if (= count 1)
        (do
          (self:getRootInstance_j1 ...))
        (do
          (error (.. "No method getRootInstance takes " (.. count " arguments")))
          (values))))))
(set StoreThemeCategoryFactory.getRootInstance__jdispatcher StoreThemeCategoryFactory.getRootInstance)
(fn StoreThemeCategoryFactory.getRootInstanceFromNode [self node]
  (var (try_ok try_error try_value) (pcall (fn []
      (var categoryPropertiesFactoryInterface (RootStoreThemeCategoryPropertiesFactory.new self.transformInfoInterface node))
      (var categoryPath (AbPath.new (CategoryUtil.getNameFromNode node) (. (StringUtil.getInstance) "EMPTY_STRING")))
      (var level (CategoryUtil.getPathLevel categoryPath))
      (do
        (values "__jreturn" (StoreThemeCategory.new self.transformInfoInterface node categoryPropertiesFactoryInterface level))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "ENTITYFACTORYERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getRootInstance(node)" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn StoreThemeCategoryFactory.getInstance_j2_1 [self categoryPath level]
  (var (try_ok try_error try_value) (pcall (fn []
      (var categoryPropertiesFactoryInterface (CategoryPropertiesFactory.new categoryPath))
      (do
        (values "__jreturn" (StoreThemeCategory.new self.transformInfoInterface categoryPropertiesFactoryInterface level))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "ENTITYFACTORYERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getInstance(String, int)" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn StoreThemeCategoryFactory.getInstance_j3_1 [self rootCategoryInterface parentCategoryInterface categoryPath]
  (var (try_ok try_error try_value) (pcall (fn []
      (var categoryPropertiesFactoryInterface (CategoryPropertiesFactory.new categoryPath))
      (do
        (values "__jreturn" (StoreThemeCategory.new self.transformInfoInterface rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "ENTITYFACTORYERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getInstance(CategoryInterface, CategoryInterface , String, int)" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn StoreThemeCategoryFactory.getInstance_j2_2 [self node level]
  (var (try_ok try_error try_value) (pcall (fn []
      (var categoryPropertiesFactoryInterface (CategoryPropertiesFactory.new node))
      (do
        (values "__jreturn" (StoreThemeCategory.new self.transformInfoInterface categoryPropertiesFactoryInterface level))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "ENTITYFACTORYERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getInstance(Node, int)" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn StoreThemeCategoryFactory.getInstance_j3_2 [self rootCategoryInterface parentCategoryInterface node]
  (var (try_ok try_error try_value) (pcall (fn []
      (var categoryPropertiesFactoryInterface (CategoryPropertiesFactory.new node))
      (do
        (values "__jreturn" (StoreThemeCategory.new self.transformInfoInterface rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "ENTITYFACTORYERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getInstance(CategoryInterface, CategoryInterface, Node, int)" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn StoreThemeCategoryFactory.getInstance_j2_3 [self categoryPropertiesHashMap level]
  (var (try_ok try_error try_value) (pcall (fn []
      (var categoryPropertiesFactoryInterface (CategoryPropertiesFactory.new categoryPropertiesHashMap))
      (do
        (values "__jreturn" (StoreThemeCategory.new self.transformInfoInterface categoryPropertiesFactoryInterface level))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "ENTITYFACTORYERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getInstance(HashMap)" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn StoreThemeCategoryFactory.getInstance_j3_3 [self rootCategoryInterface parentCategoryInterface categoryPropertiesHashMap]
  (var (try_ok try_error try_value) (pcall (fn []
      (var categoryPropertiesFactoryInterface (CategoryPropertiesFactory.new categoryPropertiesHashMap))
      (do
        (values "__jreturn" (StoreThemeCategory.new self.transformInfoInterface rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "ENTITYFACTORYERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "getInstance(CategoryInterface, CategoryInterface, HashMap)" e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn StoreThemeCategoryFactory.getInstance [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (self:getInstance_j2 ...))
    (do
      (if (= count 3)
        (do
          (self:getInstance_j3 ...))
        (do
          (error (.. "No method getInstance takes " (.. count " arguments")))
          (values))))))
(set StoreThemeCategoryFactory.getInstance__jdispatcher StoreThemeCategoryFactory.getInstance)
(fn StoreThemeCategoryFactory.getInstance_j2 [self ...]
  (var (java_a1 java_a2) ...)
  (if (and (and true (or (= java_a1 nil) (= (type java_a1) "string"))) (= (math.type java_a2) "integer"))
    (do
      (StoreThemeCategoryFactory.getInstance_j2_1 self ...))
    (do
      (if (and (and true (or (= java_a1 nil) (java_is java_a1 "Node"))) (= (math.type java_a2) "integer"))
        (do
          (StoreThemeCategoryFactory.getInstance_j2_2 self ...))
        (do
          (StoreThemeCategoryFactory.getInstance_j2_3 self ...))))))
(fn StoreThemeCategoryFactory.getInstance_j3 [self ...]
  (var (java_a1 java_a2 java_a3) ...)
  (if (and (and (and true (or (= java_a1 nil) (java_is java_a1 "CategoryInterface"))) (or (= java_a2 nil) (java_is java_a2 "CategoryInterface"))) (or (= java_a3 nil) (= (type java_a3) "string")))
    (do
      (StoreThemeCategoryFactory.getInstance_j3_1 self ...))
    (do
      (if (and (and (and true (or (= java_a1 nil) (java_is java_a1 "CategoryInterface"))) (or (= java_a2 nil) (java_is java_a2 "CategoryInterface"))) (or (= java_a3 nil) (java_is java_a3 "Node")))
        (do
          (StoreThemeCategoryFactory.getInstance_j3_2 self ...))
        (do
          (StoreThemeCategoryFactory.getInstance_j3_3 self ...))))))
StoreThemeCategoryFactory

