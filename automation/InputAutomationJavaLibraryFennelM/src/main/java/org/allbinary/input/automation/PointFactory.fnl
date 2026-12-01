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
(var PointFactory {})
(tset package.loaded "org.allbinary.input.automation.PointFactory" PointFactory)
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
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set PointFactory.javaClassName "org.allbinary.input.automation.PointFactory")
(fn PointFactory._jinit [self]
  self)
(fn PointFactory.new [...]
  (var self (setmetatable {} PointFactory))
  (PointFactory._jinit self ...)
  self)
(fn PointFactory.getInstance [x y]
  (var point (. (. PointFactory.pointArray (+ x 1)) (+ y 1)))
  (if (rawequal point nil)
    (do
      (tset (. PointFactory.pointArray (+ x 1)) (+ y 1) (Point.new x y))
      (set point (. (. PointFactory.pointArray (+ x 1)) (+ y 1)))))
  point)
(set PointFactory.pointArray (java_new_array nil 3000 3000))
PointFactory

