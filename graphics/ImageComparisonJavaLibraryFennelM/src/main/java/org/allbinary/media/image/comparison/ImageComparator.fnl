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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ImageComparator {})
(tset package.loaded "org.allbinary.media.image.comparison.ImageComparator" ImageComparator)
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
(var Color (java_lazy "java.awt.Color"))
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var ColorCacheFactory (java_lazy "org.allbinary.graphics.color.ColorCacheFactory"))
(var ColorCacheable (java_lazy "org.allbinary.graphics.color.ColorCacheable"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var AutomaticCacheInterface (java_lazy "org.allbinary.logic.util.cache.AutomaticCacheInterface"))
(var PixelDeltaFactory (java_lazy "org.allbinary.media.image.comparison.pixel.PixelDeltaFactory"))
(var ImageComparatorConstraintsInterface (java_lazy "org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface"))
(var ImageComparisonResult (java_lazy "org.allbinary.media.image.comparison.ImageComparisonResult"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_13 jf_val_13
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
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
(set ImageComparator.__index ImageComparator)
(set ImageComparator.className "ImageComparator")
(set ImageComparator.javaClassName "org.allbinary.media.image.comparison.ImageComparator")
(fn ImageComparator._init_fields [self]
  (if (= self.imageComparatorConstraintsInterface nil)
    (do
      (set self.imageComparatorConstraintsInterface nil))))
(fn ImageComparator._jinit [self imageComparatorConstraintsInterface]
  (ImageComparator._init_fields self)
  (set self.imageComparatorConstraintsInterface imageComparatorConstraintsInterface)
  self)
(fn ImageComparator.new [...]
  (var self (setmetatable {} ImageComparator))
  (ImageComparator._jinit self ...)
  self)
(fn ImageComparator.process [self imageComparisonInfo point]
  (var isCollsionWithAvoidRectangles (self.imageComparatorConstraintsInterface:isCollisionWithAvoidRectangles point))
  (if (not isCollsionWithAvoidRectangles)
    (do
      (var rgb1 (: (. (imageComparisonInfo:getBufferedImages) 1) "getRGB" (point:getX) (point:getY)))
      (var rgb2 (: (. (imageComparisonInfo:getBufferedImages) 2) "getRGB" (point:getX) (point:getY)))
      (var automaticCacheInterface (ColorCacheFactory.getInstance))
      (var colorInteger (tostring rgb1))
      (var colorCacheable (automaticCacheInterface:get colorInteger))
      (var color (colorCacheable:getColor))
      (var colorInteger2 (tostring rgb2))
      (var colorCacheable2 (automaticCacheInterface:get colorInteger))
      (var color2 (colorCacheable:getColor))
      (if (or (self.imageComparatorConstraintsInterface:isColorAllowed 0 point color) (self.imageComparatorConstraintsInterface:isColorAllowed 1 point color2))
        (do
          (if (<= (math.abs (- rgb1 rgb2)) (imageComparisonInfo:getTolerance))
            (do
              (set imageComparisonInfo.pixelsThatMatch (+ imageComparisonInfo.pixelsThatMatch 1)))
            (do
              (imageComparisonInfo:add (PixelDeltaFactory.getInstance (point:getX) (point:getY) rgb1 rgb2)))))))
    (do
      (set imageComparisonInfo.pixelsIgnored (+ imageComparisonInfo.pixelsIgnored 1)))))
(fn ImageComparator.compare_j5 [self bufferedImage1 bufferedImage2 frameOne frameTwo tolerance]
  (self:compare bufferedImage1 bufferedImage2 frameOne frameTwo tolerance (. (StringUtil.getInstance) "EMPTY_STRING")))
(fn ImageComparator.compare_j6 [self bufferedImage1 bufferedImage2 frameOne frameTwo tolerance name]
  (if (or (rawequal bufferedImage1 nil) (rawequal bufferedImage2 nil))
    (do
      (error ((. (require "java.lang.Exception") "new") "Input images must not be null.") 0)))
  (var imageComparisonInfo (ImageComparisonResult.new name bufferedImage1 bufferedImage2 frameOne frameTwo tolerance))
  (for [indexY 0 (- imageComparisonInfo.imageHeight 1)]
    (var jf_brk_26 false)
    (for [indexX 0 (- imageComparisonInfo.imageWidth 1) &until jf_brk_26]
      (self:process imageComparisonInfo (: (PointFactory.getInstance) "createXY" indexX indexY))
      (if (> (: (imageComparisonInfo:getNonMatchingPixelVector) "size") (self.imageComparatorConstraintsInterface:getMaxNonMatchingPixelDeltas))
        (do
          (set jf_brk_26 true)))))
  imageComparisonInfo)
(fn ImageComparator.compare [self ...]
  (var count (select "#" ...))
  (if (= count 5)
    (do
      (self:compare_j5 ...))
    (do
      (if (= count 6)
        (do
          (self:compare_j6 ...))
        (do
          (error (.. "No method compare takes " (.. count " arguments")))
          (values))))))
(set ImageComparator.compare__jdispatcher ImageComparator.compare)
ImageComparator

