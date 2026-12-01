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
(var ImageScaleUtil {})
(tset package.loaded "org.allbinary.media.image.ImageScaleUtil" ImageScaleUtil)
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
(var GameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFactory"))
(var ImageCache (java_lazy "org.allbinary.image.ImageCache"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ImageCopyUtil (java_lazy "org.allbinary.media.image.ImageCopyUtil"))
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
(set ImageScaleUtil.__index ImageScaleUtil)
(set ImageScaleUtil.className "ImageScaleUtil")
(set ImageScaleUtil.javaClassName "org.allbinary.media.image.ImageScaleUtil")
(fn ImageScaleUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.imageCopyUtil (ImageCopyUtil.getInstance))
  (set self.gameFeatureFactory (GameFeatureFactory.getInstance))
  (set self.features (Features.getInstance))
  (set self.NO_COPY "SWT should not copy images after initial loading as the alpha is not honored"))
(fn ImageScaleUtil.getInstance []
  ImageScaleUtil.instance_f)
(fn ImageScaleUtil._jinit [self]
  (ImageScaleUtil._init_fields self)
  self)
(fn ImageScaleUtil.new [...]
  (var self (setmetatable {} ImageScaleUtil))
  (ImageScaleUtil._jinit self ...)
  self)
(fn ImageScaleUtil.createImage2 [self imageCache originalImage scaleNominatorX scaleDenominatorX scaleNominatorY scaleDenominatorY cached]
  (self:createImage3 imageCache originalImage scaleNominatorX scaleDenominatorX scaleNominatorY scaleDenominatorY cached true))
(fn ImageScaleUtil.createImage3 [self imageCache originalImage scaleNominatorX scaleDenominatorX scaleNominatorY scaleDenominatorY cached mutable]
  (if (not (pick-values 1 (self.features:isFeature self.gameFeatureFactory.POST_IMAGE_LOADING_MODIFICATION)))
    (do
      (self.logUtil:putF self.NO_COPY self self.commonStrings.CONSTRUCTOR)
      originalImage)
    (do
      (var width (originalImage:getWidth))
      (var height (originalImage:getHeight))
      (var scaleX (/ scaleNominatorX scaleDenominatorX))
      (var scaleY (/ scaleNominatorY scaleDenominatorY))
      (var scaledImage (self.imageCopyUtil:createImageWH originalImage (java_int (* scaleX (+ width 0.0))) (java_int (* scaleY (+ height 0.0))) mutable))
      scaledImage)))
(fn ImageScaleUtil.scale2 [self originalImage originalImageArray ximageToShowArray unused scaleX scaleY maxScaleX maxScaleY]
  (self:scale originalImage originalImageArray ximageToShowArray unused scaleX scaleY maxScaleX maxScaleY true)
  (values))
(fn ImageScaleUtil.scale [self originalImage originalImageArray ximageToShowArray unused scaleX scaleY maxScaleX maxScaleY mutable]
  (var width (originalImage:getWidth))
  (var height (originalImage:getHeight))
  (var scaledImage (self.imageCopyUtil:createImageWH originalImage (java_int (* scaleX (+ width 0.0))) (java_int (* scaleY (+ height 0.0))) mutable))
  (tset originalImageArray 1 scaledImage))
(set ImageScaleUtil.instance_f (ImageScaleUtil.new))
ImageScaleUtil

