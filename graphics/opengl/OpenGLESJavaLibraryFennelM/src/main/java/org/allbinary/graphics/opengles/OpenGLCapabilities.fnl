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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var OpenGLCapabilities {})
(tset package.loaded "org.allbinary.graphics.opengles.OpenGLCapabilities" OpenGLCapabilities)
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
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_instanceof_interface [interface wanted depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (= interface wanted)
    (do
      true)
    (do
      (if (or (not= (type interface) "table") (> depth 32))
        (do
          false)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_instanceof_interface each_jf wanted (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            false)))))))
(fn java_instanceof [object class]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (set class (java_real class))
  (var metatable (getmetatable object))
  (while (and (not jf_ret_12) metatable)
    (if (= metatable class)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var interfaces (rawget metatable "java_interfaces"))
      (if (not= interfaces nil)
        (do
          (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
            (if (java_instanceof_interface each_jf class 0)
              (do
                (set jf_ret_12 true) (set jf_val_12 true))))))
      (when (not jf_ret_12)
        (var parent (getmetatable metatable))
        (set metatable (and parent (java_real parent.__index))))))
  (if jf_ret_12 jf_val_12
    (do
    false)))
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
(set OpenGLCapabilities.__index OpenGLCapabilities)
(set OpenGLCapabilities.className "OpenGLCapabilities")
(set OpenGLCapabilities.javaClassName "org.allbinary.graphics.opengles.OpenGLCapabilities")
(fn OpenGLCapabilities._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.CUSTOM_GL_SURFACE_VIEW true)
  (set self.stringUtil_pOpenGLCapabilities (StringUtil.getInstance))
  (set self.initialized_pOpenGLCapabilities false)
  (set self.glVersionString_pOpenGLCapabilities self.stringUtil_pOpenGLCapabilities.EMPTY_STRING)
  (set self.glShaderVersionString_pOpenGLCapabilities self.stringUtil_pOpenGLCapabilities.EMPTY_STRING)
  (set self.shaderVersion 0)
  (set self.glRenderer_pOpenGLCapabilities self.stringUtil_pOpenGLCapabilities.EMPTY_STRING)
  (set self.glVendor_pOpenGLCapabilities self.stringUtil_pOpenGLCapabilities.EMPTY_STRING)
  (set self.glExtensions_pOpenGLCapabilities self.stringUtil_pOpenGLCapabilities.EMPTY_STRING)
  (if (= self.possiblyAccelerated_pOpenGLCapabilities nil)
    (do
      (set self.possiblyAccelerated_pOpenGLCapabilities false)))
  (set self.acceleratedString_pOpenGLCapabilities self.stringUtil_pOpenGLCapabilities.EMPTY_STRING)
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
  (set self.glVersion_pOpenGLCapabilities self.glVersionString_pOpenGLCapabilities)
  (set self.glInstanceVersion self.VERSION_UNK)
  (if (= self.glExtensionDrawTexture_pOpenGLCapabilities nil)
    (do
      (set self.glExtensionDrawTexture_pOpenGLCapabilities false)))
  (if (= self.glThreedDrawTexture_pOpenGLCapabilities nil)
    (do
      (set self.glThreedDrawTexture_pOpenGLCapabilities false)))
  (if (= self.glExtensionGPUShader4_pOpenGLCapabilities nil)
    (do
      (set self.glExtensionGPUShader4_pOpenGLCapabilities false)))
  (if (= self.glExtensionGPUShader100_pOpenGLCapabilities nil)
    (do
      (set self.glExtensionGPUShader100_pOpenGLCapabilities false)))
  (if (= self.vertexBufferObjectSupport_pOpenGLCapabilities nil)
    (do
      (set self.vertexBufferObjectSupport_pOpenGLCapabilities false))))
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
  self.initialized_pOpenGLCapabilities)
