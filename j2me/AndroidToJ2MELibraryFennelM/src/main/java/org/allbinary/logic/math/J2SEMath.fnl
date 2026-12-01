;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.logic.math
(var J2SEMath {})
(tset package.loaded "org.allbinary.logic.math.J2SEMath" J2SEMath)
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
(set J2SEMath.__index J2SEMath)
(set J2SEMath.className "J2SEMath")
(set J2SEMath.javaClassName "org.allbinary.logic.math.J2SEMath")
(fn J2SEMath._jinit [self]
  self)
(fn J2SEMath.new []
  (J2SEMath._jinit (setmetatable {} J2SEMath)))
(fn J2SEMath.getInstance []
  J2SEMath.instance_f)
(fn J2SEMath.round [self value]
  (math.floor (+ value 0.5)))
(fn J2SEMath.abs [self value]
  ((fn []
      (if (< value 0.0)
        (do
          (- value))
        (do
          value)))))
(fn J2SEMath.absdouble [self value]
  ((fn []
      (if (< value 0.0)
        (do
          (- value))
        (do
          value)))))
(set J2SEMath.instance_f (J2SEMath.new))
J2SEMath

