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
(var Bitmap (java_lazy "android.graphics.Bitmap"))
(var Canvas (java_lazy "android.graphics.Canvas"))
(var Matrix (java_lazy "android.graphics.Matrix"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
(var Anchor (java_lazy "org.allbinary.graphics.Anchor"))
(var ImageCache (java_lazy "org.allbinary.image.ImageCache"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var AndroidImageInterface (java_lazy "org.microemu.android.device.AndroidImageInterface"))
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
  (set self.anchor Anchor.TOP_LEFT)
  (set self.imageBasicArrayList (BasicArrayListD.new))
  (set self.scaledImageBasicArrayList (BasicArrayListD.new))
  (set self.scaleXBasicArrayList (BasicArrayListD.new))
  (set self.scaleYBasicArrayList (BasicArrayListD.new)))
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
  (var scaleX (/ scaleNominatorX scaleDenominatorX))
  (var scaleY (/ scaleNominatorY scaleDenominatorY))
  (self:createImage imageCache originalImage scaleX scaleY cached))
(fn ImageScaleUtil.createImage [self imageCache originalImage scaleX scaleY cached]
  (var originalAndroidImage originalImage)
  (var originalBitmap (originalAndroidImage:getBitmap))
  (var width (java_int (* (originalBitmap:getWidth) scaleX)))
  (var height (java_int (* (originalBitmap:getHeight) scaleY)))
  (var index (self.imageBasicArrayList:indexOf originalImage))
  (var alreadyAvailable false)
  (if (>= index 0)
    (do
      (var scaleX2Float (self.scaleXBasicArrayList:get index))
      (var scaleX2 (+ scaleX2Float 0.0))
      (var scaleY2Float (self.scaleYBasicArrayList:get index))
      (var scaleY2 (+ scaleY2Float 0.0))
      (if (and (rawequal scaleX2 scaleX) (rawequal scaleY2 scaleY))
        (do
          (set alreadyAvailable true)))))
  (if alreadyAvailable
    (do
      (self.scaledImageBasicArrayList:get index))
    (do
      (var scaledImage (self:getScaledImage imageCache originalImage scaleX scaleY width height cached))
      (self.imageBasicArrayList:add originalImage)
      (self.scaledImageBasicArrayList:add scaledImage)
      (self.scaleXBasicArrayList:add scaleX)
      (self.scaleYBasicArrayList:add scaleY)
      scaledImage)))
(fn ImageScaleUtil.getScaledImage [self imageCache originalImage scaleX scaleY width height cached]
  (var image NullImage.NULL_IMAGE)
  (if cached
    (do
      (set image (imageCache:get (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")) width height)))
    (do
      (set image (imageCache:get self.commonStrings.CREATE_IMAGE width height))))
  (if (image:isMutable)
    (do
      (var matrix (Matrix.new))
      (self:scale image matrix scaleX scaleY)
      (: (image:getGraphics) "drawImage" originalImage 0 0 self.anchor)
      image)
    (do
      (error ((. (require "java.lang.Exception") "new") "Not Mutable") 0)
      (values))))
(fn ImageScaleUtil.scale [self image matrix scaleX scaleY]
  (matrix:setScale scaleX scaleY)
  (var canvas (: image "getCanvas"))
  (canvas:concat matrix)
  (values))
(set ImageScaleUtil.instance_f (ImageScaleUtil.new))
ImageScaleUtil

