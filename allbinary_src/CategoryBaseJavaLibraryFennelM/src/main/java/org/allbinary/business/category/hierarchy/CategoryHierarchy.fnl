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
;; package org.allbinary.business.category.hierarchy
(var CategoryHierarchy {})
(tset package.loaded "org.allbinary.business.category.hierarchy.CategoryHierarchy" CategoryHierarchy)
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
(var CategoryData (java_lazy "org.allbinary.business.category.CategoryData"))
(var CategoryInterface (java_lazy "org.allbinary.business.category.CategoryInterface"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CategoryHierarchyInterface (require "org.allbinary.business.category.hierarchy.CategoryHierarchyInterface"))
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
(set CategoryHierarchy.__index CategoryHierarchy)
(set CategoryHierarchy.className "CategoryHierarchy")
(set CategoryHierarchy.javaClassName "org.allbinary.business.category.hierarchy.CategoryHierarchy")
(set CategoryHierarchy.java_implements " CategoryHierarchyInterface ")
(do
  (set CategoryHierarchy.java_interfaces (fn []
      [CategoryHierarchyInterface])))
(fn CategoryHierarchy._init_fields [self]
  (if (= self.rootCategoryInterface nil)
    (do
      (set self.rootCategoryInterface nil)))
  (if (= self.parentCategoryInterface nil)
    (do
      (set self.parentCategoryInterface nil)))
  (if (= self.level nil)
    (do
      (set self.level 0))))
(fn CategoryHierarchy._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 2)
    (do
      (CategoryHierarchy._new2 self ...)) (= count 3)
    (do
      (CategoryHierarchy._new3 self ...))
    (do
      (error (.. "No constructor of CategoryHierarchy takes " (.. count " arguments")))
      (values))))
(fn CategoryHierarchy.new [...]
  (var self (setmetatable {} CategoryHierarchy))
  (CategoryHierarchy._jinit self ...)
  self)
(fn CategoryHierarchy._new3 [self ...]
  (var (java_a1 java_a2 java_a3) ...)
  (if (and (and (and true (or (= java_a1 nil) (java_is java_a1 "CategoryInterface"))) (or (= java_a2 nil) (java_is java_a2 "CategoryInterface"))) (= (math.type java_a3) "integer"))
    (do
      (CategoryHierarchy._new3_1 self ...))
    (do
      (CategoryHierarchy._new3_2 self ...))))
(fn CategoryHierarchy._new2 [self rootCategoryInterface parentCategoryInterface]
  (CategoryHierarchy._init_fields self)
  (set self.level 0)
  (self:setRoot rootCategoryInterface)
  (self:setParent parentCategoryInterface)
  self)
(fn CategoryHierarchy._new3_1 [self rootCategoryInterface parentCategoryInterface level]
  (CategoryHierarchy._init_fields self)
  (set self.level level)
  (self:setRoot rootCategoryInterface)
  (self:setParent parentCategoryInterface)
  self)
(fn CategoryHierarchy._new3_2 [self rootCategoryInterface parentCategoryInterface categoryPropertiesHashMap]
  (CategoryHierarchy._init_fields self)
  (var levelString (: (StringUtil.getInstance) "getNonNull" (categoryPropertiesHashMap:get (. (CategoryData.getInstance) "LEVEL"))))
  (set self.level ((. (require "allbinary_java") "number_value") (tostring levelString) "intValue"))
  (self:setRoot rootCategoryInterface)
  (self:setParent parentCategoryInterface)
  self)
(fn CategoryHierarchy.getLevel [self]
  self.level)
(fn CategoryHierarchy.getLevelString [self]
  (tostring self.level))
(fn CategoryHierarchy.setLevel [self level]
  (set self.level level))
(fn CategoryHierarchy.setParent [self categoryInterface]
  (set self.parentCategoryInterface categoryInterface))
(fn CategoryHierarchy.setRoot [self categoryInterface]
  (set self.rootCategoryInterface categoryInterface))
(fn CategoryHierarchy.getRoot [self]
  self.rootCategoryInterface)
(fn CategoryHierarchy.getParent [self]
  self.parentCategoryInterface)
CategoryHierarchy

