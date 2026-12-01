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
(var ImageUtil {})
(tset package.loaded "org.allbinary.media.image.ImageUtil" ImageUtil)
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
(var GraphicsConfiguration (java_lazy "java.awt.GraphicsConfiguration"))
(var GraphicsDevice (java_lazy "java.awt.GraphicsDevice"))
(var GraphicsEnvironment (java_lazy "java.awt.GraphicsEnvironment"))
(var Transparency (java_lazy "java.awt.Transparency"))
(var AffineTransform (java_lazy "java.awt.geom.AffineTransform"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var J2SEImmutableImage (java_lazy "org.microemu.device.j2se.J2SEImmutableImage"))
(var J2SEMutableImage (java_lazy "org.microemu.device.j2se.J2SEMutableImage"))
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
(set ImageUtil.__index ImageUtil)
(set ImageUtil.className "ImageUtil")
(set ImageUtil.javaClassName "org.allbinary.media.image.ImageUtil")
(fn ImageUtil._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.IIOIMAGE_POOL_NAME "IIOIMAGE_POOL_NAME")
  (set self.CREATE_BUFFERED_IMAGE "createBufferedImage"))
(fn ImageUtil.getInstance []
  ImageUtil.instance_f)
(fn ImageUtil._jinit [self]
  (ImageUtil._init_fields self)
  self)
(fn ImageUtil.new [...]
  (var self (setmetatable {} ImageUtil))
  (ImageUtil._jinit self ...)
  self)
(fn ImageUtil.getDefaultConfiguration [self]
  (var ge (GraphicsEnvironment.getLocalGraphicsEnvironment))
  (var gd (ge:getDefaultScreenDevice))
  (gd:getDefaultConfiguration))
(fn ImageUtil.create [self width height]
  (var graphicsConfiguration (self:getDefaultConfiguration))
  (graphicsConfiguration:createCompatibleImage width height Transparency.TRANSLUCENT))
(fn ImageUtil.createBufferedImageForResize [self bufferedImageArray percent scale]
  (var size (or bufferedImageArray.n (length bufferedImageArray)))
  (var scaledBufferedImageArray (java_new_array nil size))
  (var bufferedImage nil)
  (for [index 0 (- size 1)]
    (set bufferedImage (. bufferedImageArray (+ index 1)))
    (var newWidth (java_int (/ (* (bufferedImage:getWidth) percent) 100)))
    (var newHeight (java_int (/ (* (bufferedImage:getHeight) percent) 100)))
    (tset scaledBufferedImageArray (+ index 1) (self:createBufferedImage bufferedImage newWidth newHeight scale)))
  scaledBufferedImageArray)
(fn ImageUtil.createBufferedImage2 [self bufferedImageArray percent scale]
  (var size (or bufferedImageArray.n (length bufferedImageArray)))
  (var scaledBufferedImageArray (java_new_array nil size))
  (var bufferedImage nil)
  (for [index 0 (- size 1)]
    (set bufferedImage (. bufferedImageArray (+ index 1)))
    (var newWidth (java_int (* (bufferedImage:getWidth) percent)))
    (var newHeight (java_int (* (bufferedImage:getHeight) percent)))
    (tset scaledBufferedImageArray (+ index 1) (self:createBufferedImage bufferedImage newWidth newHeight scale)))
  scaledBufferedImageArray)
(fn ImageUtil.createBufferedImage3 [self bufferedImageArray width height scale]
  (var size (or bufferedImageArray.n (length bufferedImageArray)))
  (var scaledBufferedImageArray (java_new_array nil size))
  (for [index 0 (- size 1)]
    (tset scaledBufferedImageArray (+ index 1) (self:createBufferedImage (. bufferedImageArray (+ index 1)) width height scale)))
  scaledBufferedImageArray)
(fn ImageUtil.createBufferedImageForSave [self bufferedImage newWidth newHeight]
  (self:createBufferedImage bufferedImage newWidth newHeight true))
