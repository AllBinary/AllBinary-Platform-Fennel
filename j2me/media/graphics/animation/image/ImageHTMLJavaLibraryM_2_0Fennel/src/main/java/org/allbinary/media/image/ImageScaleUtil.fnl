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
(var ImageCache (java_lazy "org.allbinary.image.ImageCache"))
(var PlaynImmutableImage (java_lazy "org.microemu.device.playn.PlaynImmutableImage"))
(var PlaynMutableImage (java_lazy "org.microemu.device.playn.PlaynMutableImage"))
(var CoreCanvas (java_lazy "playn.core.CoreCanvas"))
(var CoreImage (java_lazy "playn.core.CoreImage"))
(var ImageImpl (java_lazy "playn.core.ImageImpl"))
(var HTMLPlaynUtil (java_lazy "playn.html.HTMLPlaynUtil"))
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
(set ImageScaleUtil.__index ImageScaleUtil)
(set ImageScaleUtil.className "ImageScaleUtil")
(set ImageScaleUtil.javaClassName "org.allbinary.media.image.ImageScaleUtil")
(fn ImageScaleUtil._init_fields [self]
  (set self.playnUtil_pImageScaleUtil (HTMLPlaynUtil.getInstance)))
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
  (self:createImageInternal originalImage scaleX scaleY))
(fn ImageScaleUtil.createImageInternal [self originalImage scaleX scaleY]
  (var scaleX scaleX)
  (var scaleY scaleY)
  (set scaleX (+ scaleX 0.0))
  (set scaleY (+ scaleY 0.0))
  (var image (: (ImageCreationUtil.getInstance) "createImageWH" (java_int (* (+ (originalImage:getWidth) 0.0) scaleX)) (java_int (* (+ (originalImage:getHeight) 0.0) scaleY))))
  (if (image:isMutable)
    (do
      (var originalPlayNImage nil)
      (if (originalImage:isMutable)
        (do
          (var originalHTMLImage originalImage)
          (set originalPlayNImage (originalHTMLImage:getImage)))
        (do
          (var originalHTMLImage originalImage)
          (set originalPlayNImage (originalHTMLImage:getImage))))
      (var htmlImage image)
      (var canvasImage (htmlImage:getImage))
      (var canvas (self.playnUtil_pImageScaleUtil:getCanvas canvasImage))
      (canvas:drawScale originalPlayNImage 0 0 (image:getWidth) (image:getHeight) 0 0 (originalImage:getWidth) (originalImage:getHeight))
      image)
    (do
      (error ((. (require "java.lang.Exception") "new") "Not Mutable") 0)
      (values))))
(set ImageScaleUtil.instance_f (ImageScaleUtil.new))
ImageScaleUtil

