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
(var PositionStrings {})
(tset package.loaded "org.allbinary.math.PositionStrings" PositionStrings)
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
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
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
(set PositionStrings.__index PositionStrings)
(set PositionStrings.className "PositionStrings")
(set PositionStrings.javaClassName "org.allbinary.math.PositionStrings")
(fn PositionStrings._init_fields [self]
  (set self.X "x")
  (set self.Y "y")
  (set self.X_LABEL "x: ")
  (set self.Y_LABEL "y: ")
  (set self.Z_LABEL "z: ")
  (set self.DX_LABEL "dx: ")
  (set self.DY_LABEL "dy: ")
  (set self.DZ_LABEL "dz: "))
(fn PositionStrings._jinit [self]
  (PositionStrings._init_fields self)
  self)
(fn PositionStrings.new []
  (PositionStrings._jinit (setmetatable {} PositionStrings)))
(fn PositionStrings.getInstance []
  PositionStrings.instance_f)
(set PositionStrings.instance_f (PositionStrings.new))
PositionStrings

