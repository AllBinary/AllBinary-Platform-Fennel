;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2023 AllBinary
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
(var ImageJ2MEScaleUtil {})
(tset package.loaded "org.allbinary.media.image.ImageJ2MEScaleUtil" ImageJ2MEScaleUtil)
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
(set ImageJ2MEScaleUtil.__index ImageJ2MEScaleUtil)
(set ImageJ2MEScaleUtil.className "ImageJ2MEScaleUtil")
(set ImageJ2MEScaleUtil.javaClassName "org.allbinary.media.image.ImageJ2MEScaleUtil")
(fn ImageJ2MEScaleUtil.getInstance []
  ImageJ2MEScaleUtil.instance_f)
(fn ImageJ2MEScaleUtil._jinit [self]
  self)
(fn ImageJ2MEScaleUtil.new [...]
  (var self (setmetatable {} ImageJ2MEScaleUtil))
  (ImageJ2MEScaleUtil._jinit self ...)
  self)
(fn ImageJ2MEScaleUtil.scaleArray [self images width height]
  (var scaledImages (java_new_array nil (or images.n (length images))))
  (do
    (var index (or images.n (length images)))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (tset scaledImages (+ index 1) (self:scale (. images (+ index 1)) width height))))
  scaledImages)
(fn ImageJ2MEScaleUtil.scale [self image width height]
  (var sourceWidth (image:getWidth))
  (var sourceHeight (image:getHeight))
  (var originalData (java_typed_array "I" (java_new_array 0 (* (image:getWidth) (image:getHeight)))))
  (image:getRGB originalData 0 (image:getWidth) 0 0 (image:getWidth) (image:getHeight))
  (var scaledData (java_typed_array "I" (java_new_array 0 (* width height))))
  (var heightRatioFactor (java_idiv (* 8 sourceHeight) height))
  (var widthRatioFactor (java_idiv (* 8 sourceWidth) width))
  (var scaledIndex (- (or scaledData.n (length scaledData)) 1))
  (var dx 0)
  (var dy 0)
  (do
    (var index height)
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (set dy (// (* index heightRatioFactor) (lshift 1 3)))
      (do
        (var index2 width)
        (while (>= ((fn []
      (set index2 (- index2 1))
      index2)) 0)
          (set dx (// (* index2 widthRatioFactor) (lshift 1 3)))
          (tset scaledData (+ ((fn []
      (var value scaledIndex)
      (set scaledIndex (- value 1))
      value)) 1) (. originalData (+ (+ (* sourceWidth dy) dx) 1)))))))
  (var scaledImage (Image.createRGBImage scaledData width height true))
  scaledImage)
(set ImageJ2MEScaleUtil.instance_f (ImageJ2MEScaleUtil.new))
ImageJ2MEScaleUtil

