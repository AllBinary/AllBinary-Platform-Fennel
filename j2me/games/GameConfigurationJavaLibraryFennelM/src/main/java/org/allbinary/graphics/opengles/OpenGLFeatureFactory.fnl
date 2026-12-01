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
;; package org.allbinary.graphics.opengles
(var OpenGLFeatureFactory {})
(tset package.loaded "org.allbinary.graphics.opengles.OpenGLFeatureFactory" OpenGLFeatureFactory)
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
(var OpenGLFeature (java_lazy "org.allbinary.graphics.opengles.OpenGLFeature"))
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
(set OpenGLFeatureFactory.__index OpenGLFeatureFactory)
(set OpenGLFeatureFactory.className "OpenGLFeatureFactory")
(set OpenGLFeatureFactory.javaClassName "org.allbinary.graphics.opengles.OpenGLFeatureFactory")
(fn OpenGLFeatureFactory._init_fields [self]
  (set self.OPENGL_OPTIONS (OpenGLFeature.new "OpenGL Options"))
  (set self.OPENGL (OpenGLFeature.new "OpenGL"))
  (set self.OPENGL_SURFACE_VIEW (OpenGLFeature.new "GLSurfaceView"))
  (set self.OPENGL_2D (OpenGLFeature.new "OpenGL 2D"))
  (set self.OPENGL_3D (OpenGLFeature.new "OpenGL 3D"))
  (set self.OPENGL_2D_AND_3D (OpenGLFeature.new "OpenGL 2D/3D"))
  (set self.OPENGL_AUTO_SELECT (OpenGLFeature.new "Auto Select"))
  (set self.OPENGL_MINIMUM (OpenGLFeature.new "Minimum"))
  (set self.OPENGL_AS_GAME_THREAD (OpenGLFeature.new "As game thread"))
  (set self.OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS (OpenGLFeature.new "As different threads"))
  (set self.IMAGE_COLOR_DEPTH_4444 (OpenGLFeature.new "4444"))
  (set self.IMAGE_COLOR_DEPTH_8888 (OpenGLFeature.new "8888"))
  (set self.IMAGE_COLOR_DEPTH_565 (OpenGLFeature.new "565"))
  (set self.OPENGL_COLOR_DEPTH_4444 (OpenGLFeature.new "4444"))
  (set self.OPENGL_COLOR_DEPTH_8888 (OpenGLFeature.new "8888"))
  (set self.OPENGL_COLOR_DEPTH_565 (OpenGLFeature.new "565"))
  (set self.OPENGL_DRAW_TEXTURE (OpenGLFeature.new "GL_OES_draw_texture"))
  (set self.OPENGL_VERTEX_BUFFER_OBJECT (OpenGLFeature.new "vertex_buffer_object"))
  (set self.OPENGL_SIMPLE_OBJECT3D_PROCESSOR (OpenGLFeature.new "Simple Object3d Processor"))
  (set self.OPENGL_COMPLEX_OBJECT3D_PROCESSOR (OpenGLFeature.new "Complex Object3d Processor"))
  (set self.OPENGL_SIMPLE_TEXTURE_PROCESSOR (OpenGLFeature.new "Simple Texture Processor"))
  (set self.OPENGL_COMPLEX_TEXTURE_PROCESSOR (OpenGLFeature.new "Complex Texture Processor")))
(fn OpenGLFeatureFactory.getInstance []
  OpenGLFeatureFactory.instance_f)
(fn OpenGLFeatureFactory._jinit [self]
  (OpenGLFeatureFactory._init_fields self)
  self)
(fn OpenGLFeatureFactory.new [...]
  (var self (setmetatable {} OpenGLFeatureFactory))
  (OpenGLFeatureFactory._jinit self ...)
  self)
(set OpenGLFeatureFactory.instance_f (OpenGLFeatureFactory.new))
OpenGLFeatureFactory

