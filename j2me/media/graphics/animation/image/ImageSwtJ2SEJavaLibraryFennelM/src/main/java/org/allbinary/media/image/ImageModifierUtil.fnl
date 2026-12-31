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
(var ImageModifierUtil {})
(tset package.loaded "org.allbinary.media.image.ImageModifierUtil" ImageModifierUtil)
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
(set ImageModifierUtil.__index ImageModifierUtil)
(set ImageModifierUtil.className "ImageModifierUtil")
(set ImageModifierUtil.javaClassName "org.allbinary.media.image.ImageModifierUtil")
(fn ImageModifierUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.imageCopyUtil_pImageModifierUtil (ImageCopyUtil.getInstance))
  (set self.features_pImageModifierUtil (Features.getInstance)))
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
  (var imageData (newBufferedImage:getImageData))
  (if (rawequal imageData.depth 24)
    (do
      (var width imageData.width)
      (var height imageData.height)
      (var bytesPerPixel (java_ldiv imageData.depth (. (require "java.lang.Byte") "SIZE")))
      (var rx 0)
      (var gx 0)
      (var bx 0)
      (var index3 0)
      (for [index 0 (- width 1)]
        (for [index2 0 (- height 1)]
          (set index3 (- (band (+ (+ (* index2 imageData.bytesPerLine) (* index bytesPerPixel)) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (set rx (- (band (+ (lshift (band (. imageData.data (+ index3 1)) 0xFF) (band 16 31)) 0x80000000) 0xffffffff) 0x80000000))
          (set gx (- (band (+ (lshift (band (. imageData.data (+ (+ index3 1) 1)) 0xFF) (band 8 31)) 0x80000000) 0xffffffff) 0x80000000))
          (set bx (band (. imageData.data (+ (+ index3 2) 1)) 0xFF))
          (if (or (or (not (rawequal rx 0)) (not (rawequal gx 0))) (not (rawequal bx 0)))
            (do
              (tset imageData.data (+ index3 1) (- (band (+ r 0x80) 0xFF) 0x80))
              (tset imageData.data (+ (+ index3 1) 1) (- (band (+ g 0x80) 0xFF) 0x80))
              (tset imageData.data (+ (+ index3 2) 1) (- (band (+ b 0x80) 0xFF) 0x80)))))))))
(fn ImageModifierUtil.changeColor [self unusedOriginalImage image imageIndex basicColor]
  (var jf_ret_27 false)
  (var jf_val_27 nil)
  (if (self.features_pImageModifierUtil:isFeature (. (OpenGLFeatureFactory.getInstance) "OPENGL"))
    (do
      (if (>= (image:getType) OpenGLESImage.TYPE)
        (do
          (var openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage image))
          (set openGLESImage.imageProcessor (ModifierOpenGLESImageProcessor.getInstance))
          (set openGLESImage.openGLESImageProperties.redf (basicColor:getRedComponent))
          (set openGLESImage.openGLESImageProperties.greenf (basicColor:getGreenComponent))
          (set openGLESImage.openGLESImageProperties.bluef (basicColor:getBlueComponent))
          (set jf_ret_27 true)))))
  (if jf_ret_27 jf_val_27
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
          (set rx (- (band (+ (lshift (band (. imageData.data (+ index 1)) 0xFF) (band 16 31)) 0x80000000) 0xffffffff) 0x80000000))
          (set gx (- (band (+ (lshift (band (. imageData.data (+ (+ index 1) 1)) 0xFF) (band 8 31)) 0x80000000) 0xffffffff) 0x80000000))
          (set bx (band (. imageData.data (+ (+ index 2) 1)) 0xFF))
          (set rx (java_int (* rx r)))
          (set gx (java_int (* gx g)))
          (set bx (java_int (* bx b)))
          (tset imageData.data (+ index 1) (- (band (+ rx 0x80) 0xFF) 0x80))
          (tset imageData.data (+ (+ index 1) 1) (- (band (+ gx 0x80) 0xFF) 0x80))
          (tset imageData.data (+ (+ index 2) 1) (- (band (+ bx 0x80) 0xFF) 0x80))))))))
(fn ImageModifierUtil.setAlpha [self unusedOriginalImage image imageIndex alphaInt]
  (var jf_ret_29 false)
  (var jf_val_29 nil)
  (if (self.features_pImageModifierUtil:isFeature (. (OpenGLFeatureFactory.getInstance) "OPENGL"))
    (do
      (if (>= (image:getType) OpenGLESImage.TYPE)
        (do
          (var openGLESImage (SwtOpenGLESImageBridge.getOpenGLESImage image))
          (set openGLESImage.imageProcessor (ModifierOpenGLESImageProcessor.getInstance))
          (set openGLESImage.openGLESImageProperties.alphaf (/ (+ alphaInt 0.0) 255.0))
          (set jf_ret_29 true)))))
  (if jf_ret_29 jf_val_29
    (do
    (self:setAlphaSWT image alphaInt)
    (values))))
(fn ImageModifierUtil.setAlphaSWT [self image alphaInt]
  (var alpha (- (band (+ alphaInt 0x80) 0xFF) 0x80))
  (var newBufferedImage nil)
  (if (image:isMutable)
    (do
      (var swtImage image)
      (set newBufferedImage (swtImage:getImage)))
    (do
      (var swtImage image)
      (set newBufferedImage (swtImage:getImage))))
  (do
    (var java_o (newBufferedImage:getImageData))
    (set java_o.alpha alpha)))
(fn ImageModifierUtil.getImageArray [self originalImageArray]
  (var jf_ret_31 false)
  (var jf_val_31 nil)
  (var (try_ok try_error try_value) (pcall (fn []
      (var newImageArray (java_new_array nil (or originalImageArray.n (length originalImageArray))))
      (var size (or newImageArray.n (length newImageArray)))
      (var originalImage nil)
      (for [index 0 (- size 1)]
        (set originalImage (. originalImageArray (+ index 1)))
        (var image (self.imageCopyUtil_pImageModifierUtil:createImage originalImage))
        (tset newImageArray (+ index 1) image))
      (do
        (values "__jreturn" newImageArray)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (PreLogUtil.putOE commonStrings.EXCEPTION self "getImageArray" e)
          (set jf_ret_31 true) (set jf_val_31 originalImageArray)))))
  (if jf_ret_31 jf_val_31
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn ImageModifierUtil.handleImage [self imageArray index image] nil)
(fn ImageModifierUtil.reset [self] nil)
(set ImageModifierUtil.instance_f (ImageModifierUtil.new))
ImageModifierUtil

