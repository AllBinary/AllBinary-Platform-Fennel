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
;; package org.allbinary.graphics
(var PointFactory {})
(tset package.loaded "org.allbinary.graphics.PointFactory" PointFactory)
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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsConstructor (java_lazy "jsinterop.annotations.JsConstructor"))
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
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
(set PointFactory.__index PointFactory)
(set PointFactory.className "PointFactory")
(set PointFactory.javaClassName "org.allbinary.graphics.PointFactory")
(fn PointFactory._init_fields [self]
  (set self.ZERO_ZERO (self:createXYZ 0 0 0)))
(fn PointFactory.getInstance []
  PointFactory.instance_f)
(fn PointFactory.init [self] nil)
(fn PointFactory._jinit [self]
  (PointFactory._init_fields self)
  self)
(fn PointFactory.new [...]
  (var self (setmetatable {} PointFactory))
  (PointFactory._jinit self ...)
  self)
(fn PointFactory.createXY [self x y]
  (GPoint.new x y 0))
(fn PointFactory.createXYZ [self x y z]
  (GPoint.new x y z))
(set PointFactory.instance_f (PointFactory.new))
PointFactory

