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
(var Graphics2D (java_lazy "java.awt.Graphics2D"))
(var Image (java_lazy "java.awt.Image"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var ImageJ2SEUtil (java_lazy "org.allbinary.media.image.ImageJ2SEUtil"))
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
(set ImageJ2SERotationUtil.__index ImageJ2SERotationUtil)
(set ImageJ2SERotationUtil.className "ImageJ2SERotationUtil")
(set ImageJ2SERotationUtil.javaClassName "org.allbinary.media.image.ImageJ2SERotationUtil")
(fn ImageJ2SERotationUtil._init_fields [self]
  (set self.imageUtil_pImageJ2SERotationUtil (ImageUtil.getInstance))
  (set self.imageJ2SEUtil_pImageJ2SERotationUtil (ImageJ2SEUtil.getInstance))
  (set self.TWO_PIE_pImageJ2SERotationUtil (+ (* 2 (. (require "java.lang.Math") "PI")) 0.0)))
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
  (self:getRotatedImageRadians bufferedImage (/ (* self.TWO_PIE_pImageJ2SERotationUtil (+ totalAngle 0.0)) 360.0)))
(fn ImageJ2SERotationUtil.getRotatedImageRadians [self bufferedImage radians]
  (var radians radians)
  (set radians (+ radians 0.0))
  (var newBufferedImage (self.imageUtil_pImageJ2SERotationUtil:create (bufferedImage:getWidth nil) (bufferedImage:getHeight nil)))
  (self:drawRotatedImageRadians bufferedImage newBufferedImage (newBufferedImage:createGraphics) radians))
(fn ImageJ2SERotationUtil.drawRotatedImageRadians [self bufferedImage newBufferedImage g radians]
  (var radians radians)
  (set radians (+ radians 0.0))
  (g:rotate radians (java_div (newBufferedImage:getWidth nil) 2) (java_div (newBufferedImage:getHeight nil) 2))
  (g:drawImage bufferedImage 0 0 (bufferedImage:getWidth nil) (bufferedImage:getHeight nil) nil)
  (g:dispose)
  newBufferedImage)
(fn ImageJ2SERotationUtil.rotateImage [self bufferedImage newBufferedImage totalAngle]
  (var g (newBufferedImage:createGraphics))
  (g:setBackground self.imageJ2SEUtil_pImageJ2SERotationUtil.TRANSPARENT_COLOR)
  (g:clearRect 0 0 (newBufferedImage:getWidth) (newBufferedImage:getHeight))
  (self:drawRotatedImageRadians bufferedImage newBufferedImage g (/ (* self.TWO_PIE_pImageJ2SERotationUtil (+ totalAngle 0.0)) 360.0)))
(fn ImageJ2SERotationUtil.createRotatedImage [self bufferedImage newBufferedImage totalAngle]
  (var g (newBufferedImage:createGraphics))
  (self:drawRotatedImageRadians bufferedImage newBufferedImage g (/ (* self.TWO_PIE_pImageJ2SERotationUtil (+ totalAngle 0.0)) 360.0)))
(fn ImageJ2SERotationUtil.getRotatedImages [self bufferedImage numberOfFrames totalAngle]
  (var bufferedImageArray (java_new_array nil numberOfFrames))
  (var arc (/ (* self.TWO_PIE_pImageJ2SERotationUtil (+ totalAngle 0.0)) 360.0))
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
  (if (not (rawequal (java_irem size columns) 0))
    (do
      (set rows (- (band (+ (+ rows 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  (var firstBufferedImage (. bufferedImageArray 1))
  (var bufferedImage (self.imageUtil_pImageJ2SERotationUtil:create (* (firstBufferedImage:getWidth nil) columns) (* (firstBufferedImage:getHeight nil) rows)))
  (var g (bufferedImage:createGraphics))
  (var columnIndex 0)
  (var rowIndex 0)
  (var nextBufferedImage nil)
  (for [index 0 (- size 1)]
    (if (and (not (rawequal (java_idiv index 9) 0)) (rawequal (java_fmod index 9) 0))
      (do
        (set rowIndex (- (band (+ (+ rowIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
        (set columnIndex 0)))
    (set nextBufferedImage (. bufferedImageArray (+ index 1)))
    (g:drawImage nextBufferedImage (* (nextBufferedImage:getWidth nil) columnIndex) (* (nextBufferedImage:getHeight nil) rowIndex) (nextBufferedImage:getWidth nil) (nextBufferedImage:getHeight nil) nil)
    (set columnIndex (- (band (+ (+ columnIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (g:dispose)
  bufferedImage)
(set ImageJ2SERotationUtil.instance_f (ImageJ2SERotationUtil.new))
ImageJ2SERotationUtil

