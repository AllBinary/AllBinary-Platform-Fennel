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
;; package org.allbinary.graphics.displayable
(var BaseScalable {})
(tset package.loaded "org.allbinary.graphics.displayable.BaseScalable" BaseScalable)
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
(var ScalableListener (require "org.allbinary.graphics.displayable.ScalableListener"))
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
(set BaseScalable.__index BaseScalable)
(set BaseScalable.className "BaseScalable")
(set BaseScalable.javaClassName "org.allbinary.graphics.displayable.BaseScalable")
(set BaseScalable.java_implements " ScalableListener ")
(do
  (set BaseScalable.java_interfaces (fn []
      [ScalableListener])))
(fn BaseScalable._jinit [self]
  self)
(fn BaseScalable.new []
  (BaseScalable._jinit (setmetatable {} BaseScalable)))
(fn BaseScalable.getRatio [self ratio]
  1.0)
(fn BaseScalable.getLeft [self xOffset]
  (- 1))
(fn BaseScalable.getTop [self yOffset]
  (- 1))
(fn BaseScalable.scale [self ratio] nil)
BaseScalable

