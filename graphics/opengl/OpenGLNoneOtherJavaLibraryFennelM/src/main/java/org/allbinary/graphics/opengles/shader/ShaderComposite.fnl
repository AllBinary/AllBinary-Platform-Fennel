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
(var ShaderComposite {})
(tset package.loaded "org.allbinary.graphics.opengles.shader.ShaderComposite" ShaderComposite)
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
(var NullOpenGLProcessorFactory (java_lazy "org.allbinary.graphics.opengles.NullOpenGLProcessorFactory"))
(var OpenGLProcessor (java_lazy "org.allbinary.graphics.opengles.OpenGLProcessor"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CompositeShaderUpdater (java_lazy "org.allbinary.graphics.opengles.shader.CompositeShaderUpdater"))
(var ModelViewProjection (java_lazy "org.allbinary.graphics.opengles.shader.ModelViewProjection"))
(var NullOpenGLTextureProcessor (java_lazy "org.allbinary.graphics.opengles.shader.NullOpenGLTextureProcessor"))
(var OpenGLObject3dProcessor (java_lazy "org.allbinary.graphics.opengles.shader.OpenGLObject3dProcessor"))
(var Shader (java_lazy "org.allbinary.graphics.opengles.shader.Shader"))
(var ShaderInitializer (java_lazy "org.allbinary.graphics.opengles.shader.ShaderInitializer"))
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
(set ShaderComposite.__index ShaderComposite)
(set ShaderComposite.className "ShaderComposite")
(set ShaderComposite.javaClassName "org.allbinary.graphics.opengles.shader.ShaderComposite")
(fn ShaderComposite._init_fields [self]
  (if (= self.disableProgramShaderOpenGLProcessor nil)
    (do
      (set self.disableProgramShaderOpenGLProcessor nil)))
  (if (= self.requiresOpenGLVersion nil)
    (do
      (set self.requiresOpenGLVersion nil)))
  (if (= self.shaderArray nil)
    (do
      (set self.shaderArray nil)))
  (if (= self.shaderInitializer nil)
    (do
      (set self.shaderInitializer nil)))
  (if (= self.compositeShaderUpdater nil)
    (do
      (set self.compositeShaderUpdater nil)))
  (if (= self.modelViewProjection nil)
    (do
      (set self.modelViewProjection nil)))
  (if (= self.colorOpenGLProcessor nil)
    (do
      (set self.colorOpenGLProcessor nil)))
  (if (= self.vertexOpenGLProcessor nil)
    (do
      (set self.vertexOpenGLProcessor nil)))
  (set self.useProgramShaderOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
  (set self.shaderMatrixOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
  (set self.colorEnableVertexAttribArrayOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
  (set self.normalEnableVertexAttribArrayOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
  (set self.vertexEnableVertexAttribArrayOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
  (set self.textureEnableVertexAttribArrayOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
  (set self.colorDisableVertexAttribArrayOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
  (set self.normalDisableVertexAttribArrayOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
  (set self.vertexDisableVertexAttribArrayOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
  (set self.textureDisableVertexAttribArrayOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
  (set self.uniformLightPositionOpenGLProcessor (NullOpenGLTextureProcessor.getInstance))
  (set self.uniformLightColorOpenGLProcessor (NullOpenGLTextureProcessor.getInstance))
  (set self.uniformCameraPositionOpenGLProcessor (NullOpenGLTextureProcessor.getInstance))
  (set self.uniformTextureUnitOpenGLProcessor (NullOpenGLTextureProcessor.getInstance))
  (if (= self.programHandle nil)
    (do
      (set self.programHandle 0))))
(fn ShaderComposite._jinit [self requiresOpenGLVersion shaderArray compositeShaderUpdater shaderInitializer modelViewProjection colorOpenGLProcessor vertexOpenGLProcessor disableProgramShaderOpenGLProcessor]
  (ShaderComposite._init_fields self)
  (set self.requiresOpenGLVersion requiresOpenGLVersion)
  (set self.shaderArray shaderArray)
  (set self.shaderInitializer shaderInitializer)
  (set self.compositeShaderUpdater compositeShaderUpdater)
  (set self.modelViewProjection modelViewProjection)
  (set self.colorOpenGLProcessor colorOpenGLProcessor)
  (set self.vertexOpenGLProcessor vertexOpenGLProcessor)
  (set self.disableProgramShaderOpenGLProcessor disableProgramShaderOpenGLProcessor)
  self)
(fn ShaderComposite.new [...]
  (var self (setmetatable {} ShaderComposite))
  (ShaderComposite._jinit self ...)
  self)
(fn ShaderComposite.init [self gl]
  (set self.programHandle (self.shaderInitializer:init gl self.shaderArray (: (StringUtil.getInstance) "getArrayInstance"))))
ShaderComposite

