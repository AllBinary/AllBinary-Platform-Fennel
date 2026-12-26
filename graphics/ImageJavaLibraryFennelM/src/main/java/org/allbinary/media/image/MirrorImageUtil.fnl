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
(var MirrorImageUtil {})
(tset package.loaded "org.allbinary.media.image.MirrorImageUtil" MirrorImageUtil)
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
(var AffineTransform (java_lazy "java.awt.geom.AffineTransform"))
(var AffineTransformOp (java_lazy "java.awt.image.AffineTransformOp"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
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
(set MirrorImageUtil.__index MirrorImageUtil)
(set MirrorImageUtil.className "MirrorImageUtil")
(set MirrorImageUtil.javaClassName "org.allbinary.media.image.MirrorImageUtil")
(fn MirrorImageUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.imageUtil_pMirrorImageUtil (ImageUtil.getInstance)))
(fn MirrorImageUtil.getInstance []
  MirrorImageUtil.instance_f)
(fn MirrorImageUtil._jinit [self]
  (MirrorImageUtil._init_fields self)
  self)
(fn MirrorImageUtil.new [...]
  (var self (setmetatable {} MirrorImageUtil))
  (MirrorImageUtil._jinit self ...)
  self)
(fn MirrorImageUtil.getImage [self bufferedImage verticle horizontal]
  (var bufferedImage bufferedImage)
  (self.logUtil:putF "Starting" self "getImage")
  (var newBufferedImage (self.imageUtil_pMirrorImageUtil:create (bufferedImage:getWidth nil) (bufferedImage:getHeight nil)))
  (var g (newBufferedImage:createGraphics))
  (if verticle
    (do
      (var tx (AffineTransform.getScaleInstance 1 (- 1)))
      (tx:translate 0 (- (pick-values 1 (bufferedImage:getHeight nil))))
      (var op (AffineTransformOp.new tx AffineTransformOp.TYPE_NEAREST_NEIGHBOR))
      (set bufferedImage (op:filter bufferedImage nil))))
  (if horizontal
    (do
      (var tx (AffineTransform.getScaleInstance (- 1) 1))
      (tx:translate (- (pick-values 1 (bufferedImage:getWidth nil))) 0)
      (var op (AffineTransformOp.new tx AffineTransformOp.TYPE_NEAREST_NEIGHBOR))
      (set bufferedImage (op:filter bufferedImage nil))))
  (g:drawImage bufferedImage 0 0 (bufferedImage:getWidth nil) (bufferedImage:getHeight nil) nil)
  (g:dispose)
  newBufferedImage)
(fn MirrorImageUtil.getImages [self bufferedImage verticle horizontal]
  (var width (bufferedImage:getWidth))
  (var height (bufferedImage:getHeight))
  (var cellHeight height)
  (var cellWidth height)
  (var numberOfFramesPerOrientation (java_idiv width cellWidth))
  (var numberOfFrames numberOfFramesPerOrientation)
  (if verticle
    (do
      (set numberOfFrames (- (band (+ (* numberOfFrames 2) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  (if horizontal
    (do
      (set numberOfFrames (- (band (+ (* numberOfFrames 2) 0x80000000) 0xFFFFFFFF) 0x80000000))))
  (self.logUtil:putF (.. "numberOfFramesPerOrientation: " (.. ((. (require "allbinary_java") "to_string") numberOfFramesPerOrientation) (.. " numberOfFrames: " ((. (require "allbinary_java") "to_string") numberOfFrames)))) self "getImages")
  (var bufferedImageArray (java_new_array nil numberOfFrames))
  (var y 0)
  (for [index 0 (- numberOfFramesPerOrientation 1)]
    (var x (- (band (+ (* index cellWidth) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (tset bufferedImageArray (+ index 1) (bufferedImage:getSubimage x y cellWidth cellHeight)))
  (for [index 0 (- numberOfFramesPerOrientation 1)]
    (tset bufferedImageArray (+ (+ index numberOfFramesPerOrientation) 1) (self:getImage (. bufferedImageArray (+ index 1)) verticle horizontal)))
  bufferedImageArray)
(set MirrorImageUtil.instance_f (MirrorImageUtil.new))
MirrorImageUtil

