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
;; package org.allbinary.graphics.opengles.renderer
(var AllBinaryRendererBase3 {})
(tset package.loaded "org.allbinary.graphics.opengles.renderer.AllBinaryRendererBase3" AllBinaryRendererBase3)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var OpenGLESImage (java_lazy "org.allbinary.image.opengles.OpenGLESImage"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set AllBinaryRendererBase3.__index AllBinaryRendererBase3)
(set AllBinaryRendererBase3.className "AllBinaryRendererBase3")
(set AllBinaryRendererBase3.javaClassName "org.allbinary.graphics.opengles.renderer.AllBinaryRendererBase3")
(fn AllBinaryRendererBase3._init_fields [self]
  (tset self "list" (BasicArrayListD.new)))
(fn AllBinaryRendererBase3._jinit [self]
  (AllBinaryRendererBase3._init_fields self)
  self)
(fn AllBinaryRendererBase3.new []
  (AllBinaryRendererBase3._jinit (setmetatable {} AllBinaryRendererBase3)))
(fn AllBinaryRendererBase3.update [self gl]
  (while (> (: (. self "list") "size") 0)
    (var openGLESImage (: (. self "list") "removeAt" 0))
    (if (not (rawequal openGLESImage nil))
      (do
        (: openGLESImage "set" gl)))))
(fn AllBinaryRendererBase3.add [self image]
  (: (. self "list") "add" image)
  (values))
AllBinaryRendererBase3

