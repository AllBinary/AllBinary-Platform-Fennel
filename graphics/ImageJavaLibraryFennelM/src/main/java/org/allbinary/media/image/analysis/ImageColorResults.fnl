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
(var ImageColorResults {})
(tset package.loaded "org.allbinary.media.image.analysis.ImageColorResults" ImageColorResults)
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
(var ColorAverage (java_lazy "org.allbinary.media.image.analysis.ColorAverage"))
(var ColorRange (java_lazy "org.allbinary.media.image.analysis.ColorRange"))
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
(set ImageColorResults.__index ImageColorResults)
(set ImageColorResults.className "ImageColorResults")
(set ImageColorResults.javaClassName "org.allbinary.media.image.analysis.ImageColorResults")
(fn ImageColorResults._init_fields [self]
  (if (= self.colorRange nil)
    (do
      (set self.colorRange nil)))
  (if (= self.colorAverage nil)
    (do
      (set self.colorAverage nil))))
(fn ImageColorResults._jinit [self]
  (ImageColorResults._init_fields self)
  (self:setColorRange (ColorRange.new))
  (: (self:getColorRange) "setMaxRed" (- 1))
  (: (self:getColorRange) "setMaxGreen" (- 1))
  (: (self:getColorRange) "setMaxBlue" (- 1))
  (: (self:getColorRange) "setMinRed" 256)
  (: (self:getColorRange) "setMinGreen" 256)
  (: (self:getColorRange) "setMinBlue" 256)
  (self:setColorAverage (ColorAverage.new))
  self)
(fn ImageColorResults.new [...]
  (var self (setmetatable {} ImageColorResults))
  (ImageColorResults._jinit self ...)
  self)
(fn ImageColorResults.getColorRange [self]
  self.colorRange)
(fn ImageColorResults.setColorRange [self colorRange]
  (set self.colorRange colorRange))
(fn ImageColorResults.getColorAverage [self]
  self.colorAverage)
(fn ImageColorResults.setColorAverage [self colorAverage]
  (set self.colorAverage colorAverage))
ImageColorResults

