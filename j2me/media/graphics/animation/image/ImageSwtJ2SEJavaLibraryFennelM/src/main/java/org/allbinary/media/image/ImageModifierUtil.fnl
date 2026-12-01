;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
(var ImageModifierUtil {})
(tset package.loaded "org.allbinary.media.image.ImageModifierUtil" ImageModifierUtil)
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
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
(var ModifierOpenGLESImageProcessor (java_lazy "org.allbinary.image.opengles.ModifierOpenGLESImageProcessor"))
(var OpenGLESImage (java_lazy "org.allbinary.image.opengles.OpenGLESImage"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var ImageData (java_lazy "org.eclipse.swt.graphics.ImageData"))
(var SwtImmutableImage (java_lazy "org.microemu.device.swt.SwtImmutableImage"))
(var SwtMutableImage (java_lazy "org.microemu.device.swt.SwtMutableImage"))
(var ImageCopyUtil (java_lazy "org.allbinary.media.image.ImageCopyUtil"))
(var SwtOpenGLESImageBridge (java_lazy "org.allbinary.media.image.SwtOpenGLESImageBridge"))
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
(set ImageModifierUtil.__index ImageModifierUtil)
(set ImageModifierUtil.className "ImageModifierUtil")
(set ImageModifierUtil.javaClassName "org.allbinary.media.image.ImageModifierUtil")
(fn ImageModifierUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.imageCopyUtil (ImageCopyUtil.getInstance))
  (set self.features (Features.getInstance)))
(fn ImageModifierUtil._jinit [self]
  (ImageModifierUtil._init_fields self)
  self)
(fn ImageModifierUtil.new []
  (ImageModifierUtil._jinit (setmetatable {} ImageModifierUtil)))
(fn ImageModifierUtil.getInstanceOrCreate []
  ImageModifierUtil.instance_f)
(fn ImageModifierUtil.setBasicColorP [self basicColor] nil)
(fn ImageModifierUtil.setColor [self unusedOriginalImage image imageIndex basicColor]
  (var newBufferedImage nil)
  (if (image:isMutable)
    (do
      (var swtImage image)
      (set newBufferedImage (swtImage:getImage)))
    (do
      (var swtImage image)
      (set newBufferedImage (swtImage:getImage))))
  (var r basicColor.red)
  (var g basicColor.green)
  (var b basicColor.blue)
  (var width (image:getWidth))
  (var height (image:getHeight))
  (var imageData (newBufferedImage:getImageData))
  (if (rawequal imageData.depth 24)
    (do
      (var rx 0)
      (var gx 0)
      (var bx 0)
      (var index3 0)
      (for [index 0 (- width 1)]
        (for [index2 0 (- height 1)]
          (set index3 (+ (* index2 imageData.bytesPerLine) (* index 4)))
          (set rx (lshift (band (. imageData.data (+ index3 1)) 0xFF) 16))
          (set gx (lshift (band (. imageData.data (+ (+ index3 1) 1)) 0xFF) 8))
          (set bx (band (. imageData.data (+ (+ index3 2) 1)) 0xFF))
          (if (or (or (not (rawequal rx 0)) (not (rawequal gx 0))) (not (rawequal bx 0)))
            (do
              (tset imageData.data (+ index3 1) r)
              (tset imageData.data (+ (+ index3 1) 1) g)
              (tset imageData.data (+ (+ index3 2) 1) b))))))))
(fn ImageModifierUtil.changeColor [self unusedOriginalImage image imageIndex basicColor]
  (var jf_ret_19 false)
  (var jf_val_19 nil)
  (if (self.features:isFeature (. (OpenGLFeatureFactory.getInstance) "OPENGL"))
    (do
      (if (>= (image:getType) OpenGLESImage.TYPE)
        (do
          (var openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage image))
          (set openGLESImage.imageProcessor (ModifierOpenGLESImageProcessor.getInstance))
          (set openGLESImage.openGLESImageProperties.redf (basicColor:getRedComponent))
          (set openGLESImage.openGLESImageProperties.greenf (basicColor:getGreenComponent))
          (set openGLESImage.openGLESImageProperties.bluef (basicColor:getBlueComponent))
          (set jf_ret_19 true)))))
  (if jf_ret_19 jf_val_19
    (do
    (var newBufferedImage nil)
    (if (image:isMutable)
      (do
        (var swtImage image)
        (set newBufferedImage (swtImage:getImage)))
      (do
        (var swtImage image)
        (set newBufferedImage (swtImage:getImage))))
    (var MAX 255.0)
    (var r (/ (+ basicColor.red 0.0) MAX))
    (var g (/ (+ basicColor.green 0.0) MAX))
    (var b (/ (+ basicColor.blue 0.0) MAX))
    (var rx 0)
    (var gx 0)
    (var bx 0)
    (var imageData (newBufferedImage:getImageData))
    (if (rawequal imageData.depth 24)
      (do
        (var size (or imageData.data.n (length imageData.data)))
        (for [index 0 (- size 1) 4]
          (set rx (lshift (band (. imageData.data (+ index 1)) 0xFF) 16))
          (set gx (lshift (band (. imageData.data (+ (+ index 1) 1)) 0xFF) 8))
          (set bx (band (. imageData.data (+ (+ index 2) 1)) 0xFF))
          (set rx (java_int (* rx r)))
          (set gx (java_int (* gx g)))
          (set bx (java_int (* bx b)))
          (tset imageData.data (+ index 1) rx)
          (tset imageData.data (+ (+ index 1) 1) gx)
          (tset imageData.data (+ (+ index 2) 1) bx)))))))
(fn ImageModifierUtil.setAlpha [self unusedOriginalImage image imageIndex alphaInt]
  (var jf_ret_21 false)
  (var jf_val_21 nil)
  (if (self.features:isFeature (. (OpenGLFeatureFactory.getInstance) "OPENGL"))
    (do
      (if (>= (image:getType) OpenGLESImage.TYPE)
        (do
          (var openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage image))
          (set openGLESImage.imageProcessor (ModifierOpenGLESImageProcessor.getInstance))
          (set openGLESImage.openGLESImageProperties.alphaf (/ (+ alphaInt 0.0) 255.0))
          (set jf_ret_21 true)))))
  (if jf_ret_21 jf_val_21
    (do
    (self:setAlphaSWT image alphaInt)
    (values))))
(fn ImageModifierUtil.setAlphaSWT [self image alphaInt]
  (var alpha alphaInt)
  (var newBufferedImage nil)
  (if (image:isMutable)
    (do
      (var swtImage image)
      (set newBufferedImage (swtImage:getImage)))
    (do
      (var swtImage image)
      (set newBufferedImage (swtImage:getImage))))
  (tset (newBufferedImage:getImageData) "alpha" alpha))
(fn ImageModifierUtil.getImageArray [self originalImageArray]
  (var (try_ok try_error try_value) (pcall (fn []
      (var newImageArray (java_new_array nil (or originalImageArray.n (length originalImageArray))))
      (var size (or newImageArray.n (length newImageArray)))
      (var originalImage nil)
      (for [index 0 (- size 1)]
        (set originalImage (. originalImageArray (+ index 1)))
        (var image (self.imageCopyUtil:createImage originalImage))
        (tset newImageArray (+ index 1) image))
      (do
        (values "__jreturn" newImageArray)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (PreLogUtil.putOE commonStrings.EXCEPTION self "getImageArray" e)
      originalImageArray)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn ImageModifierUtil.handleImage [self imageArray index image] nil)
(fn ImageModifierUtil.reset [self] nil)
(set ImageModifierUtil.instance_f (ImageModifierUtil.new))
ImageModifierUtil

