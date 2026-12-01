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
;; package org.allbinary.graphics.opengles.shader
(var ShaderManager {})
(tset package.loaded "org.allbinary.graphics.opengles.shader.ShaderManager" ShaderManager)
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
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set ShaderManager.__index ShaderManager)
(set ShaderManager.className "ShaderManager")
(set ShaderManager.javaClassName "org.allbinary.graphics.opengles.shader.ShaderManager")
(fn ShaderManager._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.LOAD_SHADER "loadShader")
  (set self.__VERSION__ "__VERSION__")
  (if (= self.GL_VERTEX_SHADER nil)
    (do
      (set self.GL_VERTEX_SHADER 0)))
  (if (= self.GL_FRAGMENT_SHADER nil)
    (do
      (set self.GL_FRAGMENT_SHADER 0))))
(fn ShaderManager.getInstance []
  ShaderManager.instance_f)
(fn ShaderManager._jinit [self GL_VERTEX_SHADER GL_FRAGMENT_SHADER]
  (ShaderManager._init_fields self)
  (set self.GL_VERTEX_SHADER GL_VERTEX_SHADER)
  (set self.GL_FRAGMENT_SHADER GL_FRAGMENT_SHADER)
  self)
(fn ShaderManager.new [...]
  (var self (setmetatable {} ShaderManager))
  (ShaderManager._jinit self ...)
  self)
(fn ShaderManager.load [self gl resource shaderAsStringArray shaderType]
  (- 1))
(fn ShaderManager.loadShader [self gl resource stringList shaderType]
  (- 1))
(set ShaderManager.instance_f (ShaderManager.new (- 1) (- 1)))
ShaderManager

