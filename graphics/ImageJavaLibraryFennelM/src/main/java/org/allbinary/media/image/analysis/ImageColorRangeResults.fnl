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
(var ImageColorRangeResults {})
(tset package.loaded "org.allbinary.media.image.analysis.ImageColorRangeResults" ImageColorRangeResults)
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
(var ColorRange (java_lazy "org.allbinary.media.image.analysis.ColorRange"))
(var ColorRangeInterface (java_lazy "org.allbinary.media.image.analysis.ColorRangeInterface"))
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
(set ImageColorRangeResults.__index ImageColorRangeResults)
(set ImageColorRangeResults.className "ImageColorRangeResults")
(set ImageColorRangeResults.javaClassName "org.allbinary.media.image.analysis.ImageColorRangeResults")
(fn ImageColorRangeResults._init_fields [self]
  (if (= self.colorRangeInterface nil)
    (do
      (set self.colorRangeInterface nil)))
  (if (= self.matchingPixelsChecked nil)
    (do
      (set self.matchingPixelsChecked 0)))
  (if (= self.totalPixelsChecked nil)
    (do
      (set self.totalPixelsChecked 0))))
(fn ImageColorRangeResults._jinit [self]
  (ImageColorRangeResults._init_fields self)
  (self:setColorRangeInterface (ColorRange.new))
  self)
(fn ImageColorRangeResults.new [...]
  (var self (setmetatable {} ImageColorRangeResults))
  (ImageColorRangeResults._jinit self ...)
  self)
(fn ImageColorRangeResults.getColorRangeInterface [self]
  self.colorRangeInterface)
(fn ImageColorRangeResults.setColorRangeInterface [self colorRangeInterface]
  (set self.colorRangeInterface colorRangeInterface))
(fn ImageColorRangeResults.getMatchingPixelsChecked [self]
  self.matchingPixelsChecked)
(fn ImageColorRangeResults.setMatchingPixelsChecked [self matchingPixelsChecked]
  (set self.matchingPixelsChecked matchingPixelsChecked))
(fn ImageColorRangeResults.addMatchingPixelsChecked [self]
  (set self.matchingPixelsChecked (+ self.matchingPixelsChecked 1)))
(fn ImageColorRangeResults.getTotalPixelsChecked [self]
  self.totalPixelsChecked)
(fn ImageColorRangeResults.addTotalPixelsChecked [self]
  (set self.totalPixelsChecked (+ self.totalPixelsChecked 1)))
(fn ImageColorRangeResults.setTotalPixelsChecked [self totalPixelsChecked]
  (set self.totalPixelsChecked totalPixelsChecked))
(fn ImageColorRangeResults.getPercent [self]
  (/ (+ (self:getMatchingPixelsChecked) 0.0) (+ (self:getTotalPixelsChecked) 0.0)))
ImageColorRangeResults

