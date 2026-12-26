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
(var ImageCopyUtil {})
(tset package.loaded "org.allbinary.media.image.ImageCopyUtil" ImageCopyUtil)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var GameFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.GameFeatureFactory"))
(var Anchor (java_lazy "org.allbinary.graphics.Anchor"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ImageCreationUtil (java_lazy "org.allbinary.media.image.ImageCreationUtil"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set ImageCopyUtil.__index ImageCopyUtil)
(set ImageCopyUtil.className "ImageCopyUtil")
(set ImageCopyUtil.javaClassName "org.allbinary.media.image.ImageCopyUtil")
(fn ImageCopyUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pImageCopyUtil (CommonStrings.getInstance))
  (set self.imageCreationUtil_pImageCopyUtil (ImageCreationUtil.getInstance))
  (set self.anchor_pImageCopyUtil Anchor.TOP_LEFT)
  (set self.gameFeatureFactory_pImageCopyUtil (GameFeatureFactory.getInstance))
  (set self.features_pImageCopyUtil (Features.getInstance))
  (set self.NO_COPY_pImageCopyUtil "J2ME does not need to copy images after initial loading"))
(fn ImageCopyUtil.getInstance []
  ImageCopyUtil.instance_f)
(fn ImageCopyUtil._jinit [self]
  (ImageCopyUtil._init_fields self)
  self)
(fn ImageCopyUtil.new [...]
  (var self (setmetatable {} ImageCopyUtil))
  (ImageCopyUtil._jinit self ...)
  self)
(fn ImageCopyUtil.createImageForRotation [self originalImage]
  (self:createImage originalImage))
(fn ImageCopyUtil.createImage [self originalImage]
  (if (not (pick-values 1 (self.features_pImageCopyUtil:isFeature self.gameFeatureFactory_pImageCopyUtil.POST_IMAGE_LOADING_MODIFICATION)))
    (do
      (self.logUtil:put self.NO_COPY_pImageCopyUtil self self.commonStrings_pImageCopyUtil.CONSTRUCTOR ((. (require "java.lang.Exception") "new")))
      originalImage)
    (do
      (var image (self.imageCreationUtil_pImageCopyUtil:createImageWH (originalImage:getWidth) (originalImage:getHeight)))
      (if (image:isMutable)
        (do
          (: (image:getGraphics) "drawImage" originalImage 0 0 self.anchor_pImageCopyUtil)
          image)
        (do
          (error ((. (require "java.lang.Exception") "new") "Not Mutable") 0)
          (values))))))
(fn ImageCopyUtil.createImageScale [self originalImage canvasScale resize]
  (var canvasScale canvasScale)
  (set canvasScale (+ canvasScale 0.0))
  (if (not (pick-values 1 (self.features_pImageCopyUtil:isFeature self.gameFeatureFactory_pImageCopyUtil.POST_IMAGE_LOADING_MODIFICATION)))
    (do
      (self.logUtil:put self.NO_COPY_pImageCopyUtil self self.commonStrings_pImageCopyUtil.CONSTRUCTOR ((. (require "java.lang.Exception") "new")))
      originalImage)
    (do
      (var newWidth (java_int (* (+ (originalImage:getWidth) 0.0) canvasScale)))
      (var newHeight (java_int (* (+ (originalImage:getHeight) 0.0) canvasScale)))
      (if resize
        (do
          (if (< newWidth newHeight)
            (do
              (set newWidth newHeight)))
          (if (< newHeight newWidth)
            (do
              (set newHeight newWidth)))))
      (var image (self.imageCreationUtil_pImageCopyUtil:createImageWH newWidth newHeight))
      (if (image:isMutable)
        (do
          (var halfWidthDelta (java_idiv (- (band (+ (- newWidth (originalImage:getWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000) 2))
          (var halfHeightDelta (java_idiv (- (band (+ (- newHeight (originalImage:getHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000) 2))
          (var graphics (image:getGraphics))
          (graphics:drawImage originalImage halfWidthDelta halfHeightDelta self.anchor_pImageCopyUtil)
          image)
        (do
          (error ((. (require "java.lang.Exception") "new") "Not Mutable") 0)
          (values))))))
(set ImageCopyUtil.instance_f (ImageCopyUtil.new))
ImageCopyUtil

