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

