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
(var ImageRotationUtil {})
(tset package.loaded "org.allbinary.media.image.ImageRotationUtil" ImageRotationUtil)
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
(set ImageRotationUtil.__index ImageRotationUtil)
(set ImageRotationUtil.className "ImageRotationUtil")
(set ImageRotationUtil.javaClassName "org.allbinary.media.image.ImageRotationUtil")
(fn ImageRotationUtil._init_fields [self]
  (set self.playnUtil_pImageRotationUtil (HTMLPlaynUtil.getInstance)))
(fn ImageRotationUtil.getInstance []
  ImageRotationUtil.instance_f)
(fn ImageRotationUtil._jinit [self]
  (ImageRotationUtil._init_fields self)
  self)
(fn ImageRotationUtil.new [...]
  (var self (setmetatable {} ImageRotationUtil))
  (ImageRotationUtil._jinit self ...)
  self)
(fn ImageRotationUtil.rotateImage [self originalImage image totalAngle]
  (if (image:isMutable)
    (do
      (var htmlImage image)
      (var canvasImage (htmlImage:getImage))
      (var canvas (self.playnUtil_pImageRotationUtil:getCanvas canvasImage))
      (canvas:save)
      (canvas:clear)
      (canvas:translate (java_idiv (originalImage:getWidth) 2) (java_idiv (originalImage:getHeight) 2))
      (var image2 (self:rotateImageCanvasSurface originalImage image canvas totalAngle))
      (self:drawImage originalImage image canvas)
      (canvas:restore)
      image2)
    (do
      nil)))
(fn ImageRotationUtil.rotateImageCanvasSurfaceClear [self originalImage image canvasSurface totalAngle]
  (if (image:isMutable)
    (do
      (canvasSurface:translate (java_idiv (- (band (+ (- (pick-values 1 (originalImage:getWidth))) 0x80000000) 0xFFFFFFFF) 0x80000000) 2) (java_idiv (- (band (+ (- (pick-values 1 (originalImage:getHeight))) 0x80000000) 0xFFFFFFFF) 0x80000000) 2))
      (canvasSurface:clear)
      (canvasSurface:translate (java_idiv (originalImage:getWidth) 2) (java_idiv (originalImage:getHeight) 2))
      (self:rotateImageCanvasSurface originalImage image canvasSurface totalAngle))
    (do
      nil)))
(fn ImageRotationUtil.rotateImageCanvasSurface [self originalImage image canvasSurface totalAngle]
  (if (image:isMutable)
    (do
      (canvasSurface:rotate (math.rad totalAngle))
      image)
    (do
      nil)))
(fn ImageRotationUtil.drawImage [self originalImage image canvasSurface]
  (var originalPlayNImage nil)
  (if (originalImage:isMutable)
    (do
      (var originalHTMLImage originalImage)
      (set originalPlayNImage (originalHTMLImage:getImage)))
    (do
      (var originalHTMLImage originalImage)
      (set originalPlayNImage (originalHTMLImage:getImage))))
  (canvasSurface:draw originalPlayNImage (java_idiv (- (band (+ (- (pick-values 1 (originalImage:getWidth))) 0x80000000) 0xFFFFFFFF) 0x80000000) 2) (java_idiv (- (band (+ (- (pick-values 1 (originalImage:getHeight))) 0x80000000) 0xFFFFFFFF) 0x80000000) 2))
  (values))
(fn ImageRotationUtil.createRotatedImage [self originalImage rotationInDegrees]
  (var image (: (ImageCreationUtil.getInstance) "createImageWH" (originalImage:getWidth) (originalImage:getHeight)))
  (var rotatedImage (self:rotateImage originalImage image rotationInDegrees))
  (if (rawequal rotatedImage nil)
    (do
      (error ((. (require "java.lang.Exception") "new") "Not Mutable") 0)))
  rotatedImage)
(set ImageRotationUtil.instance_f (ImageRotationUtil.new))
ImageRotationUtil

