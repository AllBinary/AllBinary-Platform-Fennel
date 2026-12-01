;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.device
(var OpenGLESGraphicsCompositeFactory {})
(tset package.loaded "org.allbinary.device.OpenGLESGraphicsCompositeFactory" OpenGLESGraphicsCompositeFactory)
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
(var OpenGLESGraphicsFactory (java_lazy "org.allbinary.device.OpenGLESGraphicsFactory"))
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
(set OpenGLESGraphicsCompositeFactory.__index OpenGLESGraphicsCompositeFactory)
(set OpenGLESGraphicsCompositeFactory.className "OpenGLESGraphicsCompositeFactory")
(set OpenGLESGraphicsCompositeFactory.javaClassName "org.allbinary.device.OpenGLESGraphicsCompositeFactory")
(fn OpenGLESGraphicsCompositeFactory._init_fields [self]
  (set self.openGLESGraphicsFactory (OpenGLESGraphicsFactory.new)))
(fn OpenGLESGraphicsCompositeFactory._jinit [self]
  (OpenGLESGraphicsCompositeFactory._init_fields self)
  self)
(fn OpenGLESGraphicsCompositeFactory.new []
  (OpenGLESGraphicsCompositeFactory._jinit (setmetatable {} OpenGLESGraphicsCompositeFactory)))
(fn OpenGLESGraphicsCompositeFactory.getInstance []
  OpenGLESGraphicsCompositeFactory.instance_f)
(tset OpenGLESGraphicsCompositeFactory "set" (fn [self openGLESGraphicsFactory]
  (set self.openGLESGraphicsFactory openGLESGraphicsFactory)))
(fn OpenGLESGraphicsCompositeFactory.get [self]
  self.openGLESGraphicsFactory)
(set OpenGLESGraphicsCompositeFactory.instance_f (OpenGLESGraphicsCompositeFactory.new))
OpenGLESGraphicsCompositeFactory

