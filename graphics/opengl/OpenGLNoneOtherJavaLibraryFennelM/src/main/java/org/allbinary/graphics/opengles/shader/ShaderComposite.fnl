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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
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

