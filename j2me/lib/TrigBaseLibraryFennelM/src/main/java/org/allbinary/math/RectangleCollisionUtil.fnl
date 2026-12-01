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
;; package org.allbinary.math
(var RectangleCollisionUtil {})
(tset package.loaded "org.allbinary.math.RectangleCollisionUtil" RectangleCollisionUtil)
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
(set RectangleCollisionUtil.__index RectangleCollisionUtil)
(set RectangleCollisionUtil.className "RectangleCollisionUtil")
(set RectangleCollisionUtil.javaClassName "org.allbinary.math.RectangleCollisionUtil")
(fn RectangleCollisionUtil.getInstance []
  RectangleCollisionUtil.instance_f)
(fn RectangleCollisionUtil._jinit [self]
  self)
(fn RectangleCollisionUtil.new [...]
  (var self (setmetatable {} RectangleCollisionUtil))
  (RectangleCollisionUtil._jinit self ...)
  self)
(fn RectangleCollisionUtil.isCollision [self rectX1 rectY1 rectX2 rectY2 rect2X1 rect2Y1 rect2X2 rect2Y2]
  (if (or (or (or (>= rect2X1 rectX2) (>= rect2Y1 rectY2)) (<= rect2X2 rectX1)) (<= rect2Y2 rectY1))
    (do
      false)
    (do
      true)))
(fn RectangleCollisionUtil.isInside [self rectX1 rectY1 rectX2 rectY2 x y]
  (if (or (or (or (>= x rectX2) (>= y rectY2)) (<= x rectX1)) (<= y rectY1))
    (do
      false)
    (do
      true)))
(set RectangleCollisionUtil.instance_f (RectangleCollisionUtil.new))
RectangleCollisionUtil

