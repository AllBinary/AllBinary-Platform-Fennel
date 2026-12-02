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
(var TwoDimensionalConstraint {})
(tset package.loaded "org.allbinary.logic.control.contraints.size.TwoDimensionalConstraint" TwoDimensionalConstraint)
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
(var Node (java_lazy "org.w3c.dom.Node"))
(var TwoDimensionalConstraintInterface (require "org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface"))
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
(set TwoDimensionalConstraint.__index TwoDimensionalConstraint)
(set TwoDimensionalConstraint.className "TwoDimensionalConstraint")
(set TwoDimensionalConstraint.javaClassName "org.allbinary.logic.control.contraints.size.TwoDimensionalConstraint")
(set TwoDimensionalConstraint.java_implements " TwoDimensionalConstraintInterface ")
(do
  (set TwoDimensionalConstraint.java_interfaces (fn []
      [TwoDimensionalConstraintInterface])))
(fn TwoDimensionalConstraint._init_fields [self]
  (if (= self.widthSizeConstraintInterface nil)
    (do
      (set self.widthSizeConstraintInterface nil)))
  (if (= self.heightSizeConstraintInterface nil)
    (do
      (set self.heightSizeConstraintInterface nil))))
(fn TwoDimensionalConstraint._jinit [self node]
  (TwoDimensionalConstraint._init_fields self)
  self)
(fn TwoDimensionalConstraint.new [...]
  (var self (setmetatable {} TwoDimensionalConstraint))
  (TwoDimensionalConstraint._jinit self ...)
  self)
(fn TwoDimensionalConstraint.getHeight [self]
  self.heightSizeConstraintInterface)
(fn TwoDimensionalConstraint.getWidth [self]
  self.widthSizeConstraintInterface)
(fn TwoDimensionalConstraint.setHeight [self heightSizeConstraintInterface]
  (set self.heightSizeConstraintInterface heightSizeConstraintInterface))
(fn TwoDimensionalConstraint.setWidth [self widthSizeConstraintInterface]
  (set self.widthSizeConstraintInterface widthSizeConstraintInterface))
TwoDimensionalConstraint

