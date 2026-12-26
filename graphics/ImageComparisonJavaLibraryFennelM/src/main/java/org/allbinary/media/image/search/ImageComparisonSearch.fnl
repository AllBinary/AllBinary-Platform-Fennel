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
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var ImageUtil (java_lazy "org.allbinary.media.image.ImageUtil"))
(var PixelDelta (java_lazy "org.allbinary.media.image.comparison.pixel.PixelDelta"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
  (if (= self.tolerance_pImageComparisonSearch nil)
    (do
      (set self.tolerance_pImageComparisonSearch 0)))
  (if (= self.nonMatchingPixelVector_pImageComparisonSearch nil)
    (do
      (set self.nonMatchingPixelVector_pImageComparisonSearch nil)))
  (if (= self.bufferedImages_pImageComparisonSearch nil)
    (do
      (set self.bufferedImages_pImageComparisonSearch nil)))
  (set self.matchingPercent_pImageComparisonSearch (+ (- 1) 0.0)))
(fn ImageComparisonSearch._jinit [self bufferedImage bufferedImage2 tolerance]
  (ImageComparisonSearch._init_fields self)
  (set self.nonMatchingPixelVector_pImageComparisonSearch (BasicArrayListD.new))
  (self:setBufferedImages (java_new_array nil 2))
  (do
    (var (java_a java_i) (values (self:getBufferedImages) 0))
    (tset java_a (+ java_i 1) bufferedImage))
  (do
    (var (java_a java_i) (values (self:getBufferedImages) 1))
    (tset java_a (+ java_i 1) bufferedImage2))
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
      (self.logUtil:putF (.. "1: " ((. (require "allbinary_java") "to_string") (imageUtil:toString bufferedImage))) self self.commonStrings.CONSTRUCTOR)
      (self.logUtil:putF (.. "2: " ((. (require "allbinary_java") "to_string") (imageUtil:toString bufferedImage2))) self self.commonStrings.CONSTRUCTOR)))
  self)
(fn ImageComparisonSearch.new [...]
  (var self (setmetatable {} ImageComparisonSearch))
  (ImageComparisonSearch._jinit self ...)
  self)
(fn ImageComparisonSearch.getMatchingPercent [self]
  (if (rawequal self.matchingPercent_pImageComparisonSearch (+ (- 1) 0.0))
    (do
      (set self.matchingPercent_pImageComparisonSearch (/ (+ self.pixelsThatMatch 0.0) (+ (- (band (+ (* self.imageWidth self.imageHeight) 0x80000000) 0xFFFFFFFF) 0x80000000) 0.0)))))
  self.matchingPercent_pImageComparisonSearch)
(fn ImageComparisonSearch.add [self pixel]
  (self.nonMatchingPixelVector_pImageComparisonSearch:add pixel)
  (values))
(fn ImageComparisonSearch.getNonMatchingPixelVector [self]
  self.nonMatchingPixelVector_pImageComparisonSearch)
(fn ImageComparisonSearch.toString [self]
  (.. "ImageComparisonInfo: " (.. " Number Of Matching Pixels: " (.. ((. (require "allbinary_java") "to_string") self.pixelsThatMatch) (.. "\nNumber Of Non-Matching Pixels: " (.. ((. (require "allbinary_java") "to_string") (: (self:getNonMatchingPixelVector) "size")) (.. "\nNumber Of Pixels Ignored: " (.. ((. (require "allbinary_java") "to_string") self.pixelsIgnored) (.. "\nMatching Percentage: " ((. (require "allbinary_java") "float_to_string") (self:getMatchingPercent)))))))))))
(do
  (set ImageComparisonSearch.__tostring (fn [self]
      (self:toString))))
(fn ImageComparisonSearch.getBufferedImages [self]
  self.bufferedImages_pImageComparisonSearch)
(fn ImageComparisonSearch.setBufferedImages [self bufferedImages]
  (set self.bufferedImages_pImageComparisonSearch bufferedImages))
(fn ImageComparisonSearch.getTolerance [self]
  self.tolerance_pImageComparisonSearch)
(fn ImageComparisonSearch.setTolerance [self tolerance]
  (set self.tolerance_pImageComparisonSearch tolerance))
ImageComparisonSearch

