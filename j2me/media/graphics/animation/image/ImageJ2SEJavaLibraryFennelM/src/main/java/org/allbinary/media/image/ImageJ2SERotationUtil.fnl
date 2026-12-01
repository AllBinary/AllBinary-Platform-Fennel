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
(var ImageJ2SERotationUtil {})
(tset package.loaded "org.allbinary.media.image.ImageJ2SERotationUtil" ImageJ2SERotationUtil)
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
(var Image (java_lazy "java.awt.Image"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var ImageJ2SEUtil (java_lazy "org.allbinary.media.image.ImageJ2SEUtil"))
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
(set ImageJ2SERotationUtil.__index ImageJ2SERotationUtil)
(set ImageJ2SERotationUtil.className "ImageJ2SERotationUtil")
(set ImageJ2SERotationUtil.javaClassName "org.allbinary.media.image.ImageJ2SERotationUtil")
(fn ImageJ2SERotationUtil._init_fields [self]
  (set self.imageUtil (ImageUtil.getInstance))
  (set self.imageJ2SEUtil (ImageJ2SEUtil.getInstance))
  (set self.TWO_PIE (* 2 (. (require "java.lang.Math") "PI"))))
(fn ImageJ2SERotationUtil.getInstance []
  ImageJ2SERotationUtil.instance_f)
(fn ImageJ2SERotationUtil._jinit [self]
  (ImageJ2SERotationUtil._init_fields self)
  self)
(fn ImageJ2SERotationUtil.new [...]
  (var self (setmetatable {} ImageJ2SERotationUtil))
  (ImageJ2SERotationUtil._jinit self ...)
  self)
(fn ImageJ2SERotationUtil.getRotatedImage [self bufferedImage totalAngle]
  (self:getRotatedImageRadians bufferedImage (/ (* self.TWO_PIE (+ totalAngle 0.0)) 360.0)))
(fn ImageJ2SERotationUtil.getRotatedImageRadians [self bufferedImage radians]
  (var newBufferedImage (self.imageUtil:create (bufferedImage:getWidth nil) (bufferedImage:getHeight nil)))
  (self:drawRotatedImageRadians bufferedImage newBufferedImage (newBufferedImage:createGraphics) radians))
(fn ImageJ2SERotationUtil.drawRotatedImageRadians [self bufferedImage newBufferedImage g radians]
  (g:rotate radians (/ (newBufferedImage:getWidth nil) 2) (/ (newBufferedImage:getHeight nil) 2))
  (g:drawImage bufferedImage 0 0 (bufferedImage:getWidth nil) (bufferedImage:getHeight nil) nil)
  (g:dispose)
  newBufferedImage)
(fn ImageJ2SERotationUtil.rotateImage [self bufferedImage newBufferedImage totalAngle]
  (var g (newBufferedImage:createGraphics))
  (g:setBackground self.imageJ2SEUtil.TRANSPARENT_COLOR)
  (g:clearRect 0 0 (newBufferedImage:getWidth) (newBufferedImage:getHeight))
  (self:drawRotatedImageRadians bufferedImage newBufferedImage g (/ (* self.TWO_PIE (+ totalAngle 0.0)) 360.0)))
(fn ImageJ2SERotationUtil.createRotatedImage [self bufferedImage newBufferedImage totalAngle]
  (var g (newBufferedImage:createGraphics))
  (self:drawRotatedImageRadians bufferedImage newBufferedImage g (/ (* self.TWO_PIE (+ totalAngle 0.0)) 360.0)))
(fn ImageJ2SERotationUtil.getRotatedImages [self bufferedImage numberOfFrames totalAngle]
  (var bufferedImageArray (java_new_array nil numberOfFrames))
  (var arc (/ (* self.TWO_PIE (+ totalAngle 0.0)) 360.0))
  (var size (or bufferedImageArray.n (length bufferedImageArray)))
  (for [index 0 (- size 1)]
    (var radians (* (/ arc (+ size 0.0)) (+ index 0.0)))
    (tset bufferedImageArray (+ index 1) (self:getRotatedImageRadians bufferedImage radians)))
  bufferedImageArray)
(fn ImageJ2SERotationUtil.createSpriteImage [self bufferedImageArray]
  (var columns 9)
  (var rows 0)
  (var size (or bufferedImageArray.n (length bufferedImageArray)))
  (if (< size columns)
    (do
      (set columns size)))
  (set rows (pick-values 1 (java_idiv size columns)))
  (if (not (rawequal (math.fmod size columns) 0))
    (do
      (set rows (+ rows 1))))
  (var firstBufferedImage (. bufferedImageArray 1))
  (var bufferedImage (self.imageUtil:create (* (firstBufferedImage:getWidth nil) columns) (* (firstBufferedImage:getHeight nil) rows)))
  (var g (bufferedImage:createGraphics))
  (var columnIndex 0)
  (var rowIndex 0)
  (var nextBufferedImage nil)
  (for [index 0 (- size 1)]
    (if (and (not (rawequal (java_idiv index 9) 0)) (rawequal (math.fmod index 9) 0))
      (do
        (set rowIndex (+ rowIndex 1))
        (set columnIndex 0)))
    (set nextBufferedImage (. bufferedImageArray (+ index 1)))
    (g:drawImage nextBufferedImage (* (nextBufferedImage:getWidth nil) columnIndex) (* (nextBufferedImage:getHeight nil) rowIndex) (nextBufferedImage:getWidth nil) (nextBufferedImage:getHeight nil) nil)
    (set columnIndex (+ columnIndex 1)))
  (g:dispose)
  bufferedImage)
(set ImageJ2SERotationUtil.instance_f (ImageJ2SERotationUtil.new))
ImageJ2SERotationUtil

