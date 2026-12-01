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
(set ImageSwtRotationUtil.__index ImageSwtRotationUtil)
(set ImageSwtRotationUtil.className "ImageSwtRotationUtil")
(set ImageSwtRotationUtil.javaClassName "org.allbinary.media.image.ImageSwtRotationUtil")
(fn ImageSwtRotationUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.imageUtil (ImageUtil.getInstance))
  (set self.gameFeatureFactory (GameFeatureFactory.getInstance))
  (set self.features (Features.getInstance))
  (set self.NO_COPY "SWT should not copy images after initial loading as the alpha is not honored"))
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
  (if (not (pick-values 1 (self.features:isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)))
    (do
      (self.logUtil:putF self.NO_COPY self self.commonStrings.CONSTRUCTOR)
      bufferedImage)
    (do
      bufferedImage)))
(fn ImageSwtRotationUtil.getRotatedImage2 [self bufferedImage newBufferedImage gc angle]
  (if (not (pick-values 1 (self.features:isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)))
    (do
      (self.logUtil:putF self.NO_COPY self self.commonStrings.CONSTRUCTOR)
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
    (set angle (* (pick-values 1 (java_idiv totalAngle size)) index))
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
  (if (not (rawequal (math.fmod size columns) 0))
    (do
      (set rows (+ rows 1))))
  (var firstBufferedImage (. bufferedImageArray 1))
  (var imageData (firstBufferedImage:getImageData))
  (var bufferedImage (self.imageUtil:create (* imageData.width columns) (* imageData.height rows)))
  (var gc (GC.new bufferedImage))
  (gc:setAntialias SWT.ON)
  (gc:setInterpolation SWT.HIGH)
  (var columnIndex 0)
  (var rowIndex 0)
  (var nextBufferedImage nil)
  (for [index 0 (- size 1)]
    (if (and (not (rawequal (java_idiv index 9) 0)) (rawequal (math.fmod index 9) 0))
      (do
        (set rowIndex (+ rowIndex 1))
        (set columnIndex 0)))
    (set nextBufferedImage (. bufferedImageArray (+ index 1)))
    (set imageData (nextBufferedImage:getImageData))
    (gc:drawImage bufferedImage 0 0 (. (bufferedImage:getBounds) "width") (. (bufferedImage:getBounds) "height") (* imageData.width columnIndex) (* imageData.height rowIndex) imageData.width imageData.height)
    (set columnIndex (+ columnIndex 1)))
  (gc:dispose)
  bufferedImage)
(set ImageSwtRotationUtil.instance_f (ImageSwtRotationUtil.new))
ImageSwtRotationUtil