(fn ImageUtil.createBufferedImage [self bufferedImage newWidth newHeight scale]
  (self:createBufferedImageAllowTranslate bufferedImage newWidth newHeight scale false))
(fn ImageUtil.createBufferedImageAllowTranslate [self bufferedImage newWidth newHeight scale allowTranslate]
  (var width (bufferedImage:getWidth))
  (var height (bufferedImage:getHeight))
  (var d_newWidth (+ newWidth 0.0))
  (var d_newHeight (+ newHeight 0.0))
  (var widthRatio (/ d_newWidth width))
  (var heightRatio (/ d_newHeight height))
  (var ratioX 1.0)
  (var ratioY 1.0)
  (if scale
    (do
      (set ratioX widthRatio)
      (set ratioY heightRatio)))
  (var affineTransform (AffineTransform.getScaleInstance ratioX ratioY))
  (if (and (not scale) allowTranslate)
    (do
      (var dx (/ (- (+ newWidth 0.0) width) 2.0))
      (var dy (/ (- (+ newHeight 0.0) height) 2.0))
      (affineTransform:translate dx dy)))
  (var newBufferedImage (BufferedImage.new newWidth newHeight BufferedImage.TYPE_INT_ARGB_PRE))
  (var graphics (newBufferedImage:createGraphics))
  (graphics:drawRenderedImage bufferedImage affineTransform)
  newBufferedImage)
(fn ImageUtil.createBufferedImageWithLargerCanvas [self bufferedImage newWidth newHeight]
  (var width (bufferedImage:getWidth))
  (var height (bufferedImage:getHeight))
  (var d_newWidth (+ newWidth 0.0))
  (var d_newHeight (+ newHeight 0.0))
  (var widthRatio (/ d_newWidth width))
  (var heightRatio (/ d_newHeight height))
  (var dx2 (java_int (- (+ newWidth 0.0) width)))
  (var dy2 (java_int (- (+ newHeight 0.0) height)))
  (var dx (java_idiv dx2 2))
  (var dy (java_idiv dy2 2))
  (var dx4 (java_idiv dx2 4))
  (var dy4 (java_idiv dy2 4))
  (var newBufferedImage (BufferedImage.new newWidth newHeight BufferedImage.TYPE_INT_ARGB_PRE))
  (var graphics (newBufferedImage:createGraphics))
  (graphics:drawImage bufferedImage dx4 dy4 nil)
  newBufferedImage)
(fn ImageUtil.convertToBufferedImage [self toolkitImage]
  (if (rawequal toolkitImage nil)
    (do
      nil)
    (do
      (var bufferedImage (BufferedImage.new (toolkitImage:getWidth nil) (toolkitImage:getHeight nil) BufferedImage.TYPE_INT_ARGB))
      (var g2d (bufferedImage:createGraphics))
      (g2d:drawImage toolkitImage 0 0 nil)
      (g2d:dispose)
      bufferedImage)))
(fn ImageUtil.getBufferedImage [self image]
  (var bufferedImage nil)
  (if (image:isMutable)
    (do
      (var j2seImage image)
      (set bufferedImage (j2seImage:getImage)))
    (do
      (var j2seImage image)
      (set bufferedImage (j2seImage:getImage))))
  bufferedImage)
(fn ImageUtil.toString [self bufferedImage]
  (var commonLabels (CommonLabels.getInstance))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append " BufferedImage -")
  (stringBuffer:append commonLabels.WIDTH_LABEL)
  (stringBuffer:appendint (java_int (bufferedImage:getWidth)))
  (stringBuffer:append commonLabels.HEIGHT_LABEL)
  (stringBuffer:appendint (java_int (bufferedImage:getHeight)))
  (stringBuffer:append " Type: ")
  (stringBuffer:appendint (java_int (bufferedImage:getType)))
  (tostring stringBuffer))
(set ImageUtil.instance_f (ImageUtil.new))
ImageUtil

