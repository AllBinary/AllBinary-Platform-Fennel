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
(var AngleIncrementInfo {})
(tset package.loaded "org.allbinary.math.AngleIncrementInfo" AngleIncrementInfo)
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
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsConstructor (java_lazy "jsinterop.annotations.JsConstructor"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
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
(set AngleIncrementInfo.__index AngleIncrementInfo)
(set AngleIncrementInfo.className "AngleIncrementInfo")
(set AngleIncrementInfo.javaClassName "org.allbinary.math.AngleIncrementInfo")
(fn AngleIncrementInfo._init_fields [self]
  (if (= self.angleIncrement nil)
    (do
      (set self.angleIncrement 0)))
  (if (= self.DOWN_FRAME nil)
    (do
      (set self.DOWN_FRAME nil)))
  (if (= self.UP_FRAME nil)
    (do
      (set self.UP_FRAME nil)))
  (if (= self.LEFT_FRAME nil)
    (do
      (set self.LEFT_FRAME nil)))
  (if (= self.RIGHT_FRAME nil)
    (do
      (set self.RIGHT_FRAME nil)))
  (set self.frameUtil (FrameUtil.getInstance)))
(fn AngleIncrementInfo._jinit [self angleIncrement]
  (AngleIncrementInfo._init_fields self)
  (set self.angleIncrement angleIncrement)
  (var angleFactory (AngleFactory.getInstance))
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (set self.DOWN_FRAME (smallIntegerSingletonFactory:getAt (/ (angleFactory.DOWN:getValue) self.angleIncrement)))
  (set self.UP_FRAME (smallIntegerSingletonFactory:getAt (java_int (angleFactory.UP:getValue))))
  (set self.LEFT_FRAME (smallIntegerSingletonFactory:getAt (/ (angleFactory.LEFT:getValue) self.angleIncrement)))
  (set self.RIGHT_FRAME (smallIntegerSingletonFactory:getAt (/ (angleFactory.RIGHT:getValue) self.angleIncrement)))
  self)
(fn AngleIncrementInfo.new [...]
  (var self (setmetatable {} AngleIncrementInfo))
  (AngleIncrementInfo._jinit self ...)
  self)
(fn AngleIncrementInfo.getFrameAngle [self frame]
  (self.frameUtil:getFrameAngle frame self.angleIncrement))
(fn AngleIncrementInfo.getAngleIncrement [self]
  self.angleIncrement)
(fn AngleIncrementInfo.toString [self]
  (tostring (: (: (StringMaker.new) "append" AngleIncrementInfo.INCREMENT) "appendshort" self.angleIncrement)))
(do
  (set AngleIncrementInfo.__tostring (fn [self]
      (self:toString))))
(fn AngleIncrementInfo.getClosestGeneralDirection [self angle]
  (var closestDirection (: (SmallIntegerSingletonFactory.getInstance) "getAt" 360))
  (if (< (- ((. (require "allbinary_java") "number_value") self.UP_FRAME "intValue") angle) (- ((. (require "allbinary_java") "number_value") closestDirection "intValue") angle))
    (do
      (set closestDirection self.UP_FRAME)))
  (if (< (- ((. (require "allbinary_java") "number_value") self.DOWN_FRAME "intValue") angle) (- ((. (require "allbinary_java") "number_value") closestDirection "intValue") angle))
    (do
      (set closestDirection self.DOWN_FRAME)))
  (if (< (- ((. (require "allbinary_java") "number_value") self.LEFT_FRAME "intValue") angle) (- ((. (require "allbinary_java") "number_value") closestDirection "intValue") angle))
    (do
      (set closestDirection self.LEFT_FRAME)))
  (if (< (- ((. (require "allbinary_java") "number_value") self.RIGHT_FRAME "intValue") angle) (- ((. (require "allbinary_java") "number_value") closestDirection "intValue") angle))
    (do
      (set closestDirection self.RIGHT_FRAME)))
  ((. (require "allbinary_java") "number_value") closestDirection "intValue"))
(set AngleIncrementInfo.INCREMENT "Inc: ")
AngleIncrementInfo

