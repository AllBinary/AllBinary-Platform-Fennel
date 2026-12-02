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
;; package org.allbinary.media.image.search
(var ImageComparisonSearch {})
(tset package.loaded "org.allbinary.media.image.search.ImageComparisonSearch" ImageComparisonSearch)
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
(set ImageComparisonSearch.__index ImageComparisonSearch)
(set ImageComparisonSearch.className "ImageComparisonSearch")
(set ImageComparisonSearch.javaClassName "org.allbinary.media.image.search.ImageComparisonSearch")
(fn ImageComparisonSearch._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.isSameHeight nil)
    (do
      (set self.isSameHeight false)))
  (if (= self.isSameWidth nil)
    (do
      (set self.isSameWidth false)))
  (if (= self.pixelsThatMatch nil)
    (do
      (set self.pixelsThatMatch 0)))
  (if (= self.pixelsIgnored nil)
    (do
      (set self.pixelsIgnored 0)))
  (if (= self.imageHeight nil)
    (do
      (set self.imageHeight 0)))
  (if (= self.imageWidth nil)
    (do
      (set self.imageWidth 0)))
  (if (= self.tolerance nil)
    (do
      (set self.tolerance 0)))
  (if (= self.nonMatchingPixelVector nil)
    (do
      (set self.nonMatchingPixelVector nil)))
  (if (= self.bufferedImages nil)
    (do
      (set self.bufferedImages nil)))
  (set self.matchingPercent (+ (- 1) 0.0)))
(fn ImageComparisonSearch._jinit [self bufferedImage bufferedImage2 tolerance]
  (ImageComparisonSearch._init_fields self)
  (set self.nonMatchingPixelVector (BasicArrayListD.new))
  (self:setBufferedImages (java_new_array nil 2))
  (tset (self:getBufferedImages) 1 bufferedImage)
  (tset (self:getBufferedImages) 2 bufferedImage2)
  (set self.imageHeight (bufferedImage:getHeight))
  (set self.imageWidth (bufferedImage:getWidth))
  (if (not (rawequal (bufferedImage:getHeight) (bufferedImage2:getHeight)))
    (do
      (set self.isSameHeight false)
      (if (> self.imageHeight (bufferedImage2:getHeight))
        (do
          (set self.imageHeight (bufferedImage2:getHeight)))))
    (do
      (set self.isSameHeight true)))
  (if (not (rawequal (bufferedImage:getWidth) (bufferedImage2:getWidth)))
    (do
      (set self.isSameWidth false)
      (if (> self.imageWidth (bufferedImage2:getWidth))
        (do
          (set self.imageWidth (bufferedImage2:getWidth)))))
    (do
      (set self.isSameWidth true)))
  (if (or (not self.isSameWidth) (not self.isSameHeight))
    (do
      (var imageUtil (ImageUtil.getInstance))
      (self.logUtil:putF "Images were not the same size? Most likely a resolution change." self self.commonStrings.CONSTRUCTOR)
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "1: ") ((. (require "allbinary_java") "to_string") (imageUtil:toString bufferedImage))) self self.commonStrings.CONSTRUCTOR)
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "2: ") ((. (require "allbinary_java") "to_string") (imageUtil:toString bufferedImage2))) self self.commonStrings.CONSTRUCTOR)))
  self)
(fn ImageComparisonSearch.new [...]
  (var self (setmetatable {} ImageComparisonSearch))
  (ImageComparisonSearch._jinit self ...)
  self)
(fn ImageComparisonSearch.getMatchingPercent [self]
  (if (rawequal self.matchingPercent (+ (- 1) 0.0))
    (do
      (set self.matchingPercent (/ (+ self.pixelsThatMatch 0.0) (+ (* self.imageWidth self.imageHeight) 0.0)))))
  self.matchingPercent)
(fn ImageComparisonSearch.add [self pixel]
  (self.nonMatchingPixelVector:add pixel)
  (values))
(fn ImageComparisonSearch.getNonMatchingPixelVector [self]
  self.nonMatchingPixelVector)
(fn ImageComparisonSearch.toString [self]
  (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "ImageComparisonInfo: ") ((. (require "allbinary_java") "to_string") " Number Of Matching Pixels: "))) ((. (require "allbinary_java") "to_string") self.pixelsThatMatch))) ((. (require "allbinary_java") "to_string") "\nNumber Of Non-Matching Pixels: "))) ((. (require "allbinary_java") "to_string") (: (self:getNonMatchingPixelVector) "size")))) ((. (require "allbinary_java") "to_string") "\nNumber Of Pixels Ignored: "))) ((. (require "allbinary_java") "to_string") self.pixelsIgnored))) ((. (require "allbinary_java") "to_string") "\nMatching Percentage: "))) ((. (require "allbinary_java") "to_string") (self:getMatchingPercent))))
(do
  (set ImageComparisonSearch.__tostring (fn [self]
      (self:toString))))
(fn ImageComparisonSearch.getBufferedImages [self]
  self.bufferedImages)
(fn ImageComparisonSearch.setBufferedImages [self bufferedImages]
  (set self.bufferedImages bufferedImages))
(fn ImageComparisonSearch.getTolerance [self]
  self.tolerance)
(fn ImageComparisonSearch.setTolerance [self tolerance]
  (set self.tolerance tolerance))
ImageComparisonSearch

