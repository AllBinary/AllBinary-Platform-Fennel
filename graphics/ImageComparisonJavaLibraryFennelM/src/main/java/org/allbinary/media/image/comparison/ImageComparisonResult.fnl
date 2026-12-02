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
(var ImageComparisonResult {})
(tset package.loaded "org.allbinary.media.image.comparison.ImageComparisonResult" ImageComparisonResult)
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
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var ImageUtil (java_lazy "org.allbinary.media.image.ImageUtil"))
(var PixelDelta (java_lazy "org.allbinary.media.image.comparison.pixel.PixelDelta"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set ImageComparisonResult.__index ImageComparisonResult)
(set ImageComparisonResult.className "ImageComparisonResult")
(set ImageComparisonResult.javaClassName "org.allbinary.media.image.comparison.ImageComparisonResult")
(fn ImageComparisonResult._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.bufferedImages (java_new_array nil 2))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.isSameHeight nil)
    (do
      (set self.isSameHeight false)))
  (if (= self.isSameWidth nil)
    (do
      (set self.isSameWidth false)))
  (if (= self.imageHeight nil)
    (do
      (set self.imageHeight 0)))
  (if (= self.imageWidth nil)
    (do
      (set self.imageWidth 0)))
  (if (= self.nonMatchingPixelVector nil)
    (do
      (set self.nonMatchingPixelVector nil)))
  (if (= self.frameOne nil)
    (do
      (set self.frameOne nil)))
  (if (= self.frameTwo nil)
    (do
      (set self.frameTwo nil)))
  (if (= self.pixelsThatMatch nil)
    (do
      (set self.pixelsThatMatch 0)))
  (if (= self.pixelsIgnored nil)
    (do
      (set self.pixelsIgnored 0)))
  (if (= self.tolerance nil)
    (do
      (set self.tolerance 0)))
  (set self.matchingPercent (+ (- 1) 0.0)))
(fn ImageComparisonResult._jinit [self name bufferedImage bufferedImage2 frameOne frameTwo tolerance]
  (ImageComparisonResult._init_fields self)
  (set self.name_f name)
  (set self.nonMatchingPixelVector (BasicArrayListD.new))
  (tset self.bufferedImages 1 bufferedImage)
  (tset self.bufferedImages 2 bufferedImage2)
  (set self.frameOne frameOne)
  (set self.frameTwo frameTwo)
  (self:setTolerance 0)
  (var imageHeight (bufferedImage:getHeight))
  (var imageWidth (bufferedImage:getWidth))
  (if (not (rawequal (bufferedImage:getHeight) (bufferedImage2:getHeight)))
    (do
      (set self.isSameHeight false)
      (if (> imageHeight (bufferedImage2:getHeight))
        (do
          (set imageHeight (bufferedImage2:getHeight)))))
    (do
      (set self.isSameHeight true)))
  (if (not (rawequal (bufferedImage:getWidth) (bufferedImage2:getWidth)))
    (do
      (set self.isSameWidth false)
      (if (> imageWidth (bufferedImage2:getWidth))
        (do
          (set imageWidth (bufferedImage2:getWidth)))))
    (do
      (set self.isSameWidth true)))
  (set self.imageWidth imageWidth)
  (set self.imageHeight imageHeight)
  (if (or (not self.isSameWidth) (not self.isSameHeight))
    (do
      (var imageUtil (ImageUtil.getInstance))
      (self.logUtil:putF "Images were not the same size? Most likely a resolution change." self self.commonStrings.CONSTRUCTOR)
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "1: ") ((. (require "allbinary_java") "to_string") (imageUtil:toString bufferedImage))) self self.commonStrings.CONSTRUCTOR)
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "2: ") ((. (require "allbinary_java") "to_string") (imageUtil:toString bufferedImage2))) self self.commonStrings.CONSTRUCTOR)))
  self)
(fn ImageComparisonResult.new [...]
  (var self (setmetatable {} ImageComparisonResult))
  (ImageComparisonResult._jinit self ...)
  self)
(fn ImageComparisonResult.getMatchingPercent [self]
  (if (rawequal self.matchingPercent (+ (- 1) 0.0))
    (do
      (set self.matchingPercent (/ (+ self.pixelsThatMatch 0.0) (+ (* self.imageWidth self.imageHeight) 0.0)))))
  self.matchingPercent)
(fn ImageComparisonResult.add [self pixel]
  (self.nonMatchingPixelVector:add pixel)
  (values))
(fn ImageComparisonResult.getNonMatchingPixelVector [self]
  self.nonMatchingPixelVector)
(fn ImageComparisonResult.toString [self]
  (tostring (: (: (: (: (: (: (: (: (: (: (StringMaker.new) "append" "ImageComparisonInfo: ") "append" self.name_f) "append" " Number Of Matching Pixels: ") "appendint" self.pixelsThatMatch) "append" "\nNumber Of Non-Matching Pixels: ") "appendint" (: (self:getNonMatchingPixelVector) "size")) "append" "\nNumber Of Pixels Ignored: ") "appendint" self.pixelsIgnored) "append" "\nMatching Percentage: ") "appendfloat" (self:getMatchingPercent))))
(do
  (set ImageComparisonResult.__tostring (fn [self]
      (self:toString))))
(fn ImageComparisonResult.getBufferedImages [self]
  self.bufferedImages)
(fn ImageComparisonResult.getTolerance [self]
  self.tolerance)
(fn ImageComparisonResult.setTolerance [self tolerance]
  (set self.tolerance tolerance))
(fn ImageComparisonResult.getFrameOne [self]
  self.frameOne)
(fn ImageComparisonResult.getFrameTwo [self]
  self.frameTwo)
ImageComparisonResult

