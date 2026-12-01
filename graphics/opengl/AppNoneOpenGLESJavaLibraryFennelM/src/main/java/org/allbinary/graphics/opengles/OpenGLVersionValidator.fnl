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
;; package org.allbinary.graphics.opengles
(var OpenGLVersionValidator {})
(tset package.loaded "org.allbinary.graphics.opengles.OpenGLVersionValidator" OpenGLVersionValidator)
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
(var ShaderComposite (java_lazy "org.allbinary.graphics.opengles.shader.ShaderComposite"))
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
(set OpenGLVersionValidator.__index OpenGLVersionValidator)
(set OpenGLVersionValidator.className "OpenGLVersionValidator")
(set OpenGLVersionValidator.javaClassName "org.allbinary.graphics.opengles.OpenGLVersionValidator")
(fn OpenGLVersionValidator._init_fields [self]
  (set self.EGL_CONTEXT_CLIENT_VERSION_VALUE (- 1)))
(fn OpenGLVersionValidator._jinit [self]
  (OpenGLVersionValidator._init_fields self)
  self)
(fn OpenGLVersionValidator.new []
  (OpenGLVersionValidator._jinit (setmetatable {} OpenGLVersionValidator)))
(fn OpenGLVersionValidator.getInstance []
  OpenGLVersionValidator.instance_f)
(fn OpenGLVersionValidator.isGL31OrHigher [self]
  false)
(fn OpenGLVersionValidator.isAvailable [self glVersionRequired]
  false)
(fn OpenGLVersionValidator.setShaderComposite [self shaderComposite anyType] nil)
(set OpenGLVersionValidator.instance_f (OpenGLVersionValidator.new))
OpenGLVersionValidator

