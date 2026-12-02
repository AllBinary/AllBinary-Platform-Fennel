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
(var ColorAverage {})
(tset package.loaded "org.allbinary.media.image.analysis.ColorAverage" ColorAverage)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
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
(set ColorAverage.__index ColorAverage)
(set ColorAverage.className "ColorAverage")
(set ColorAverage.javaClassName "org.allbinary.media.image.analysis.ColorAverage")
(fn ColorAverage._init_fields [self]
  (if (= self.avgRed nil)
    (do
      (set self.avgRed 0.0)))
  (if (= self.avgGreen nil)
    (do
      (set self.avgGreen 0.0)))
  (if (= self.avgBlue nil)
    (do
      (set self.avgBlue 0.0))))
(fn ColorAverage._jinit [self]
  (ColorAverage._init_fields self)
  (self:setAvgRed 0)
  (self:setAvgGreen 0)
  (self:setAvgBlue 0)
  self)
(fn ColorAverage.new [...]
  (var self (setmetatable {} ColorAverage))
  (ColorAverage._jinit self ...)
  self)
(fn ColorAverage.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "getAvgRed(): ")
  (stringBuffer:appendfloat (self:getAvgRed))
  (stringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE"))
  (stringBuffer:append "getAvgRed(): ")
  (stringBuffer:appendfloat (self:getAvgRed))
  (stringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE"))
  (stringBuffer:append "getAvgGreen(): ")
  (stringBuffer:appendfloat (self:getAvgGreen))
  (stringBuffer:append (. (CommonSeps.getInstance) "NEW_LINE"))
  (tostring stringBuffer))
(do
  (set ColorAverage.__tostring (fn [self]
      (self:toString))))
(fn ColorAverage.getAvgRed [self]
  self.avgRed)
(fn ColorAverage.setAvgRed [self avgRed]
  (set self.avgRed avgRed))
(fn ColorAverage.getAvgGreen [self]
  self.avgGreen)
(fn ColorAverage.setAvgGreen [self avgGreen]
  (set self.avgGreen avgGreen))
(fn ColorAverage.getAvgBlue [self]
  self.avgBlue)
(fn ColorAverage.setAvgBlue [self avgBlue]
  (set self.avgBlue avgBlue))
ColorAverage

