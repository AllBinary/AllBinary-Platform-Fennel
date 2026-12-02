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
(var CategoryPropertiesInterface {})
(tset package.loaded "org.allbinary.business.category.properties.CategoryPropertiesInterface" CategoryPropertiesInterface)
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
(var CategoryHierarchyInterface (java_lazy "org.allbinary.business.category.hierarchy.CategoryHierarchyInterface"))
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
(set CategoryPropertiesInterface.__index CategoryPropertiesInterface)
(set CategoryPropertiesInterface.className "CategoryPropertiesInterface")
(set CategoryPropertiesInterface.javaClassName "org.allbinary.business.category.properties.CategoryPropertiesInterface")
(setmetatable CategoryPropertiesInterface {"__index" TableMappingInterface})
(do
  (set CategoryPropertiesInterface.java_interfaces (fn []
      [TableMappingInterface ValidationInterface])))
(fn CategoryPropertiesInterface.setValue [self value]
  (error "abstract method setValue")
  (values))
(fn CategoryPropertiesInterface.getValue [self]
  (error "abstract method getValue")
  (values))
(fn CategoryPropertiesInterface.getWebAppPath [self]
  (error "abstract method getWebAppPath")
  (values))
(fn CategoryPropertiesInterface.getPath [self categoryHierarchyInterface]
  (error "abstract method getPath")
  (values))
(fn CategoryPropertiesInterface.getFileName [self]
  (error "abstract method getFileName")
  (values))
(fn CategoryPropertiesInterface.isRoot [self]
  (error "abstract method isRoot")
  (values))
(fn CategoryPropertiesInterface.isRealRoot [self]
  (error "abstract method isRealRoot")
  (values))
CategoryPropertiesInterface

