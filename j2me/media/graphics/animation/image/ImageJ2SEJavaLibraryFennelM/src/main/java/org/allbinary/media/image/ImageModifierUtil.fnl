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
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set ImageModifierUtil.__index ImageModifierUtil)
(set ImageModifierUtil.className "ImageModifierUtil")
(set ImageModifierUtil.javaClassName "org.allbinary.media.image.ImageModifierUtil")
(fn ImageModifierUtil._init_fields [self]
  (set self.imageUtil_pImageModifierUtil (ImageUtil.getInstance))
  (set self.colorArray_pImageModifierUtil (java_typed_array "I" (java_new_array 0 1))))
(fn ImageModifierUtil._jinit [self]
  (ImageModifierUtil._init_fields self)
  self)
(fn ImageModifierUtil.new []
  (ImageModifierUtil._jinit (setmetatable {} ImageModifierUtil)))
(fn ImageModifierUtil.getInstanceOrCreate []
  ImageModifierUtil.instance_f)
(fn ImageModifierUtil.setBasicColorP [self basicColor] nil)
(fn ImageModifierUtil.setColor [self unusedOriginalImage image imageIndex basicColor]
  (var newBufferedImage (self.imageUtil_pImageModifierUtil:getBufferedImage image))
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
  (var newBufferedImage (self.imageUtil_pImageModifierUtil:getBufferedImage image))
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
  (var alpha (- (band (+ alphaInt 0x80) 0xFF) 0x80))
  (var newBufferedImage (self.imageUtil_pImageModifierUtil:getBufferedImage image))
  (var width (image:getWidth))
  (var height (image:getHeight))
  (var raster (newBufferedImage:getAlphaRaster))
  (for [index 0 (- width 1)]
    (for [index2 0 (- height 1)]
      (raster:getPixel index index2 self.colorArray_pImageModifierUtil)
      (tset self.colorArray_pImageModifierUtil 1 (band alpha (. self.colorArray_pImageModifierUtil 1)))
      (raster:setPixel index index2 self.colorArray_pImageModifierUtil))))
(fn ImageModifierUtil.getImageArray [self originalImageArray]
  (var jf_ret_33 false)
  (var jf_val_33 nil)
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
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (PreLogUtil.putOE commonStrings.EXCEPTION self "getImageArray" e)
          (set jf_ret_33 true) (set jf_val_33 originalImageArray)))))
  (if jf_ret_33 jf_val_33
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn ImageModifierUtil.handleImage [self imageArray index image] nil)
(fn ImageModifierUtil.reset [self] nil)
(set ImageModifierUtil.instance_f (ImageModifierUtil.new))
ImageModifierUtil

