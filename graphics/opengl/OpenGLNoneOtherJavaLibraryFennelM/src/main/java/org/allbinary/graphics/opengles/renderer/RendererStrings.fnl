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
(var RendererStrings {})
(tset package.loaded "org.allbinary.graphics.opengles.renderer.RendererStrings" RendererStrings)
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
(set RendererStrings.__index RendererStrings)
(set RendererStrings.className "RendererStrings")
(set RendererStrings.javaClassName "org.allbinary.graphics.opengles.renderer.RendererStrings")
(fn RendererStrings._init_fields [self]
  (set self.ON_SURFACE_CREATED "onSurfaceCreated")
  (set self.ON_SURFACE_CHANGED "onSurfaceChanged")
  (set self.ON_DRAW_FRAME "onDrawFrame")
  (set self.ON_DRAW_FRAME_THREED "onDrawFrameThreed")
  (set self.ON_DRAW_FRAME_2D "onDrawFrame2d"))
(fn RendererStrings._jinit [self]
  (RendererStrings._init_fields self)
  self)
(fn RendererStrings.new []
  (RendererStrings._jinit (setmetatable {} RendererStrings)))
(fn RendererStrings.getInstance []
  RendererStrings.instance_f)
(set RendererStrings.instance_f (RendererStrings.new))
RendererStrings

