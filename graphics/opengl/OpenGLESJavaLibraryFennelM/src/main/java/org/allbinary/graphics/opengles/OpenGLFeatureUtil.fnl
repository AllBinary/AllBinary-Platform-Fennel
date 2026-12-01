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
(var OpenGLFeatureUtil {})
(tset package.loaded "org.allbinary.graphics.opengles.OpenGLFeatureUtil" OpenGLFeatureUtil)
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
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var OpenGLConfiguration (java_lazy "org.allbinary.graphics.opengles.OpenGLConfiguration"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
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
(set OpenGLFeatureUtil.__index OpenGLFeatureUtil)
(set OpenGLFeatureUtil.className "OpenGLFeatureUtil")
(set OpenGLFeatureUtil.javaClassName "org.allbinary.graphics.opengles.OpenGLFeatureUtil")
(fn OpenGLFeatureUtil._init_fields [self]
  (if (= self.anyThreed nil)
    (do
      (set self.anyThreed false))))
(fn OpenGLFeatureUtil.getInstance []
  OpenGLFeatureUtil.instance_f)
(fn OpenGLFeatureUtil._jinit [self]
  (OpenGLFeatureUtil._init_fields self)
  (var openGLConfiguration (OpenGLConfiguration.getInstance))
  (var features (Features.getInstance))
  (var openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
  (set self.anyThreed (and (openGLConfiguration:isOpenGL) (or (features:isFeature openGLFeatureFactory.OPENGL_2D_AND_3D) (features:isFeature openGLFeatureFactory.OPENGL_3D))))
  self)
(fn OpenGLFeatureUtil.new [...]
  (var self (setmetatable {} OpenGLFeatureUtil))
  (OpenGLFeatureUtil._jinit self ...)
  self)
(fn OpenGLFeatureUtil.isAnyThreed [self]
  self.anyThreed)
(set OpenGLFeatureUtil.instance_f (OpenGLFeatureUtil.new))
OpenGLFeatureUtil

