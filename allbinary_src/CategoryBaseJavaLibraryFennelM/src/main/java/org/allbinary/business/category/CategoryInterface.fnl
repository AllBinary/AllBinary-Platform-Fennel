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
(var CategoryInterface {})
(tset package.loaded "org.allbinary.business.category.CategoryInterface" CategoryInterface)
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
(var CategoryHierarchyInterface (java_lazy "org.allbinary.business.category.hierarchy.CategoryHierarchyInterface"))
(var CategoryPropertiesInterface (java_lazy "org.allbinary.business.category.properties.CategoryPropertiesInterface"))
(var TableMappingInterface (require "org.allbinary.data.tables.TableMappingInterface"))
(var ValidationInterface (require "org.allbinary.logic.control.validate.ValidationInterface"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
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
(set CategoryInterface.__index CategoryInterface)
(set CategoryInterface.className "CategoryInterface")
(set CategoryInterface.javaClassName "org.allbinary.business.category.CategoryInterface")
(setmetatable CategoryInterface {"__index" TableMappingInterface})
(do
  (set CategoryInterface.java_interfaces (fn []
      [TableMappingInterface ValidationInterface])))
(fn CategoryInterface.getChildNodes [self]
  (error "abstract method getChildNodes")
  (values))
(fn CategoryInterface.addChildProperty [self categoryPropertiesInterface]
  (error "abstract method addChildProperty")
  (values))
(fn CategoryInterface.addChild [self categoryInterface]
  (error "abstract method addChild")
  (values))
(fn CategoryInterface.removeChild [self categoryInterface]
  (error "abstract method removeChild")
  (values))
(fn CategoryInterface.isLeaf [self]
  (error "abstract method isLeaf")
  (values))
(fn CategoryInterface.getProperties [self]
  (error "abstract method getProperties")
  (values))
(fn CategoryInterface.setProperties [self categoryPropertiesInterface]
  (error "abstract method setProperties")
  (values))
(fn CategoryInterface.getHierarchy [self]
  (error "abstract method getHierarchy")
  (values))
(fn CategoryInterface.setHierarchy [self categoryHierarchyInterface]
  (error "abstract method setHierarchy")
  (values))
(fn CategoryInterface.getPath [self]
  (error "abstract method getPath")
  (values))
(fn CategoryInterface.getFilePath [self]
  (error "abstract method getFilePath")
  (values))
(fn CategoryInterface.getWebAppPath [self]
  (error "abstract method getWebAppPath")
  (values))
(fn CategoryInterface.getRootFilePath [self]
  (error "abstract method getRootFilePath")
  (values))
(fn CategoryInterface.log [self]
  (error "abstract method log")
  (values))
CategoryInterface

