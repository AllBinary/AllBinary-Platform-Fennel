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
;; package org.allbinary.image.opengles
(var OpenGLESImageProperties {})
(tset package.loaded "org.allbinary.image.opengles.OpenGLESImageProperties" OpenGLESImageProperties)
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
(set OpenGLESImageProperties.__index OpenGLESImageProperties)
(set OpenGLESImageProperties.className "OpenGLESImageProperties")
(set OpenGLESImageProperties.javaClassName "org.allbinary.image.opengles.OpenGLESImageProperties")
(fn OpenGLESImageProperties._init_fields [self]
  (set self.textureID (- 1))
  (set self.scaleX 1.0)
  (set self.scaleY 1.0)
  (set self.scaleX2 1.0)
  (set self.scaleY2 1.0)
  (if (= self.angle nil)
    (do
      (set self.angle 0)))
  (set self.redf 1.0)
  (set self.greenf 1.0)
  (set self.bluef 1.0)
  (if (= self.alphaf nil)
    (do
      (set self.alphaf 0.0))))
(fn OpenGLESImageProperties._jinit [self]
  (OpenGLESImageProperties._init_fields self)
  self)
(fn OpenGLESImageProperties.new []
  (OpenGLESImageProperties._jinit (setmetatable {} OpenGLESImageProperties)))
OpenGLESImageProperties

