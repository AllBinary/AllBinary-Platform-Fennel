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
;; package org.allbinary.media.image
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ImageRotationUtil {})
(tset package.loaded "org.allbinary.media.image.ImageRotationUtil" ImageRotationUtil)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
(var OpenGLESImage (java_lazy "org.allbinary.image.opengles.OpenGLESImage"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var GC (java_lazy "org.eclipse.swt.graphics.GC"))
(var SwtImmutableImage (java_lazy "org.microemu.device.swt.SwtImmutableImage"))
(var SwtMutableImage (java_lazy "org.microemu.device.swt.SwtMutableImage"))
(var ImageSwtRotationUtil (java_lazy "org.allbinary.media.image.ImageSwtRotationUtil"))
(var SwtOpenGLESImageBridge (java_lazy "org.allbinary.media.image.SwtOpenGLESImageBridge"))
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
(set ImageRotationUtil.__index ImageRotationUtil)
(set ImageRotationUtil.className "ImageRotationUtil")
(set ImageRotationUtil.javaClassName "org.allbinary.media.image.ImageRotationUtil")
(fn ImageRotationUtil._init_fields [self]
  (set self.imageSwtRotationUtil (ImageSwtRotationUtil.getInstance))
  (set self.features (Features.getInstance)))
(fn ImageRotationUtil.getInstance []
  ImageRotationUtil.instance_f)
(fn ImageRotationUtil._jinit [self]
  (ImageRotationUtil._init_fields self)
  self)
(fn ImageRotationUtil.new [...]
  (var self (setmetatable {} ImageRotationUtil))
  (ImageRotationUtil._jinit self ...)
  self)
(fn ImageRotationUtil.rotateImage [self originalImage image totalAngle]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var originalImage2 originalImage)
  (if (self.features:isFeature (. (OpenGLFeatureFactory.getInstance) "OPENGL"))
    (do
      (if (>= (image:getType) OpenGLESImage.TYPE)
        (do
          (var openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage image))
          (set openGLESImage.openGLESImageProperties.angle totalAngle)
          (set jf_ret_12 true))
        (do
          (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "OpenGL but image is: ") ((. (require "allbinary_java") "to_string") image))) ((. (require "allbinary_java") "to_string") " type: "))) ((. (require "allbinary_java") "to_string") (image:getType))) self "rotateImage")))))
  (if jf_ret_12 jf_val_12
    (do
    (var originalSwtImage (pick-values 1 (originalImage2:getImage)))
    (var gc nil)
    (var copySwtImage nil)
    (if (image:isMutable)
      (do
        (var swtImage image)
        (set copySwtImage (swtImage:getImage))
        (set gc (swtImage:getGc))
        (self.imageSwtRotationUtil:rotateImage originalSwtImage copySwtImage gc totalAngle))
      (do
        (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") "No rotation for: ") ((. (require "allbinary_java") "to_string") (tostring image))) self "rotateImage"))))))
(fn ImageRotationUtil.createRotatedImage [self originalImage rotationInDegrees]
  originalImage)
(set ImageRotationUtil.instance_f (ImageRotationUtil.new))
ImageRotationUtil

