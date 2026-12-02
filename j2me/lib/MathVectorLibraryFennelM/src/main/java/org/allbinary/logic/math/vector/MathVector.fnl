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
;; package org.allbinary.logic.math.vector
(var MathVector {})
(tset package.loaded "org.allbinary.logic.math.vector.MathVector" MathVector)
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
(var BasicDecimal (java_lazy "org.allbinary.logic.math.BasicDecimal"))
(var MathVectorInterface (require "org.allbinary.logic.math.vector.MathVectorInterface"))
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
(set MathVector.__index MathVector)
(set MathVector.className "MathVector")
(set MathVector.javaClassName "org.allbinary.logic.math.vector.MathVector")
(set MathVector.java_implements " MathVectorInterface ")
(do
  (set MathVector.java_interfaces (fn []
      [MathVectorInterface])))
(fn MathVector._init_fields [self]
  (if (= self.magnitudeBasicDecimal nil)
    (do
      (set self.magnitudeBasicDecimal nil)))
  (if (= self.direction nil)
    (do
      (set self.direction 0)))
  (if (= self.resultBasicDecimal nil)
    (do
      (set self.resultBasicDecimal nil))))
(fn MathVector._jinit [self magnitudeBasicDecimal direction]
  (MathVector._init_fields self)
  (set self.magnitudeBasicDecimal magnitudeBasicDecimal)
  (set self.direction direction)
  self)
(fn MathVector.new [...]
  (var self (setmetatable {} MathVector))
  (MathVector._jinit self ...)
  self)
(fn MathVector.getMagnitude [self]
  self.magnitudeBasicDecimal)
(fn MathVector.getDirection [self]
  self.direction)
(fn MathVector.getResult [self]
  self.resultBasicDecimal)
MathVector

