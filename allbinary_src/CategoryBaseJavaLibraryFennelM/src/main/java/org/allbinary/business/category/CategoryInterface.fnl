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
(var CategoryHierarchyInterface (java_lazy "org.allbinary.business.category.hierarchy.CategoryHierarchyInterface"))
(var CategoryPropertiesInterface (java_lazy "org.allbinary.business.category.properties.CategoryPropertiesInterface"))
(var TableMappingInterface (require "org.allbinary.data.tables.TableMappingInterface"))
(var ValidationInterface (require "org.allbinary.logic.control.validate.ValidationInterface"))
(var AbPath (java_lazy "org.allbinary.logic.io.path.AbPath"))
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

