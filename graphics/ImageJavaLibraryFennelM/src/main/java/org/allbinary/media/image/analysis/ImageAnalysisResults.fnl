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
(var ImageAnalysisResults {})
(tset package.loaded "org.allbinary.media.image.analysis.ImageAnalysisResults" ImageAnalysisResults)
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
(var ImageColorRangeResults (java_lazy "org.allbinary.media.image.analysis.ImageColorRangeResults"))
(var ImageColorResults (java_lazy "org.allbinary.media.image.analysis.ImageColorResults"))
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
(set ImageAnalysisResults.__index ImageAnalysisResults)
(set ImageAnalysisResults.className "ImageAnalysisResults")
(set ImageAnalysisResults.javaClassName "org.allbinary.media.image.analysis.ImageAnalysisResults")
(fn ImageAnalysisResults._init_fields [self]
  (if (= self.imageColorRangeResults nil)
    (do
      (set self.imageColorRangeResults nil)))
  (if (= self.imageColorResults nil)
    (do
      (set self.imageColorResults nil)))
  (if (= self.averageAmbientLevel nil)
    (do
      (set self.averageAmbientLevel 0.0))))
(fn ImageAnalysisResults._jinit [self]
  (ImageAnalysisResults._init_fields self)
  (set self.imageColorRangeResults (ImageColorRangeResults.new))
  (set self.imageColorResults (ImageColorResults.new))
  self)
(fn ImageAnalysisResults.new [...]
  (var self (setmetatable {} ImageAnalysisResults))
  (ImageAnalysisResults._jinit self ...)
  self)
(fn ImageAnalysisResults.getImageColorRangeResults [self]
  self.imageColorRangeResults)
(fn ImageAnalysisResults.setImageColorRangeResults [self imageColorRangeResults]
  (set self.imageColorRangeResults imageColorRangeResults))
(fn ImageAnalysisResults.getAverageAmbientLevel [self]
  self.averageAmbientLevel)
(fn ImageAnalysisResults.setAverageAmbientLevel [self averageAmbientLevel]
  (set self.averageAmbientLevel averageAmbientLevel))
(fn ImageAnalysisResults.getImageColorResults [self]
  self.imageColorResults)
(fn ImageAnalysisResults.setImageColorResults [self imageColorResults]
  (set self.imageColorResults imageColorResults))
ImageAnalysisResults

