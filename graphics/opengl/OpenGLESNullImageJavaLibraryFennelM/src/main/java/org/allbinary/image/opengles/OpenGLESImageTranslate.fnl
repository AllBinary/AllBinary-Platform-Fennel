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
(var OpenGLESImageTranslate {})
(tset package.loaded "org.allbinary.image.opengles.OpenGLESImageTranslate" OpenGLESImageTranslate)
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
(var OpenGLESImage (java_lazy "org.allbinary.image.opengles.OpenGLESImage"))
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
(set OpenGLESImageTranslate.__index OpenGLESImageTranslate)
(set OpenGLESImageTranslate.className "OpenGLESImageTranslate")
(set OpenGLESImageTranslate.javaClassName "org.allbinary.image.opengles.OpenGLESImageTranslate")
(fn OpenGLESImageTranslate._jinit [self]
  self)
(fn OpenGLESImageTranslate.new []
  (OpenGLESImageTranslate._jinit (setmetatable {} OpenGLESImageTranslate)))
(fn OpenGLESImageTranslate.getInstance []
  OpenGLESImageTranslate.instance_f)
(fn OpenGLESImageTranslate.translate [self gl openGLESImage x y]
  (openGLESImage.imageProcessor:translate gl x y)
  (values))
(fn OpenGLESImageTranslate.translate2 [self gl openGLESImage] nil)
(set OpenGLESImageTranslate.instance_f (OpenGLESImageTranslate.new))
OpenGLESImageTranslate

