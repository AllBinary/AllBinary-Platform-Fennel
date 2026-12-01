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
;; package org.allbinary.media.image.analysis
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ImageAnalysis {})
(tset package.loaded "org.allbinary.media.image.analysis.ImageAnalysis" ImageAnalysis)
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
(var ColorCacheFactory (java_lazy "org.allbinary.graphics.color.ColorCacheFactory"))
(var ColorCacheable (java_lazy "org.allbinary.graphics.color.ColorCacheable"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ColorAverage (java_lazy "org.allbinary.media.image.analysis.ColorAverage"))
(var ColorRangeInterface (java_lazy "org.allbinary.media.image.analysis.ColorRangeInterface"))
(var ImageAnalysisResults (java_lazy "org.allbinary.media.image.analysis.ImageAnalysisResults"))
(var ImageColorResults (java_lazy "org.allbinary.media.image.analysis.ImageColorResults"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(set ImageAnalysis.__index ImageAnalysis)
(set ImageAnalysis.className "ImageAnalysis")
(set ImageAnalysis.javaClassName "org.allbinary.media.image.analysis.ImageAnalysis")
(fn ImageAnalysis._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn ImageAnalysis.getInstance []
  ImageAnalysis.instance_f)
(fn ImageAnalysis._jinit [self]
  (ImageAnalysis._init_fields self)
  self)
(fn ImageAnalysis.new [...]
  (var self (setmetatable {} ImageAnalysis))
  (ImageAnalysis._jinit self ...)
  self)
(fn ImageAnalysis.process [self bufferedImageArray colorRangeInterface]
  (var commonStrings (CommonStrings.getInstance))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "START")) ((. (require "allbinary_java") "to_string") (tostring colorRangeInterface))) self commonStrings.PROCESS)
  (var imageAnalysisResultsArray (java_new_array nil (or bufferedImageArray.n (length bufferedImageArray))))
  (for [index 0 (- (or bufferedImageArray.n (length bufferedImageArray)) 1)]
    (tset imageAnalysisResultsArray (+ index 1) (ImageAnalysis.process (. bufferedImageArray (+ index 1)) colorRangeInterface)))
  imageAnalysisResultsArray)
(fn ImageAnalysis.process [bufferedImage colorRangeInterface]
  (var imageAnalysisResults (ImageAnalysisResults.new))
  (var redTotal 0)
  (var greenTotal 0)
  (var blueTotal 0)
  (for [indexY 0 (- (bufferedImage:getHeight) 1)]
    (for [indexX 0 (- (bufferedImage:getWidth) 1)]
      (var keyInteger (tostring (bufferedImage:getRGB indexX indexY)))
      (var colorCacheable (: (ColorCacheFactory.getInstance) "get" keyInteger))
      (var color (colorCacheable:getColor))
      (ImageAnalysis.processColorRangeResults imageAnalysisResults colorRangeInterface color)
      (ImageAnalysis.processImageColorResults (imageAnalysisResults:getImageColorResults) colorRangeInterface color)
      (set redTotal (+ redTotal (pick-values 1 (color:getRed))))
      (set greenTotal (+ greenTotal (pick-values 1 (color:getGreen))))
      (set blueTotal (+ blueTotal (pick-values 1 (color:getBlue))))))
  (var totalPixels (: (imageAnalysisResults:getImageColorRangeResults) "getTotalPixelsChecked"))
  (var colorAverage (: (imageAnalysisResults:getImageColorResults) "getColorAverage"))
  (colorAverage:setAvgRed (/ (+ redTotal 0.0) (+ totalPixels 0.0)))
  (colorAverage:setAvgGreen (/ (+ greenTotal 0.0) (+ totalPixels 0.0)))
  (colorAverage:setAvgBlue (/ (+ blueTotal 0.0) (+ totalPixels 0.0)))
  imageAnalysisResults)
(fn ImageAnalysis.processColorRangeResults [imageAnalysisResults colorRangeInterface color]
  (if (colorRangeInterface:isInRange color)
    (do
      (: (imageAnalysisResults:getImageColorRangeResults) "addMatchingPixelsChecked")))
  (: (imageAnalysisResults:getImageColorRangeResults) "addTotalPixelsChecked")
  (values))
(fn ImageAnalysis.processImageColorResults [imageColorResults colorRangeInterface color]
  (if (< (color:getRed) (: (imageColorResults:getColorRange) "getMinRed"))
    (do
      (: (imageColorResults:getColorRange) "setMinRed" (color:getRed))))
  (if (< (color:getGreen) (: (imageColorResults:getColorRange) "getMinGreen"))
    (do
      (: (imageColorResults:getColorRange) "setMinGreen" (color:getGreen))))
  (if (< (color:getBlue) (: (imageColorResults:getColorRange) "getMinBlue"))
    (do
      (: (imageColorResults:getColorRange) "setMinBlue" (color:getBlue))))
  (if (> (color:getRed) (: (imageColorResults:getColorRange) "getMaxRed"))
    (do
      (: (imageColorResults:getColorRange) "setMaxRed" (color:getRed))))
  (if (> (color:getGreen) (: (imageColorResults:getColorRange) "getMaxGreen"))
    (do
      (: (imageColorResults:getColorRange) "setMaxGreen" (color:getGreen))))
  (if (> (color:getBlue) (: (imageColorResults:getColorRange) "getMaxBlue"))
    (do
      (: (imageColorResults:getColorRange) "setMaxBlue" (color:getBlue)))))
(set ImageAnalysis.instance_f (ImageAnalysis.new))
ImageAnalysis

