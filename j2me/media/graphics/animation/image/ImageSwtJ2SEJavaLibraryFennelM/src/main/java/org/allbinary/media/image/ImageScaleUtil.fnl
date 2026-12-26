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
(var GameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFactory"))
(var ImageCache (java_lazy "org.allbinary.image.ImageCache"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ImageCopyUtil (java_lazy "org.allbinary.media.image.ImageCopyUtil"))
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
(set ImageScaleUtil.__index ImageScaleUtil)
(set ImageScaleUtil.className "ImageScaleUtil")
(set ImageScaleUtil.javaClassName "org.allbinary.media.image.ImageScaleUtil")
(fn ImageScaleUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pImageScaleUtil (CommonStrings.getInstance))
  (set self.imageCopyUtil_pImageScaleUtil (ImageCopyUtil.getInstance))
  (set self.gameFeatureFactory_pImageScaleUtil (GameFeatureFactory.getInstance))
  (set self.features_pImageScaleUtil (Features.getInstance))
  (set self.NO_COPY_pImageScaleUtil "SWT should not copy images after initial loading as the alpha is not honored"))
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
  (var scaleNominatorX scaleNominatorX)
  (var scaleDenominatorX scaleDenominatorX)
  (var scaleNominatorY scaleNominatorY)
  (var scaleDenominatorY scaleDenominatorY)
  (set scaleNominatorX (+ scaleNominatorX 0.0))
  (set scaleDenominatorX (+ scaleDenominatorX 0.0))
  (set scaleNominatorY (+ scaleNominatorY 0.0))
  (set scaleDenominatorY (+ scaleDenominatorY 0.0))
  (self:createImage3 imageCache originalImage scaleNominatorX scaleDenominatorX scaleNominatorY scaleDenominatorY cached true))
(fn ImageScaleUtil.createImage3 [self imageCache originalImage scaleNominatorX scaleDenominatorX scaleNominatorY scaleDenominatorY cached mutable]
  (var scaleNominatorX scaleNominatorX)
  (var scaleDenominatorX scaleDenominatorX)
  (var scaleNominatorY scaleNominatorY)
  (var scaleDenominatorY scaleDenominatorY)
  (set scaleNominatorX (+ scaleNominatorX 0.0))
  (set scaleDenominatorX (+ scaleDenominatorX 0.0))
  (set scaleNominatorY (+ scaleNominatorY 0.0))
  (set scaleDenominatorY (+ scaleDenominatorY 0.0))
  (if (not (pick-values 1 (self.features_pImageScaleUtil:isFeature self.gameFeatureFactory_pImageScaleUtil.POST_IMAGE_LOADING_MODIFICATION)))
    (do
      (self.logUtil:putF self.NO_COPY_pImageScaleUtil self self.commonStrings_pImageScaleUtil.CONSTRUCTOR)
      originalImage)
    (do
      (var width (originalImage:getWidth))
      (var height (originalImage:getHeight))
      (var scaleX (/ scaleNominatorX scaleDenominatorX))
      (var scaleY (/ scaleNominatorY scaleDenominatorY))
      (var scaledImage (self.imageCopyUtil_pImageScaleUtil:createImageWH originalImage (java_int (* scaleX (+ width 0.0))) (java_int (* scaleY (+ height 0.0))) mutable))
      scaledImage)))
(fn ImageScaleUtil.scale2 [self originalImage originalImageArray ximageToShowArray unused scaleX scaleY maxScaleX maxScaleY]
  (var scaleX scaleX)
  (var scaleY scaleY)
  (var maxScaleX maxScaleX)
  (var maxScaleY maxScaleY)
  (set scaleX (+ scaleX 0.0))
  (set scaleY (+ scaleY 0.0))
  (set maxScaleX (+ maxScaleX 0.0))
  (set maxScaleY (+ maxScaleY 0.0))
  (self:scale originalImage originalImageArray ximageToShowArray unused scaleX scaleY maxScaleX maxScaleY true)
  (values))
(fn ImageScaleUtil.scale [self originalImage originalImageArray ximageToShowArray unused scaleX scaleY maxScaleX maxScaleY mutable]
  (var scaleX scaleX)
  (var scaleY scaleY)
  (var maxScaleX maxScaleX)
  (var maxScaleY maxScaleY)
  (set scaleX (+ scaleX 0.0))
  (set scaleY (+ scaleY 0.0))
  (set maxScaleX (+ maxScaleX 0.0))
  (set maxScaleY (+ maxScaleY 0.0))
  (var width (originalImage:getWidth))
  (var height (originalImage:getHeight))
  (var scaledImage (self.imageCopyUtil_pImageScaleUtil:createImageWH originalImage (java_int (* scaleX (+ width 0.0))) (java_int (* scaleY (+ height 0.0))) mutable))
  (tset originalImageArray 1 scaledImage))
(set ImageScaleUtil.instance_f (ImageScaleUtil.new))
ImageScaleUtil

