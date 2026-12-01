;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
(var ImageModifierUtil {})
(tset package.loaded "org.allbinary.media.image.ImageModifierUtil" ImageModifierUtil)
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
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var ColorModel (java_lazy "java.awt.image.ColorModel"))
(var WritableRaster (java_lazy "java.awt.image.WritableRaster"))
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var Anchor (java_lazy "org.allbinary.graphics.Anchor"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ImageCreationUtil (java_lazy "org.allbinary.media.image.ImageCreationUtil"))
(var ImageUtil (java_lazy "org.allbinary.media.image.ImageUtil"))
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
(set ImageModifierUtil.__index ImageModifierUtil)
(set ImageModifierUtil.className "ImageModifierUtil")
(set ImageModifierUtil.javaClassName "org.allbinary.media.image.ImageModifierUtil")
(fn ImageModifierUtil._init_fields [self]
  (set self.imageUtil (ImageUtil.getInstance))
  (set self.colorArray (java_typed_array "I" (java_new_array 0 1))))
(fn ImageModifierUtil._jinit [self]
  (ImageModifierUtil._init_fields self)
  self)
(fn ImageModifierUtil.new []
  (ImageModifierUtil._jinit (setmetatable {} ImageModifierUtil)))
(fn ImageModifierUtil.getInstanceOrCreate []
  ImageModifierUtil.instance_f)
(fn ImageModifierUtil.setBasicColorP [self basicColor] nil)
(fn ImageModifierUtil.setColor [self unusedOriginalImage image imageIndex basicColor]
  (var newBufferedImage (self.imageUtil:getBufferedImage image))
  (var r basicColor.red)
  (var g basicColor.green)
  (var b basicColor.blue)
  (var width (image:getWidth))
  (var height (image:getHeight))
  (var colorModel nil)
  (var dataElements nil)
  (var ax 0)
  (var rx 0)
  (var gx 0)
  (var bx 0)
  (for [index 0 (- width 1)]
    (for [index2 0 (- height 1)]
      (set colorModel (newBufferedImage:getColorModel))
      (set dataElements (: (newBufferedImage:getRaster) "getDataElements" index index2 nil))
      (set ax (colorModel:getAlpha dataElements))
      (set rx (colorModel:getRed dataElements))
      (set gx (colorModel:getGreen dataElements))
      (set bx (colorModel:getBlue dataElements))
      (if (or (or (not (rawequal rx 0)) (not (rawequal gx 0))) (not (rawequal bx 0)))
        (do
          (newBufferedImage:setRGB index index2 (bor (bor (bor (- (band (+ (lshift ax (band 24 31)) 0x80000000) 0xffffffff) 0x80000000) (- (band (+ (lshift r (band 16 31)) 0x80000000) 0xffffffff) 0x80000000)) (- (band (+ (lshift g (band 8 31)) 0x80000000) 0xffffffff) 0x80000000)) b)))))))
(fn ImageModifierUtil.changeColor [self unusedOriginalImage image imageIndex basicColor]
  (var newBufferedImage (self.imageUtil:getBufferedImage image))
  (var MAX 255.0)
  (var r (/ (+ basicColor.red 0.0) MAX))
  (var g (/ (+ basicColor.green 0.0) MAX))
  (var b (/ (+ basicColor.blue 0.0) MAX))
  (var width (image:getWidth))
  (var height (image:getHeight))
  (var colorModel nil)
  (var dataElements nil)
  (var ax 0)
  (var rx 0)
  (var gx 0)
  (var bx 0)
  (for [index 0 (- width 1)]
    (for [index2 0 (- height 1)]
      (set colorModel (newBufferedImage:getColorModel))
      (set dataElements (: (newBufferedImage:getRaster) "getDataElements" index index2 nil))
      (set ax (colorModel:getAlpha dataElements))
      (set rx (colorModel:getRed dataElements))
      (set gx (colorModel:getGreen dataElements))
      (set bx (colorModel:getBlue dataElements))
      (set rx (java_int (* rx r)))
      (set gx (java_int (* gx g)))
      (set bx (java_int (* bx b)))
      (newBufferedImage:setRGB index index2 (bor (bor (bor (- (band (+ (lshift ax (band 24 31)) 0x80000000) 0xffffffff) 0x80000000) (- (band (+ (lshift rx (band 16 31)) 0x80000000) 0xffffffff) 0x80000000)) (- (band (+ (lshift gx (band 8 31)) 0x80000000) 0xffffffff) 0x80000000)) bx)))))
(fn ImageModifierUtil.setAlpha [self unusedOriginalImage image imageIndex alphaInt]
  (var alpha alphaInt)
  (var newBufferedImage (self.imageUtil:getBufferedImage image))
  (var width (image:getWidth))
  (var height (image:getHeight))
  (var raster (newBufferedImage:getAlphaRaster))
  (for [index 0 (- width 1)]
    (for [index2 0 (- height 1)]
      (raster:getPixel index index2 self.colorArray)
      (tset self.colorArray 1 (band alpha (. self.colorArray 1)))
      (raster:setPixel index index2 self.colorArray))))
(fn ImageModifierUtil.getImageArray [self originalImageArray]
  (var (try_ok try_error try_value) (pcall (fn []
      (var newImageArray (java_new_array nil (or originalImageArray.n (length originalImageArray))))
      (var size (or newImageArray.n (length newImageArray)))
      (var originalImage nil)
      (for [index 0 (- size 1)]
        (set originalImage (. originalImageArray (+ index 1)))
        (var image (: (ImageCreationUtil.getInstance) "createImageWH" (originalImage:getWidth) (originalImage:getHeight)))
        (: (image:getGraphics) "drawImage" originalImage 0 0 Anchor.TOP_LEFT)
        (tset newImageArray (+ index 1) image))
      (do
        (values "__jreturn" newImageArray)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (PreLogUtil.putOE commonStrings.EXCEPTION self "getImageArray" e)
      originalImageArray)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(fn ImageModifierUtil.handleImage [self imageArray index image] nil)
(fn ImageModifierUtil.reset [self] nil)
(set ImageModifierUtil.instance_f (ImageModifierUtil.new))
ImageModifierUtil

