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
(var FrameUtil {})
(tset package.loaded "org.allbinary.math.FrameUtil" FrameUtil)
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
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsConstructor (java_lazy "jsinterop.annotations.JsConstructor"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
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
(set FrameUtil.__index FrameUtil)
(set FrameUtil.className "FrameUtil")
(set FrameUtil.javaClassName "org.allbinary.math.FrameUtil")
(fn FrameUtil.getInstance []
  FrameUtil.instance_f)
(fn FrameUtil._jinit [self]
  self)
(fn FrameUtil.new [...]
  (var self (setmetatable {} FrameUtil))
  (FrameUtil._jinit self ...)
  self)
(fn FrameUtil.getFrameForAngle [self angle angleIncrement]
  (java_idiv (self:adjustAngleToFrameAngle angle) angleIncrement))
(fn FrameUtil.getFrameAngle [self frame angleIncrement]
  (var frameAngle (- (* angleIncrement frame) 90))
  (self:adjustAngleToFrameAngle frameAngle))
(fn FrameUtil.adjustAngleToFrameAngle [self currentAngle]
  (var currentAngle currentAngle)
  (var angleFactory (AngleFactory.getInstance))
  (if (> currentAngle 359)
    (do
      (set currentAngle (- currentAngle angleFactory.TOTAL_ANGLE))
      (while (> currentAngle 359)
        (set currentAngle (- currentAngle angleFactory.TOTAL_ANGLE)))))
  (if (< currentAngle 0)
    (do
      (set currentAngle (+ currentAngle angleFactory.TOTAL_ANGLE))
      (while (< currentAngle 0)
        (set currentAngle (+ currentAngle angleFactory.TOTAL_ANGLE)))))
  currentAngle)
(set FrameUtil.instance_f (FrameUtil.new))
FrameUtil

