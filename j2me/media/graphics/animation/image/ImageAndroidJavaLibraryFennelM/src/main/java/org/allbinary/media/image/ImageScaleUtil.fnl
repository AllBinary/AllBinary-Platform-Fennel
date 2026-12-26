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
  (set self.anchor_pImageScaleUtil Anchor.TOP_LEFT)
  (set self.imageBasicArrayList_pImageScaleUtil (BasicArrayListD.new))
  (set self.scaledImageBasicArrayList_pImageScaleUtil (BasicArrayListD.new))
  (set self.scaleXBasicArrayList_pImageScaleUtil (BasicArrayListD.new))
  (set self.scaleYBasicArrayList_pImageScaleUtil (BasicArrayListD.new)))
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
  (var scaleX (/ scaleNominatorX scaleDenominatorX))
  (var scaleY (/ scaleNominatorY scaleDenominatorY))
  (self:createImage imageCache originalImage scaleX scaleY cached))
(fn ImageScaleUtil.createImage [self imageCache originalImage scaleX scaleY cached]
  (var scaleX scaleX)
  (var scaleY scaleY)
  (set scaleX (+ scaleX 0.0))
  (set scaleY (+ scaleY 0.0))
  (var originalAndroidImage originalImage)
  (var originalBitmap (originalAndroidImage:getBitmap))
  (var width (java_int (* (originalBitmap:getWidth) scaleX)))
  (var height (java_int (* (originalBitmap:getHeight) scaleY)))
  (var index (self.imageBasicArrayList_pImageScaleUtil:indexOf originalImage))
  (var alreadyAvailable false)
  (if (>= index 0)
    (do
      (var scaleX2Float (self.scaleXBasicArrayList_pImageScaleUtil:get index))
      (var scaleX2 (+ scaleX2Float 0.0))
      (var scaleY2Float (self.scaleYBasicArrayList_pImageScaleUtil:get index))
      (var scaleY2 (+ scaleY2Float 0.0))
      (if (and (rawequal scaleX2 scaleX) (rawequal scaleY2 scaleY))
        (do
          (set alreadyAvailable true)))))
  (if alreadyAvailable
    (do
      (self.scaledImageBasicArrayList_pImageScaleUtil:get index))
    (do
      (var scaledImage (self:getScaledImage imageCache originalImage scaleX scaleY width height cached))
      (self.imageBasicArrayList_pImageScaleUtil:add originalImage)
      (self.scaledImageBasicArrayList_pImageScaleUtil:add scaledImage)
      (self.scaleXBasicArrayList_pImageScaleUtil:add scaleX)
      (self.scaleYBasicArrayList_pImageScaleUtil:add scaleY)
      scaledImage)))
(fn ImageScaleUtil.getScaledImage [self imageCache originalImage scaleX scaleY width height cached]
  (var scaleX scaleX)
  (var scaleY scaleY)
  (set scaleX (+ scaleX 0.0))
  (set scaleY (+ scaleY 0.0))
  (var image NullImage.NULL_IMAGE)
  (if cached
    (do
      (set image (imageCache:get (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")) width height)))
    (do
      (set image (imageCache:get self.commonStrings_pImageScaleUtil.CREATE_IMAGE width height))))
  (if (image:isMutable)
    (do
      (var matrix (Matrix.new))
      (self:scale image matrix scaleX scaleY)
      (: (image:getGraphics) "drawImage" originalImage 0 0 self.anchor_pImageScaleUtil)
      image)
    (do
      (error ((. (require "java.lang.Exception") "new") "Not Mutable") 0)
      (values))))
(fn ImageScaleUtil.scale [self image matrix scaleX scaleY]
  (var scaleX scaleX)
  (var scaleY scaleY)
  (set scaleX (+ scaleX 0.0))
  (set scaleY (+ scaleY 0.0))
  (matrix:setScale scaleX scaleY)
  (var canvas (: image "getCanvas"))
  (canvas:concat matrix)
  (values))
(set ImageScaleUtil.instance_f (ImageScaleUtil.new))
ImageScaleUtil

