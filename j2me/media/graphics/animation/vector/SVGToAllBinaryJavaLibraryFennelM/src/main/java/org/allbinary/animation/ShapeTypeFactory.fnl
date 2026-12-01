;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2026 AllBinary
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
;; package org.allbinary.animation
(var ShapeTypeFactory {})
(tset package.loaded "org.allbinary.animation.ShapeTypeFactory" ShapeTypeFactory)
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
(var ShapeType (java_lazy "org.allbinary.animation.ShapeType"))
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
(set ShapeTypeFactory.__index ShapeTypeFactory)
(set ShapeTypeFactory.className "ShapeTypeFactory")
(set ShapeTypeFactory.javaClassName "org.allbinary.animation.ShapeTypeFactory")
(fn ShapeTypeFactory._init_fields [self]
  (set self.KEY_LINE "line")
  (set self.KEY_CIRCLE "circle")
  (set self.KEY_RECTANGLE "rectangle")
  (set self.KEY_RECT "rect")
  (if (= self.LINE nil)
    (do
      (set self.LINE nil)))
  (if (= self.CIRCLE nil)
    (do
      (set self.CIRCLE nil)))
  (if (= self.RECTANGLE nil)
    (do
      (set self.RECTANGLE nil))))
(fn ShapeTypeFactory.getInstance []
  ShapeTypeFactory.instance_f)
(fn ShapeTypeFactory._jinit [self]
  (ShapeTypeFactory._init_fields self)
  (set self.LINE (ShapeType.new self.KEY_LINE))
  (set self.CIRCLE (ShapeType.new self.KEY_CIRCLE))
  (set self.RECTANGLE (ShapeType.new self.KEY_RECTANGLE))
  self)
(fn ShapeTypeFactory.new [...]
  (var self (setmetatable {} ShapeTypeFactory))
  (ShapeTypeFactory._jinit self ...)
  self)
(set ShapeTypeFactory.instance_f (ShapeTypeFactory.new))
ShapeTypeFactory

