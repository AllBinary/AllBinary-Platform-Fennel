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
;; package org.allbinary.image.opengles
(var OpenGLESImageProcessor {})
(tset package.loaded "org.allbinary.image.opengles.OpenGLESImageProcessor" OpenGLESImageProcessor)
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
(var GL10 (java_lazy "javax.microedition.khronos.opengles.GL10"))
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
(set OpenGLESImageProcessor.__index OpenGLESImageProcessor)
(set OpenGLESImageProcessor.className "OpenGLESImageProcessor")
(set OpenGLESImageProcessor.javaClassName "org.allbinary.image.opengles.OpenGLESImageProcessor")
(fn OpenGLESImageProcessor._jinit [self]
  self)
(fn OpenGLESImageProcessor.new []
  (OpenGLESImageProcessor._jinit (setmetatable {} OpenGLESImageProcessor)))
(fn OpenGLESImageProcessor.getInstance []
  OpenGLESImageProcessor.instance_f)
(fn OpenGLESImageProcessor.translate [self gl translateX translateY]
  (gl:glTranslatef translateX translateY 0)
  (values))
(fn OpenGLESImageProcessor.rotate [self gl angle]
  (gl:glRotatef (- angle) 0 0 1)
  (values))
(fn OpenGLESImageProcessor.scale [self gl scaleX scaleY]
  (gl:glScalef scaleX scaleY 1)
  (values))
(fn OpenGLESImageProcessor.colorMask [self gl red green blue alpha] nil)
(set OpenGLESImageProcessor.instance_f (OpenGLESImageProcessor.new))
OpenGLESImageProcessor

