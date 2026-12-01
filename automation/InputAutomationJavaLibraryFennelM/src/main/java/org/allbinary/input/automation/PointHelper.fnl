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
;; package org.allbinary.input.automation
(var PointHelper {})
(tset package.loaded "org.allbinary.input.automation.PointHelper" PointHelper)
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
(var Point (java_lazy "java.awt.Point"))
(var Rectangle (java_lazy "java.awt.Rectangle"))
(var PointFactory (java_lazy "org.allbinary.input.automation.PointFactory"))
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
(set PointHelper.__index PointHelper)
(set PointHelper.className "PointHelper")
(set PointHelper.javaClassName "org.allbinary.input.automation.PointHelper")
(fn PointHelper._jinit [self]
  self)
(fn PointHelper.new [...]
  (var self (setmetatable {} PointHelper))
  (PointHelper._jinit self ...)
  self)
(fn PointHelper.getCenterPoint [rectangle]
  (var x (+ (rectangle:getX) (/ (rectangle:getWidth) PointHelper.two)))
  (var y (+ (rectangle:getY) (/ (rectangle:getHeight) PointHelper.two)))
  (PointFactory.getInstance (java_int x) (java_int y)))
(set PointHelper.two 2.0)
PointHelper

