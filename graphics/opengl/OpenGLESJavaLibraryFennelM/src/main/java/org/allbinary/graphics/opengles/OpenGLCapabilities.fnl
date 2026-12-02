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
(var GL10 (java_lazy "javax.microedition.khronos.opengles.GL10"))
(var GL11 (java_lazy "javax.microedition.khronos.opengles.GL11"))
(var AndroidUtil (java_lazy "org.allbinary.AndroidUtil"))
(var OpenGLESGL10ImageFactory (java_lazy "org.allbinary.image.opengles.OpenGLESGL10ImageFactory"))
(var OpenGLESGL11VBOImageFactory (java_lazy "org.allbinary.image.opengles.OpenGLESGL11VBOImageFactory"))
(var OpenGLImageSpecificFactory (java_lazy "org.allbinary.image.opengles.OpenGLImageSpecificFactory"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Tokenizer (java_lazy "org.allbinary.logic.string.tokens.Tokenizer"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var OpenGLFeature (java_lazy "org.allbinary.graphics.opengles.OpenGLFeature"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_instanceof [object class]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_9) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_9 true) (set jf_val_9 true)))
    (when (not jf_ret_9)
      (var parent (getmetatable metatable))
      (set metatable (and parent parent.__index))))
  (if jf_ret_9 jf_val_9
    (do
    false)))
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
  (set self.logUtil (LogUtil.getInstance))
  (set self.CUSTOM_GL_SURFACE_VIEW true)
  (set self.stringUtil (StringUtil.getInstance))
  (set self.initialized false)
  (set self.glVersionString self.stringUtil.EMPTY_STRING)
  (set self.glShaderVersionString self.stringUtil.EMPTY_STRING)
  (set self.shaderVersion 0)
  (set self.glRenderer self.stringUtil.EMPTY_STRING)
  (set self.glVendor self.stringUtil.EMPTY_STRING)
  (set self.glExtensions self.stringUtil.EMPTY_STRING)
  (if (= self.possiblyAccelerated nil)
    (do
      (set self.possiblyAccelerated false)))
  (set self.acceleratedString self.stringUtil.EMPTY_STRING)
  (set self.maxTextureSize 64)
  (set self.VERSION_1_0 "1.0")
  (set self.VERSION_1_1 "1.1")
  (set self.VERSION_2_0 "2.0")
  (set self.VERSION_3_0 "3.0")
  (set self.VERSION_3_1 "3.1")
  (set self.VERSION_3_2 "3.2")
  (set self.VERSION_HIGHER_THAN_EXISTS "999.999")
  (set self.VERSION_UNK "Unk")
  (set self.GL_EXT_GPU_SHADER_100 "GL_ARB_shading_language_100")
  (set self.GL_EXT_GPU_SHADER4 "GL_EXT_gpu_shader4")
  (set self.glVersion self.glVersionString)
  (set self.glInstanceVersion self.VERSION_UNK)
  (if (= self.glExtensionDrawTexture nil)
    (do
      (set self.glExtensionDrawTexture false)))
  (if (= self.glThreedDrawTexture nil)
    (do
      (set self.glThreedDrawTexture false)))
  (if (= self.glExtensionGPUShader4 nil)
    (do
      (set self.glExtensionGPUShader4 false)))
  (if (= self.glExtensionGPUShader100 nil)
    (do
      (set self.glExtensionGPUShader100 false)))
  (if (= self.vertexBufferObjectSupport nil)
    (do
      (set self.vertexBufferObjectSupport false))))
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
  self.initialized)
