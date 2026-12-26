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
(var ImageSwtRotationUtil {})
(tset package.loaded "org.allbinary.media.image.ImageSwtRotationUtil" ImageSwtRotationUtil)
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
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var GameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SWT (java_lazy "org.eclipse.swt.SWT"))
(var GC (java_lazy "org.eclipse.swt.graphics.GC"))
(var ImageData (java_lazy "org.eclipse.swt.graphics.ImageData"))
(var Image (java_lazy "org.eclipse.swt.graphics.Image"))
(var ImageUtil (java_lazy "org.allbinary.media.image.ImageUtil"))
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
(set ImageSwtRotationUtil.__index ImageSwtRotationUtil)
(set ImageSwtRotationUtil.className "ImageSwtRotationUtil")
(set ImageSwtRotationUtil.javaClassName "org.allbinary.media.image.ImageSwtRotationUtil")
(fn ImageSwtRotationUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pImageSwtRotationUtil (CommonStrings.getInstance))
  (set self.imageUtil_pImageSwtRotationUtil (ImageUtil.getInstance))
  (set self.gameFeatureFactory_pImageSwtRotationUtil (GameFeatureFactory.getInstance))
  (set self.features_pImageSwtRotationUtil (Features.getInstance))
  (set self.NO_COPY_pImageSwtRotationUtil "SWT should not copy images after initial loading as the alpha is not honored"))
(fn ImageSwtRotationUtil.getInstance []
  ImageSwtRotationUtil.instance_f)
(fn ImageSwtRotationUtil._jinit [self]
  (ImageSwtRotationUtil._init_fields self)
  self)
(fn ImageSwtRotationUtil.new [...]
  (var self (setmetatable {} ImageSwtRotationUtil))
  (ImageSwtRotationUtil._jinit self ...)
  self)
(fn ImageSwtRotationUtil.getRotatedImage [self bufferedImage totalAngle]
  (if (not (pick-values 1 (self.features_pImageSwtRotationUtil:isFeature self.gameFeatureFactory_pImageSwtRotationUtil.POST_IMAGE_LOADING_MODIFICATION)))
    (do
      (self.logUtil:putF self.NO_COPY_pImageSwtRotationUtil self self.commonStrings_pImageSwtRotationUtil.CONSTRUCTOR)
      bufferedImage)
    (do
      bufferedImage)))
(fn ImageSwtRotationUtil.getRotatedImage2 [self bufferedImage newBufferedImage gc angle]
  (var angle angle)
  (set angle (+ angle 0.0))
  (if (not (pick-values 1 (self.features_pImageSwtRotationUtil:isFeature self.gameFeatureFactory_pImageSwtRotationUtil.POST_IMAGE_LOADING_MODIFICATION)))
    (do
      (self.logUtil:putF self.NO_COPY_pImageSwtRotationUtil self self.commonStrings_pImageSwtRotationUtil.CONSTRUCTOR)
      bufferedImage)
    (do
      bufferedImage)))
(fn ImageSwtRotationUtil.rotateImage [self originalSwtImage newSwtImage gc totalAngle]
  (self:getRotatedImage2 originalSwtImage newSwtImage gc totalAngle))
(fn ImageSwtRotationUtil.getRotatedImageSWT [self bufferedImage newSwtImage gc totalAngle]
  (self:getRotatedImage2 bufferedImage newSwtImage gc totalAngle))
(fn ImageSwtRotationUtil.getRotatedImages [self bufferedImage numberOfFrames totalAngle]
  (var bufferedImageArray (java_new_array nil numberOfFrames))
  (var angle 0)
  (var size (or bufferedImageArray.n (length bufferedImageArray)))
  (for [index 0 (- size 1)]
    (set angle (- (band (+ (* (pick-values 1 (java_idiv totalAngle size)) index) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (tset bufferedImageArray (+ index 1) (self:getRotatedImage bufferedImage angle)))
  bufferedImageArray)
(fn ImageSwtRotationUtil.createSpriteImage [self bufferedImageArray]
  (var columns 9)
  (var rows 0)
  (var size (or bufferedImageArray.n (length bufferedImageArray)))
  (if (< size columns)
    (do
      (set columns size)))
  (set rows (pick-values 1 (java_idiv size columns)))
  (if (not (rawequal (java_irem size columns) 0))
    (do
      (set rows (- (band (+ (+ rows 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  (var firstBufferedImage (. bufferedImageArray 1))
  (var imageData (firstBufferedImage:getImageData))
  (var bufferedImage (self.imageUtil_pImageSwtRotationUtil:create (- (band (+ (* imageData.width columns) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (* imageData.height rows) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (var gc (GC.new bufferedImage))
  (gc:setAntialias SWT.ON)
  (gc:setInterpolation SWT.HIGH)
  (var columnIndex 0)
  (var rowIndex 0)
  (var nextBufferedImage nil)
  (for [index 0 (- size 1)]
    (if (and (not (rawequal (java_idiv index 9) 0)) (rawequal (java_fmod index 9) 0))
      (do
        (set rowIndex (- (band (+ (+ rowIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
        (set columnIndex 0)))
    (set nextBufferedImage (. bufferedImageArray (+ index 1)))
    (set imageData (nextBufferedImage:getImageData))
    (gc:drawImage bufferedImage 0 0 (. (bufferedImage:getBounds) "width") (. (bufferedImage:getBounds) "height") (- (band (+ (* imageData.width columnIndex) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (* imageData.height rowIndex) 0x80000000) 0xFFFFFFFF) 0x80000000) imageData.width imageData.height)
    (set columnIndex (- (band (+ (+ columnIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (gc:dispose)
  bufferedImage)
(set ImageSwtRotationUtil.instance_f (ImageSwtRotationUtil.new))
ImageSwtRotationUtil

