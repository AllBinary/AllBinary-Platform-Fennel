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
;; package org.allbinary.math
(var AngleInfo {})
(tset package.loaded "org.allbinary.math.AngleInfo" AngleInfo)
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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsConstructor (java_lazy "jsinterop.annotations.JsConstructor"))
(var AngleIncrementInfo (java_lazy "org.allbinary.math.AngleIncrementInfo"))
(var AngleIncrementInfoFactory (java_lazy "org.allbinary.math.AngleIncrementInfoFactory"))
(var FrameUtil (java_lazy "org.allbinary.math.FrameUtil"))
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
(set AngleInfo.__index AngleInfo)
(set AngleInfo.className "AngleInfo")
(set AngleInfo.javaClassName "org.allbinary.math.AngleInfo")
(fn AngleInfo._init_fields [self]
  (if (= self.angleIncrementInfo nil)
    (do
      (set self.angleIncrementInfo nil)))
  (set self.angle 0)
  (set self.frameUtil (FrameUtil.getInstance)))
(fn AngleInfo.getInstance [angleIncrement]
  (AngleInfo.new (: (AngleIncrementInfoFactory.getInstance) "getAt" angleIncrement)))
(fn AngleInfo._jinit [self angleIncrementInfo]
  (AngleInfo._init_fields self)
  (set self.angleIncrementInfo angleIncrementInfo)
  self)
(fn AngleInfo.new [...]
  (var self (setmetatable {} AngleInfo))
  (AngleInfo._jinit self ...)
  self)
(fn AngleInfo.adjustAngle [self frame]
  (var newAngle (- (* (self.angleIncrementInfo:getAngleIncrement) frame) 90))
  (self:setAngle (java_int (self.frameUtil:adjustAngleToFrameAngle newAngle)))
  (values))
(fn AngleInfo.getAngle [self]
  self.angle)
(fn AngleInfo.setAngle [self angle]
  (set self.angle angle))
(fn AngleInfo.getAngleIncrementInfo [self]
  self.angleIncrementInfo)
(fn AngleInfo.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append AngleInfo.ANGLE)
  (stringBuffer:appendshort self.angle)
  (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (stringBuffer:append (: (StringUtil.getInstance) "toString" (self:getAngleIncrementInfo)))
  (tostring stringBuffer))
(do
  (set AngleInfo.__tostring (fn [self]
      (self:toString))))
(set AngleInfo.ANGLE "Angle: ")
AngleInfo

