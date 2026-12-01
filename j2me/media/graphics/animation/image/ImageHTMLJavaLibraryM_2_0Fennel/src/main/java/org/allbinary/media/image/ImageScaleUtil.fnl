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
(var ImageCache (java_lazy "org.allbinary.image.ImageCache"))
(var PlaynImmutableImage (java_lazy "org.microemu.device.playn.PlaynImmutableImage"))
(var PlaynMutableImage (java_lazy "org.microemu.device.playn.PlaynMutableImage"))
(var Canvas (java_lazy "playn.core.Canvas"))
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
  (set self.playnUtil (HTMLPlaynUtil.getInstance)))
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
  (self:createImageInternal originalImage scaleX scaleY))
(fn ImageScaleUtil.createImageInternal [self originalImage scaleX scaleY]
  (var image (: (ImageCreationUtil.getInstance) "createImageWH" (java_int (* (originalImage:getWidth) scaleX)) (java_int (* (originalImage:getHeight) scaleY))))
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
      (var canvas (self.playnUtil:getCanvas canvasImage))
      (canvas:drawScale originalPlayNImage 0 0 (image:getWidth) (image:getHeight) 0 0 (originalImage:getWidth) (originalImage:getHeight))
      image)
    (do
      (error ((. (require "java.lang.Exception") "new") "Not Mutable") 0)
      (values))))
(set ImageScaleUtil.instance_f (ImageScaleUtil.new))
ImageScaleUtil

