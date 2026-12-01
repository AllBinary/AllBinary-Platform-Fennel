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
;; package org.allbinary.logic.control.contraints.size
(var TwoDimensionalConstraintInterface {})
(tset package.loaded "org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface" TwoDimensionalConstraintInterface)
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
(var SizeConstraintInterface (java_lazy "org.allbinary.logic.control.contraints.size.SizeConstraintInterface"))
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
(set TwoDimensionalConstraintInterface.__index TwoDimensionalConstraintInterface)
(set TwoDimensionalConstraintInterface.className "TwoDimensionalConstraintInterface")
(set TwoDimensionalConstraintInterface.javaClassName "org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface")
(fn TwoDimensionalConstraintInterface.getHeight [self]
  (error "abstract method getHeight")
  (values))
(fn TwoDimensionalConstraintInterface.getWidth [self]
  (error "abstract method getWidth")
  (values))
(fn TwoDimensionalConstraintInterface.setHeight [self heightSizeConstraintInterface]
  (error "abstract method setHeight")
  (values))
(fn TwoDimensionalConstraintInterface.setWidth [self widthSizeConstraintInterface]
  (error "abstract method setWidth")
  (values))
TwoDimensionalConstraintInterface

