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
(var ColorRange {})
(tset package.loaded "org.allbinary.media.image.analysis.ColorRange" ColorRange)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var ColorRangeInterface (require "org.allbinary.media.image.analysis.ColorRangeInterface"))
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
(set ColorRange.__index ColorRange)
(set ColorRange.className "ColorRange")
(set ColorRange.javaClassName "org.allbinary.media.image.analysis.ColorRange")
(set ColorRange.java_implements " ColorRangeInterface ")
(do
  (set ColorRange.java_interfaces (fn []
      [ColorRangeInterface])))
(fn ColorRange._init_fields [self]
  (if (= self.minRed nil)
    (do
      (set self.minRed 0)))
  (if (= self.maxRed nil)
    (do
      (set self.maxRed 0)))
  (if (= self.minGreen nil)
    (do
      (set self.minGreen 0)))
  (if (= self.maxGreen nil)
    (do
      (set self.maxGreen 0)))
  (if (= self.minBlue nil)
    (do
      (set self.minBlue 0)))
  (if (= self.maxBlue nil)
    (do
      (set self.maxBlue 0))))
(fn ColorRange._jinit [self]
  (ColorRange._init_fields self)
  (set self.minRed 0)
  (set self.maxRed 0)
  (set self.minGreen 0)
  (set self.maxGreen 0)
  (set self.minBlue 0)
  (set self.maxBlue 0)
  self)
(fn ColorRange.new [...]
  (var self (setmetatable {} ColorRange))
  (ColorRange._jinit self ...)
  self)
(fn ColorRange.getMinRed [self]
  self.minRed)
(fn ColorRange.setMinRed [self minRed]
  (set self.minRed minRed))
(fn ColorRange.getMaxRed [self]
  self.maxRed)
(fn ColorRange.setMaxRed [self maxRed]
  (set self.maxRed maxRed))
(fn ColorRange.getMinGreen [self]
  self.minGreen)
(fn ColorRange.setMinGreen [self minGreen]
  (set self.minGreen minGreen))
(fn ColorRange.getMaxGreen [self]
  self.maxGreen)
(fn ColorRange.setMaxGreen [self maxGreen]
  (set self.maxGreen maxGreen))
(fn ColorRange.getMinBlue [self]
  self.minBlue)
(fn ColorRange.setMinBlue [self minBlue]
  (set self.minBlue minBlue))
(fn ColorRange.getMaxBlue [self]
  self.maxBlue)
(fn ColorRange.setMaxBlue [self maxBlue]
  (set self.maxBlue maxBlue))
(fn ColorRange.isInRange [self color]
  (if (and (and (and (and (and (>= (color:getRed) (self:getMinRed)) (<= (color:getRed) (self:getMaxRed))) (>= (color:getGreen) (self:getMinGreen))) (<= (color:getGreen) (self:getMaxGreen))) (>= (color:getBlue) (self:getMinBlue))) (<= (color:getBlue) (self:getMaxBlue)))
    (do
      true)
    (do
      false)))
(fn ColorRange.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "getMinRed(): ")
  (stringBuffer:appendint (self:getMinRed))
  (stringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE"))
  (stringBuffer:append "getMaxRed(): ")
  (stringBuffer:appendint (self:getMaxRed))
  (stringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE"))
  (stringBuffer:append "getMinGreen(): ")
  (stringBuffer:appendint (self:getMinGreen))
  (stringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE"))
  (stringBuffer:append "getMaxGreen(): ")
  (stringBuffer:appendint (self:getMaxGreen))
  (stringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE"))
  (stringBuffer:append "getMinBlue(): ")
  (stringBuffer:appendint (self:getMinGreen))
  (stringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE"))
  (stringBuffer:append "getMaxBlue(): ")
  (stringBuffer:appendint (self:getMaxBlue))
  (tostring stringBuffer))
(do
  (set ColorRange.__tostring (fn [self]
      (self:toString))))
ColorRange

