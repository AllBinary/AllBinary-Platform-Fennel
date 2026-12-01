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
;; package min3d.core
(var Renderer {})
(tset package.loaded "min3d.core.Renderer" Renderer)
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
(var EGLConfig (java_lazy "javax.microedition.khronos.egl.EGLConfig"))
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
(set Renderer.__index Renderer)
(set Renderer.className "Renderer")
(set Renderer.javaClassName "min3d.core.Renderer")
(fn Renderer.onSurfaceCreated [self gl config]
  (error "abstract method onSurfaceCreated")
  (values))
(fn Renderer.onSurfaceChanged [self gl width height]
  (error "abstract method onSurfaceChanged")
  (values))
(fn Renderer.onDrawFrame [self gl]
  (error "abstract method onDrawFrame")
  (values))
Renderer

