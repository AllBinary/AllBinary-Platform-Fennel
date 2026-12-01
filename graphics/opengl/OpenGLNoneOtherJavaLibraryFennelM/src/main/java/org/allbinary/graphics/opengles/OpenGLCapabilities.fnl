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
(var OpenGLCapabilities {})
(tset package.loaded "org.allbinary.graphics.opengles.OpenGLCapabilities" OpenGLCapabilities)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set OpenGLCapabilities.__index OpenGLCapabilities)
(set OpenGLCapabilities.className "OpenGLCapabilities")
(set OpenGLCapabilities.javaClassName "org.allbinary.graphics.opengles.OpenGLCapabilities")
(fn OpenGLCapabilities._init_fields [self]
  (set self.CUSTOM_GL_SURFACE_VIEW true)
  (set self.VERSION_1_0 "1.0")
  (set self.VERSION_1_1 "1.1")
  (set self.VERSION_2_0 "2.0")
  (set self.VERSION_3_0 "3.0")
  (set self.VERSION_3_1 "3.1")
  (set self.VERSION_3_2 "3.2")
  (set self.VERSION_HIGHER_THAN_EXISTS "999.999")
  (set self.glVersion (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.shaderVersion 0)
  (set self.glInstanceVersion (. (StringUtil.getInstance) "EMPTY_STRING"))
  (set self.maxTextureSize 64))
(fn OpenGLCapabilities.getInstance []
  OpenGLCapabilities.instance_f)
(fn OpenGLCapabilities._jinit [self]
  (OpenGLCapabilities._init_fields self)
  self)
(fn OpenGLCapabilities.new [...]
  (var self (setmetatable {} OpenGLCapabilities))
  (OpenGLCapabilities._jinit self ...)
  self)
(fn OpenGLCapabilities.isInitialized [self]
  true)
(fn OpenGLCapabilities.initCapabilities [self gl] nil)
(fn OpenGLCapabilities.isGlExtensionDrawTexture [self]
  false)
(fn OpenGLCapabilities.getGlVersion [self]
  self.glVersion)
(fn OpenGLCapabilities.isVertexBufferObjectSupport [self]
  false)
(fn OpenGLCapabilities.isTextureSizeValid [self widthAndHeight]
  true)
(set OpenGLCapabilities.instance_f (OpenGLCapabilities.new))
OpenGLCapabilities

