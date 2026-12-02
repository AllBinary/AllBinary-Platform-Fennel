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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var StoreThemeCategory {})
(tset package.loaded "org.allbinary.business.category.store.theme.StoreThemeCategory" StoreThemeCategory)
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
(var Category (require "org.allbinary.business.category.Category"))
(var CategoryInterface (java_lazy "org.allbinary.business.category.CategoryInterface"))
(var CategoryPropertiesFactoryInterface (java_lazy "org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface"))
(var DomSearchHelper (java_lazy "org.allbinary.data.tree.dom.DomSearchHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var ThemeData (java_lazy "org.allbinary.logic.visual.theme.ThemeData"))
(var ThemeValidation (java_lazy "org.allbinary.logic.visual.theme.ThemeValidation"))
(var ThemesData (java_lazy "org.allbinary.logic.visual.theme.ThemesData"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var NodeList (java_lazy "org.w3c.dom.NodeList"))
(var StoreThemeCategoryInterface (require "org.allbinary.business.category.store.theme.StoreThemeCategoryInterface"))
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
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set StoreThemeCategory.__index StoreThemeCategory)
(set StoreThemeCategory.className "StoreThemeCategory")
(set StoreThemeCategory.javaClassName "org.allbinary.business.category.store.theme.StoreThemeCategory")
(setmetatable StoreThemeCategory {"__index" Category})
(set StoreThemeCategory.java_implements " StoreThemeCategoryInterface ")
(do
  (set StoreThemeCategory.java_interfaces (fn []
      [StoreThemeCategoryInterface])))
(fn StoreThemeCategory._init_fields [self]
  (if (= self.transformInfoInterface nil)
    (do
      (set self.transformInfoInterface nil)))
  (if (= self.themeVector nil)
    (do
      (set self.themeVector nil))))
(fn StoreThemeCategory._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 3)
    (do
      (StoreThemeCategory._new3 self ...)) (= count 4)
    (do
      (StoreThemeCategory._new4 self ...)) (= count 5)
    (do
      (StoreThemeCategory._new5 self ...))
    (do
      (error (.. "No constructor of StoreThemeCategory takes " (.. count " arguments")))
      (values))))
(fn StoreThemeCategory.new [...]
  (var self (setmetatable {} StoreThemeCategory))
  (StoreThemeCategory._jinit self ...)
  self)
(fn StoreThemeCategory._new4 [self ...]
  (var (java_a1 java_a2 java_a3 java_a4) ...)
  (if (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "TransformInfoInterface"))) (or (= java_a2 nil) (java_is java_a2 "CategoryInterface"))) (or (= java_a3 nil) (java_is java_a3 "CategoryInterface"))) (or (= java_a4 nil) (java_is java_a4 "CategoryPropertiesFactoryInterface")))
    (do
      (StoreThemeCategory._new4_1 self ...))
    (do
      (StoreThemeCategory._new4_2 self ...))))
(fn StoreThemeCategory._new3 [self transformInfoInterface categoryPropertiesFactoryInterface level]
  (java_super_init Category self categoryPropertiesFactoryInterface level)
  (StoreThemeCategory._init_fields self)
  (set self.transformInfoInterface transformInfoInterface)
  (set self.themeVector (BasicArrayListD.new))
  self)
(fn StoreThemeCategory._new4_1 [self transformInfoInterface rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface]
  (java_super_init Category self rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface)
  (StoreThemeCategory._init_fields self)
  (set self.transformInfoInterface transformInfoInterface)
  (set self.themeVector (BasicArrayListD.new))
  self)
(fn StoreThemeCategory._new4_2 [self transformInfoInterface node categoryPropertiesFactoryInterface level]
  (java_super_init Category self categoryPropertiesFactoryInterface level)
  (StoreThemeCategory._init_fields self)
  (set self.transformInfoInterface transformInfoInterface)
  (set self.themeVector (BasicArrayListD.new))
  (self:addThemes node)
  self)
(fn StoreThemeCategory._new5 [self transformInfoInterface node rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface]
  (java_super_init Category self rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface)
  (StoreThemeCategory._init_fields self)
  (set self.transformInfoInterface transformInfoInterface)
  (set self.themeVector (BasicArrayListD.new))
  (self:addThemes node)
  self)
(fn StoreThemeCategory.getTransformInfoInterface [self]
  self.transformInfoInterface)
(java_overload StoreThemeCategory "getTransformInfoInterface" 0)
(fn StoreThemeCategory.addThemes [self node]
  (var themesNode (DomSearchHelper.getNode (. (ThemesData.getInstance) "NAME") (node:getChildNodes)))
  (var nodeList (themesNode:getChildNodes))
  (for [index 0 (- (nodeList:getLength) 1)]
    (var themeNode (nodeList:item index))
    (if (rawequal (: (themeNode:getNodeName) "compareTo" (. (ThemeData.getInstance) "NAME")) 0)
      (do
        (self.themeVector:add (ThemeValidation.new self themeNode))))))
(do
  (java_overload StoreThemeCategory "addThemes" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Node"))))))
(fn StoreThemeCategory.addTheme [self themeValidation]
  (self.themeVector:add themeValidation)
  (values))
(do
  (java_overload StoreThemeCategory "addTheme" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ThemeValidation"))))))
(fn StoreThemeCategory.getThemes [self]
  self.themeVector)
(java_overload StoreThemeCategory "getThemes" 0)
(fn StoreThemeCategory.isValid [self]
  (if (not (pick-values 1 ((java_super Category "isValid" 0) self)))
    (do
      false)
    (do
      true)))
(java_overload StoreThemeCategory "isValid" 0)
(fn StoreThemeCategory.toHashMap [self]
  (var categoryHashMap ((java_super Category "toHashMap" 0) self))
  (categoryHashMap:put (. (ThemesData.getInstance) "NAME") self.themeVector)
  categoryHashMap)
(java_overload StoreThemeCategory "toHashMap" 0)
(fn StoreThemeCategory.toVector [self]
  (var categoryVector ((java_super Category "toVector" 0) self))
  categoryVector)
(java_overload StoreThemeCategory "toVector" 0)
StoreThemeCategory