(fn OpenGLCapabilities.requireInitialization [self] nil)
(fn OpenGLCapabilities.initCapabilities [self gl]
  (var METHOD_NAME "initGLCapabilities")
  (var (try_ok try_error try_value) (pcall (fn []
      (var features (Features.getInstance))
      (var openGLFeatureFactory (OpenGLFeatureFactory.getInstance))
      (var openGLImageSpecificFactory (OpenGLImageSpecificFactory.getInstance))
      (var stringBuffer (StringMaker.new))
      (set self.glVersionString_pOpenGLCapabilities (gl:glGetString GL10.GL_VERSION))
      (var GL_SHADING_LANGUAGE_VERSION 0x8b8c)
      (var fixedES (and (not (rawequal self.glVersionString_pOpenGLCapabilities nil)) (or (or (= (string.sub self.glVersionString_pOpenGLCapabilities 1 (length "OpenGL ES-CM 1.")) "OpenGL ES-CM 1.") (= (string.sub self.glVersionString_pOpenGLCapabilities 1 (length "OpenGL ES-CL 1.")) "OpenGL ES-CL 1.")) (= (string.sub self.glVersionString_pOpenGLCapabilities 1 (length "OpenGL ES 1.")) "OpenGL ES 1."))))
      (set self.glShaderVersionString_pOpenGLCapabilities ((fn []
      (if fixedES
        (do
          nil)
        (do
          (gl:glGetString GL_SHADING_LANGUAGE_VERSION))))))
      (if (rawequal self.glShaderVersionString_pOpenGLCapabilities nil)
        (do
          (set self.glShaderVersionString_pOpenGLCapabilities self.stringUtil_pOpenGLCapabilities.EMPTY_STRING)))
      (var (try_ok try_error try_value) (pcall (fn []
      (if (and (not (rawequal self.glShaderVersionString_pOpenGLCapabilities nil)) (>= (- (or (string.find self.glShaderVersionString_pOpenGLCapabilities "." 1 true) 0) 1) 0))
        (do
          (var startIndex (self.glShaderVersionString_pOpenGLCapabilities:lastIndexOf " "))
          (if (>= startIndex 0)
            (do
              (set self.glShaderVersionString_pOpenGLCapabilities (string.sub self.glShaderVersionString_pOpenGLCapabilities (+ (- (band (+ (+ startIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1)))))
          (set self.shaderVersion ((. (require "java.lang.Integer") "parseInt") (self.glShaderVersionString_pOpenGLCapabilities:replace (. (CommonSeps.getInstance) "PERIOD") (. (StringUtil.getInstance) "EMPTY_STRING")))))))))
      (if (not try_ok)
        (do
          (set try_error ((. (require "allbinary_java") "throwable") try_error))
          (if ((. (require "allbinary_java") "catches") try_error "Exception")
            (do
              (set try_ok true)
              (var e try_error)
              (var commonStrings (CommonStrings.getInstance))
              (self.logUtil:put commonStrings.EXCEPTION self METHOD_NAME e)))))
      (if (not try_ok)
        (do
          (error try_error 0)))
      (set self.glRenderer_pOpenGLCapabilities (gl:glGetString GL10.GL_RENDERER))
      (set self.glVendor_pOpenGLCapabilities (gl:glGetString GL10.GL_VENDOR))
      (set self.glExtensions_pOpenGLCapabilities (gl:glGetString GL10.GL_EXTENSIONS))
      (if (>= (- (or (string.find self.glExtensions_pOpenGLCapabilities self.GL_EXT_GPU_SHADER_100 1 true) 0) 1) 0)
        (do
          (set self.glExtensionGPUShader100_pOpenGLCapabilities true))
        (do
          (set self.glExtensionGPUShader100_pOpenGLCapabilities false)))
      (if (>= (- (or (string.find self.glExtensions_pOpenGLCapabilities self.GL_EXT_GPU_SHADER4 1 true) 0) 1) 0)
        (do
          (set self.glExtensionGPUShader4_pOpenGLCapabilities true))
        (do
          (set self.glExtensionGPUShader4_pOpenGLCapabilities false)))
      (if (rawequal self.glRenderer_pOpenGLCapabilities nil)
        (do
          (set self.glRenderer_pOpenGLCapabilities self.stringUtil_pOpenGLCapabilities.EMPTY_STRING)))
      (if (>= (- (or (string.find (string.lower self.glRenderer_pOpenGLCapabilities) "pixelflinger" 1 true) 0) 1) 0)
        (do
          (set self.acceleratedString_pOpenGLCapabilities (.. "Probably Not for " ((. (require "allbinary_java") "to_string") self.glRenderer_pOpenGLCapabilities)))
          (set self.possiblyAccelerated_pOpenGLCapabilities false))
        (do
          (set self.acceleratedString_pOpenGLCapabilities (.. "Probably for " ((. (require "allbinary_java") "to_string") self.glRenderer_pOpenGLCapabilities)))
          (set self.possiblyAccelerated_pOpenGLCapabilities true)))
      (set self.glExtensionDrawTexture_pOpenGLCapabilities false)
      (if (rawequal self.glVersionString_pOpenGLCapabilities nil)
        (do
          (set self.glVersionString_pOpenGLCapabilities self.stringUtil_pOpenGLCapabilities.EMPTY_STRING)
          (set self.glVersion_pOpenGLCapabilities self.VERSION_UNK)) (>= (- (or (string.find self.glVersionString_pOpenGLCapabilities " 1.0" 1 true) 0) 1) 0)
        (do
          (set self.glVersion_pOpenGLCapabilities self.VERSION_1_0)) (>= (- (or (string.find self.glVersionString_pOpenGLCapabilities " 1.1" 1 true) 0) 1) 0)
        (do
          (set self.glVersion_pOpenGLCapabilities self.VERSION_1_1)) (= (string.sub self.glVersionString_pOpenGLCapabilities 1 (length "OpenGL ES 2.0")) "OpenGL ES 2.0")
        (do
          (set self.glVersion_pOpenGLCapabilities self.VERSION_2_0)) (= (string.sub self.glVersionString_pOpenGLCapabilities 1 (length "OpenGL ES 3.0")) "OpenGL ES 3.0")
        (do
          (set self.glVersion_pOpenGLCapabilities self.VERSION_3_0)) (= (string.sub self.glVersionString_pOpenGLCapabilities 1 (length "OpenGL ES 3.1")) "OpenGL ES 3.1")
        (do
          (set self.glVersion_pOpenGLCapabilities self.VERSION_3_1)) (= (string.sub self.glVersionString_pOpenGLCapabilities 1 (length "OpenGL ES 3.2")) "OpenGL ES 3.2")
        (do
          (set self.glVersion_pOpenGLCapabilities self.VERSION_3_2))
        (do
          (set self.glVersion_pOpenGLCapabilities self.VERSION_UNK)))
      (if (java_instanceof gl GL11)
        (do
          (set self.glInstanceVersion self.VERSION_1_1)) (java_instanceof gl GL10)
        (do
          (set self.glInstanceVersion self.VERSION_1_0)))
      (if (rawequal self.glVendor_pOpenGLCapabilities nil)
        (do
          (set self.glVendor_pOpenGLCapabilities self.stringUtil_pOpenGLCapabilities.EMPTY_STRING)))
      (if (rawequal self.glExtensions_pOpenGLCapabilities nil)
        (do
          (set self.glExtensions_pOpenGLCapabilities self.stringUtil_pOpenGLCapabilities.EMPTY_STRING)))
      (if self.possiblyAccelerated_pOpenGLCapabilities
        (do
          (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" "VBO:?") "appendboolean" (pick-values 1 (rawequal self.glInstanceVersion self.VERSION_1_1))) "append" "||") "appendboolean" (self:isExtension openGLFeatureFactory.OPENGL_VERTEX_BUFFER_OBJECT))) self METHOD_NAME)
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
          (if self.vertexBufferObjectSupport_pOpenGLCapabilities
            (do
              (openGLImageSpecificFactory:setImageFactory (OpenGLESGL11VBOImageFactory.new)))
            (do
              (stringBuffer:append "OpenGL is on but ")
              (stringBuffer:append (stringUtil:toString openGLFeatureFactory.OPENGL_DRAW_TEXTURE))
              (stringBuffer:append " was not available")
              (PreLogUtil.put ((. (require "allbinary_java") "to_string") stringBuffer) self METHOD_NAME)
              (openGLImageSpecificFactory:setImageFactory (OpenGLESGL10ImageFactory.new)))))
        (do
          (stringBuffer:append (stringUtil:toString openGLFeatureFactory.OPENGL_AUTO_SELECT))
          (stringBuffer:append " is not on")
          (PreLogUtil.put ((. (require "allbinary_java") "to_string") stringBuffer) self METHOD_NAME)
          (openGLImageSpecificFactory:setImageFactory (OpenGLESGL10ImageFactory.new))))
      (var maxTextureSizeArray (java_typed_array "I" (java_new_array 0 1)))
      (gl:glGetIntegerv GL10.GL_MAX_TEXTURE_SIZE maxTextureSizeArray 0)
      (set self.maxTextureSize (. maxTextureSizeArray 1))
      (set self.initialized_pOpenGLCapabilities true))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put commonStrings.EXCEPTION self METHOD_NAME e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn OpenGLCapabilities.isExtension [self gameFeature]
  (var index (- (or (string.find self.glExtensions_pOpenGLCapabilities (gameFeature:getName) 1 true) 0) 1))
  (if (>= index 0)
    (do
      true)
    (do
      false)))
(fn OpenGLCapabilities.isGlExtensionDrawTexture [self]
  (self:requireInitialization)
  self.glExtensionDrawTexture_pOpenGLCapabilities)
(fn OpenGLCapabilities.isGlExtensionGPUShader100 [self]
  self.glExtensionGPUShader100_pOpenGLCapabilities)
(fn OpenGLCapabilities.isGlExtensionGPUShader4 [self]
  (self:requireInitialization)
  self.glExtensionGPUShader4_pOpenGLCapabilities)
(fn OpenGLCapabilities.getGlVersion [self]
  (self:requireInitialization)
  self.glVersion_pOpenGLCapabilities)
(fn OpenGLCapabilities.getGlVersionString [self]
  (self:requireInitialization)
  self.glVersionString_pOpenGLCapabilities)
(fn OpenGLCapabilities.getGlShaderVersion [self]
  (self:requireInitialization)
  self.glShaderVersionString_pOpenGLCapabilities)
(fn OpenGLCapabilities.isGlThreedDrawTexture [self]
  (self:requireInitialization)
  self.glThreedDrawTexture_pOpenGLCapabilities)
(fn OpenGLCapabilities.getGlRenderer [self]
  (self:requireInitialization)
  self.glRenderer_pOpenGLCapabilities)
(fn OpenGLCapabilities.isVertexBufferObjectSupport [self]
  (self:requireInitialization)
  self.vertexBufferObjectSupport_pOpenGLCapabilities)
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
  (stringBuffer:append self.glVersionString_pOpenGLCapabilities)
  (stringBuffer:append " GL_SHADING_LANGUAGE_VERSION: ")
  (stringBuffer:append self.glShaderVersionString_pOpenGLCapabilities)
  (stringBuffer:append " GL_RENDERER: ")
  (stringBuffer:append self.glRenderer_pOpenGLCapabilities)
  (stringBuffer:append " GL_VENDOR: ")
  (stringBuffer:append self.glVendor_pOpenGLCapabilities)
  (stringBuffer:append commonSeps.NEW_LINE)
  (stringBuffer:append " Is Accelerated: ")
  (stringBuffer:append self.acceleratedString_pOpenGLCapabilities)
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
      (var list_jf (tokenizer:getTokensFromString self.glExtensions_pOpenGLCapabilities (BasicArrayListD.new)))
      (var size (list_jf:size))
      (for [index 0 (- size 1)]
        (stringBuffer:append commonSeps.NEW_LINE)
        (stringBuffer:append (self.stringUtil_pOpenGLCapabilities:toString (. list_jf.objectArray (+ index 1))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (PreLogUtil.putOE commonStrings.EXCEPTION self commonStrings.TOSTRING e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set OpenGLCapabilities.__tostring (fn [self]
      (self:toString))))
(set OpenGLCapabilities.instance_f (OpenGLCapabilities.new))
OpenGLCapabilities

