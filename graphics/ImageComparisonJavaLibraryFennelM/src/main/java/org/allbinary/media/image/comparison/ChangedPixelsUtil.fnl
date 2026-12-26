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
;; package org.allbinary.media.image.comparison
(var ChangedPixelsUtil {})
(tset package.loaded "org.allbinary.media.image.comparison.ChangedPixelsUtil" ChangedPixelsUtil)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var PoolInterface (java_lazy "org.allbinary.logic.util.cache.PoolInterface"))
(var BufferedImageCacheable (java_lazy "org.allbinary.media.image.cache.BufferedImageCacheable"))
(var BufferedImageInfo (java_lazy "org.allbinary.media.image.cache.BufferedImageInfo"))
(var BufferedImageInfoFactory (java_lazy "org.allbinary.media.image.cache.BufferedImageInfoFactory"))
(var BufferedImagePoolSingleton (java_lazy "org.allbinary.media.image.cache.BufferedImagePoolSingleton"))
(var PixelDelta (java_lazy "org.allbinary.media.image.comparison.pixel.PixelDelta"))
(var ImageComparisonResult (java_lazy "org.allbinary.media.image.comparison.ImageComparisonResult"))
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
(set ChangedPixelsUtil.__index ChangedPixelsUtil)
(set ChangedPixelsUtil.className "ChangedPixelsUtil")
(set ChangedPixelsUtil.javaClassName "org.allbinary.media.image.comparison.ChangedPixelsUtil")
(fn ChangedPixelsUtil._jinit [self]
  self)
(fn ChangedPixelsUtil.new [...]
  (var self (setmetatable {} ChangedPixelsUtil))
  (ChangedPixelsUtil._jinit self ...)
  self)
(fn ChangedPixelsUtil.generateBufferedImageChacheables [imageComparisonInfo]
  (var bufferedImageCacheables nil)
  (var originalBufferedImage (. (imageComparisonInfo:getBufferedImages) 1))
  (set bufferedImageCacheables (java_new_array nil 2))
  (var bufferedImageInfo (BufferedImageInfoFactory.getInstance imageComparisonInfo.imageWidth imageComparisonInfo.imageHeight (originalBufferedImage:getType)))
  (var poolInterface (BufferedImagePoolSingleton.getInstance))
  (for [index 0 (- (or bufferedImageCacheables.n (length bufferedImageCacheables)) 1)]
    (var bufferedImageCacheable (poolInterface:remove bufferedImageInfo))
    (tset bufferedImageCacheables (+ index 1) bufferedImageCacheable)
    (: (: (. bufferedImageCacheables (+ index 1)) "getBufferedImage") "setRGB" ChangedPixelsUtil.START_X ChangedPixelsUtil.START_Y (bufferedImageInfo:getWidth) (bufferedImageInfo:getHeight) ChangedPixelsUtil.CLEAR_INT_ARRAY ChangedPixelsUtil.OFFSET ChangedPixelsUtil.SCAN_SIZE))
  (var vector (imageComparisonInfo:getNonMatchingPixelVector))
  (var size (vector:size))
  (for [index 0 (- size 1)]
    (var pixelDelta (vector:get index))
    (if (rawequal (pixelDelta:getColorDelta) nil)
      (do
        (io.write (tostring "ColorDelta"))
        (os.exit 0)))
    (: (: (. bufferedImageCacheables 1) "getBufferedImage") "setRGB" (: (pixelDelta:getPoint) "getX") (: (pixelDelta:getPoint) "getY") (: (pixelDelta:getColorDelta) "getRgb1"))
    (: (: (. bufferedImageCacheables 2) "getBufferedImage") "setRGB" (: (pixelDelta:getPoint) "getX") (: (pixelDelta:getPoint) "getY") (: (pixelDelta:getColorDelta) "getRgb2")))
  bufferedImageCacheables)
(set ChangedPixelsUtil.START_X 0)
(set ChangedPixelsUtil.START_Y 0)
(set ChangedPixelsUtil.OFFSET 0)
(set ChangedPixelsUtil.SCAN_SIZE 0)
(set ChangedPixelsUtil.CLEAR_INT_ARRAY (java_typed_array "I" (java_new_array 0 (* 1800 1600))))
ChangedPixelsUtil

