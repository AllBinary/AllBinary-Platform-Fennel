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
(var Graphics2D (java_lazy "java.awt.Graphics2D"))
(var AffineTransform (java_lazy "java.awt.geom.AffineTransform"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var ImageCache (java_lazy "org.allbinary.image.ImageCache"))
(var ImageCreationUtil (java_lazy "org.allbinary.media.image.ImageCreationUtil"))
(var ImageJ2SEUtil (java_lazy "org.allbinary.media.image.ImageJ2SEUtil"))
(var ImageUtil (java_lazy "org.allbinary.media.image.ImageUtil"))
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
  (set self.imageUtil (ImageUtil.getInstance))
  (set self.imageJ2SEUtil (ImageJ2SEUtil.getInstance))
  (set self.imageCreationUtil (ImageCreationUtil.getInstance)))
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
  (var width (originalImage:getWidth))
  (var height (originalImage:getHeight))
  (var scaleX (/ scaleNominatorX scaleDenominatorX))
  (var scaleY (/ scaleNominatorY scaleDenominatorY))
  (var image nil)
  (if cached
    (do
      (set image (imageCache:get (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")) (java_int (* (+ width 0.0) scaleX)) (java_int (* (+ height 0.0) scaleY)))))
    (do
      (set image (imageCache:get "createImage" (java_int (* (+ width 0.0) scaleX)) (java_int (* (+ height 0.0) scaleY))))))
  (self:scale originalImage image scaleX scaleY true)
  image)
(fn ImageScaleUtil.scale2 [self originalImage originalImageArray ximageToShowArray unused scaleX scaleY maxScaleX maxScaleY]
  (if (or (> (* maxScaleX (originalImage:getWidth)) (: (. originalImageArray 1) "getWidth")) (> (* maxScaleY (originalImage:getHeight)) (: (. originalImageArray 1) "getHeight")))
    (do
      (tset originalImageArray 1 (self.imageCreationUtil:createImage (originalImage:getWidth) (originalImage:getHeight) maxScaleX maxScaleY))))
  (self:scale originalImage (. originalImageArray 1) scaleX scaleY false)
  (values))
(fn ImageScaleUtil.scale [self originalImage newMaxSizeImage scaleX scaleY clear]
  (var bufferedImage (self.imageUtil:getBufferedImage originalImage))
  (var newBufferedImage (self.imageUtil:getBufferedImage newMaxSizeImage))
  (var at (AffineTransform.getScaleInstance scaleX scaleY))
  (var g (newBufferedImage:createGraphics))
  (if clear
    (do
      (g:setBackground self.imageJ2SEUtil.TRANSPARENT_COLOR)
      (g:clearRect 0 0 (newBufferedImage:getWidth) (newBufferedImage:getHeight))))
  (g:drawRenderedImage bufferedImage at)
  (g:dispose)
  (values))
(set ImageScaleUtil.instance_f (ImageScaleUtil.new))
ImageScaleUtil