(fn OpenGLCapabilities.requireInitialization [self] nil)
(fn OpenGLCapabilities.initCapabilities [self gl]
  (var METHOD_NAME "initGLCapabilities")
  (var (try_ok try_error try_value) (pcall (fn []
      (var features (Features.getInstance))
      (var openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
      (var openGLImageSpecificFactory (OpenGLImageSpecificFactory.getInstance))
      (var stringBuffer (StringMaker.new))
      (set self.glVersionString (gl:glGetString GL10.GL_VERSION))
      (var GL_SHADING_LANGUAGE_VERSION 0x8b8c)
      (set self.glShaderVersionString (gl:glGetString GL_SHADING_LANGUAGE_VERSION))
      (if (rawequal self.glShaderVersionString nil)
        (do
          (set self.glShaderVersionString self.stringUtil.EMPTY_STRING)))
      (var (try_ok try_error try_value) (pcall (fn []
      (if (and (not (rawequal self.glShaderVersionString nil)) (>= (- (or (string.find self.glShaderVersionString "." 1 true) 0) 1) 0))
        (do
          (var startIndex (self.glShaderVersionString:lastIndexOf " "))
          (if (>= startIndex 0)
            (do
              (set self.glShaderVersionString (string.sub self.glShaderVersionString (+ (+ startIndex 1) 1)))))
          (set self.shaderVersion (math.tointeger (tonumber (self.glShaderVersionString:replace (. (CommonSeps.getInstance) "PERIOD") (. (StringUtil.getInstance) "EMPTY_STRING"))))))))))
      (if (not try_ok)
        (do
          (var e try_error)
          (if (not= (type e) "table")
            (do
              (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self METHOD_NAME e)))
      (set self.glRenderer (gl:glGetString GL10.GL_RENDERER))
      (set self.glVendor (gl:glGetString GL10.GL_VENDOR))
      (set self.glExtensions (gl:glGetString GL10.GL_EXTENSIONS))
      (if (>= (- (or (string.find self.glExtensions self.GL_EXT_GPU_SHADER_100 1 true) 0) 1) 0)
        (do
          (set self.glExtensionGPUShader100 true))
        (do
          (set self.glExtensionGPUShader100 false)))
      (if (>= (- (or (string.find self.glExtensions self.GL_EXT_GPU_SHADER4 1 true) 0) 1) 0)
        (do
          (set self.glExtensionGPUShader4 true))
        (do
          (set self.glExtensionGPUShader4 false)))
      (if (rawequal self.glRenderer nil)
        (do
          (set self.glRenderer self.stringUtil.EMPTY_STRING)))
      (if (>= (- (or (string.find (string.lower self.glRenderer) "pixelflinger" 1 true) 0) 1) 0)
        (do
          (set self.acceleratedString (.. ((. (require "allbinary_java") "to_string") "Probably Not for ") ((. (require "allbinary_java") "to_string") self.glRenderer)))
          (set self.possiblyAccelerated false))
        (do
          (set self.acceleratedString (.. ((. (require "allbinary_java") "to_string") "Probably for ") ((. (require "allbinary_java") "to_string") self.glRenderer)))
          (set self.possiblyAccelerated true)))
      (set self.glExtensionDrawTexture false)
      (if (rawequal self.glVersionString nil)
        (do
          (set self.glVersionString self.stringUtil.EMPTY_STRING)
          (set self.glVersion self.VERSION_UNK)) (>= (- (or (string.find self.glVersionString " 1.0" 1 true) 0) 1) 0)
        (do
          (set self.glVersion self.VERSION_1_0)) (>= (- (or (string.find self.glVersionString " 1.1" 1 true) 0) 1) 0)
        (do
          (set self.glVersion self.VERSION_1_1))
        (do
          (set self.glVersion self.VERSION_UNK)))
      (if (java_instanceof gl GL11)
        (do
          (set self.glInstanceVersion self.VERSION_1_1)) (java_instanceof gl GL10)
        (do
          (set self.glInstanceVersion self.VERSION_1_0)))
      (if (rawequal self.glVendor nil)
        (do
          (set self.glVendor self.stringUtil.EMPTY_STRING)))
      (if (rawequal self.glExtensions nil)
        (do
          (set self.glExtensions self.stringUtil.EMPTY_STRING)))
      (if self.possiblyAccelerated
        (do
          (PreLogUtil.put (tostring (: (: (: (: (StringMaker.new) "append" "VBO:?") "appendboolean" (pick-values 1 (rawequal self.glInstanceVersion self.VERSION_1_1))) "append" "||") "appendboolean" (self:isExtension openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT))) self METHOD_NAME)
          (if (or (rawequal self.glInstanceVersion self.VERSION_1_1) (self:isExtension openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT))
            (do
              (if (AndroidUtil.isAndroid)
                (do
                  (PreLogUtil.put "VBO implementation was detected, but disabled by default for Android" self METHOD_NAME))
                (do
                  (PreLogUtil.put "VBO implementation was detected, but disabled for now" self METHOD_NAME)))))))
      (var stringUtil (StringUtil.getInstance))
      (if (features:isDefault openGLFeatureFactory.OPENGL_AUTO_SELECT)
        (do
          (if self.vertexBufferObjectSupport
            (do
              (openGLImageSpecificFactory:setImageFactory (OpenGLESGL11VBOImageFactory.new)))
            (do
              (stringBuffer:append "OpenGL is on but ")
              (stringBuffer:append (stringUtil:toString openGLFeatureFactory.OPENGL_DRAW_TEXTURE))
              (stringBuffer:append " was not available")
              (PreLogUtil.put (tostring stringBuffer) self METHOD_NAME)
              (openGLImageSpecificFactory:setImageFactory (OpenGLESGL10ImageFactory.new)))))
        (do
          (stringBuffer:append (stringUtil:toString openGLFeatureFactory.OPENGL_AUTO_SELECT))
          (stringBuffer:append " is not on")
          (PreLogUtil.put (tostring stringBuffer) self METHOD_NAME)
          (openGLImageSpecificFactory:setImageFactory (OpenGLESGL10ImageFactory.new))))
      (var maxTextureSizeArray (java_typed_array "I" (java_new_array 0 1)))
      (gl:glGetIntegerv GL10.GL_MAX_TEXTURE_SIZE maxTextureSizeArray 0)
      (set self.maxTextureSize (. maxTextureSizeArray 1))
      (set self.initialized true))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:put commonStrings.EXCEPTION self METHOD_NAME e))))
(fn OpenGLCapabilities.isExtension [self gameFeature]
  (var index (- (or (string.find self.glExtensions (gameFeature:getName) 1 true) 0) 1))
  (if (>= index 0)
    (do
      true)
    (do
      false)))
(fn OpenGLCapabilities.isGlExtensionDrawTexture [self]
  (self:requireInitialization)
  self.glExtensionDrawTexture)
(fn OpenGLCapabilities.isGlExtensionGPUShader100 [self]
  self.glExtensionGPUShader100)
(fn OpenGLCapabilities.isGlExtensionGPUShader4 [self]
  (self:requireInitialization)
  self.glExtensionGPUShader4)
(fn OpenGLCapabilities.getGlVersion [self]
  (self:requireInitialization)
  self.glVersion)
(fn OpenGLCapabilities.getGlVersionString [self]
  (self:requireInitialization)
  self.glVersionString)
(fn OpenGLCapabilities.getGlShaderVersion [self]
  (self:requireInitialization)
  self.glShaderVersionString)
(fn OpenGLCapabilities.isGlThreedDrawTexture [self]
  (self:requireInitialization)
  self.glThreedDrawTexture)
(fn OpenGLCapabilities.getGlRenderer [self]
  (self:requireInitialization)
  self.glRenderer)
(fn OpenGLCapabilities.isVertexBufferObjectSupport [self]
  (self:requireInitialization)
  self.vertexBufferObjectSupport)
(fn OpenGLCapabilities.isTextureSizeValid [self widthAndHeight]
  (self:requireInitialization)
  (if (>= self.maxTextureSize widthAndHeight)
    (do
      true)
    (do
      false)))
(fn OpenGLCapabilities.toString [self]
  (var commonSeps (CommonSeps.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "GL_VERSION: ")
  (stringBuffer:append self.glVersionString)
  (stringBuffer:append " GL_SHADING_LANGUAGE_VERSION: ")
  (stringBuffer:append self.glShaderVersionString)
  (stringBuffer:append " GL_RENDERER: ")
  (stringBuffer:append self.glRenderer)
  (stringBuffer:append " GL_VENDOR: ")
  (stringBuffer:append self.glVendor)
  (stringBuffer:append commonSeps.NEW_LINE)
  (stringBuffer:append " Is Accelerated: ")
  (stringBuffer:append self.acceleratedString)
  (stringBuffer:append commonSeps.NEW_LINE)
  (stringBuffer:append " VBO Support: ")
  (stringBuffer:appendboolean (self:isVertexBufferObjectSupport))
  (stringBuffer:append commonSeps.NEW_LINE)
  (stringBuffer:append " Max Texture Size: ")
  (stringBuffer:appendint self.maxTextureSize)
  (stringBuffer:append commonSeps.NEW_LINE)
  (stringBuffer:append " GL_EXTENSIONS: ")
  (var (try_ok try_error try_value) (pcall (fn []
      (var tokenizer (Tokenizer.new commonSeps.SPACE))
      (var list_jf (tokenizer:getTokensFromString self.glExtensions (BasicArrayListD.new)))
      (var size (list_jf:size))
      (for [index 0 (- size 1)]
        (stringBuffer:append commonSeps.NEW_LINE)
        (stringBuffer:append (self.stringUtil:toString (. list_jf.objectArray (+ index 1))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (PreLogUtil.putOE commonStrings.EXCEPTION self commonStrings.TOSTRING e)))
  (tostring stringBuffer))
(do
  (set OpenGLCapabilities.__tostring (fn [self]
      (self:toString))))
(set OpenGLCapabilities.instance_f (OpenGLCapabilities.new))
OpenGLCapabilities

