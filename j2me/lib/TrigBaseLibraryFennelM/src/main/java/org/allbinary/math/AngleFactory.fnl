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
(var AngleFactory {})
(tset package.loaded "org.allbinary.math.AngleFactory" AngleFactory)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonPhoneStrings (java_lazy "org.allbinary.string.CommonPhoneStrings"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsConstructor (java_lazy "jsinterop.annotations.JsConstructor"))
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
(var Angle (java_lazy "org.allbinary.math.Angle"))
(var FrameUtil (java_lazy "org.allbinary.math.FrameUtil"))
(var NamedAngle (java_lazy "org.allbinary.math.NamedAngle"))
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
(set AngleFactory.__index AngleFactory)
(set AngleFactory.className "AngleFactory")
(set AngleFactory.javaClassName "org.allbinary.math.AngleFactory")
(fn AngleFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.TOTAL_ANGLE 360)
  (set self.QUARTER_TOTAL_ANGLE 90)
  (set self.angleArray (java_new_array nil self.TOTAL_ANGLE))
  (set self.NEGATIVE_ONE (- 1))
  (set self.NOT_ANGLE (NamedAngle.new self.NEGATIVE_ONE (. (CommonStrings.getInstance) "EMPTY")))
  (if (= self.DOWN nil)
    (do
      (set self.DOWN nil)))
  (if (= self.UP nil)
    (do
      (set self.UP nil)))
  (if (= self.LEFT nil)
    (do
      (set self.LEFT nil)))
  (if (= self.RIGHT nil)
    (do
      (set self.RIGHT nil)))
  (set self.frameUtil (FrameUtil.getInstance)))
(fn AngleFactory.getInstance []
  AngleFactory.instance_f)
(fn AngleFactory._jinit [self]
  (AngleFactory._init_fields self)
  (var commonPhoneStrings (CommonPhoneStrings.getInstance))
  (var total (or self.angleArray.n (length self.angleArray)))
  (set self.UP (NamedAngle.new 0 commonPhoneStrings.UP))
  (tset self.angleArray 1 self.UP)
  (for [index 1 (- 90 1)]
    (tset self.angleArray (+ index 1) (Angle.new index)))
  (set self.RIGHT (NamedAngle.new 90 commonPhoneStrings.RIGHT))
  (tset self.angleArray 91 self.RIGHT)
  (for [index 91 (- 180 1)]
    (tset self.angleArray (+ index 1) (Angle.new index)))
  (set self.DOWN (NamedAngle.new 180 commonPhoneStrings.DOWN))
  (tset self.angleArray 181 self.DOWN)
  (for [index 181 (- 270 1)]
    (tset self.angleArray (+ index 1) (Angle.new index)))
  (set self.LEFT (NamedAngle.new 270 commonPhoneStrings.LEFT))
  (tset self.angleArray 271 self.LEFT)
  (for [index 271 (- total 1)]
    (tset self.angleArray (+ index 1) (Angle.new index)))
  self)
(fn AngleFactory.new [...]
  (var self (setmetatable {} AngleFactory))
  (AngleFactory._jinit self ...)
  self)
(fn AngleFactory.getAt [self index]
  (var adjustedIndex (java_int (self.frameUtil:adjustAngleToFrameAngle index)))
  (. self.angleArray (+ adjustedIndex 1)))
(fn AngleFactory.getClosestDirection [self angle]
  (if (or (and (>= angle 315) (< angle 360)) (and (>= angle 0) (< angle 45)))
    (do
      self.UP) (and (>= angle 45) (< angle 135))
    (do
      self.RIGHT) (and (>= angle 135) (< angle 225))
    (do
      self.DOWN) (and (>= angle 225) (< angle 315))
    (do
      self.LEFT)
    (do
      (error ((. (require "java.lang.RuntimeException") "new")) 0)
      (values))))
(fn AngleFactory.getGeneralDirection [self]
  self.NOT_ANGLE)
(fn AngleFactory.main [args]
  (var stringMaker (StringMaker.new))
  (var angleFactory (AngleFactory.getInstance))
  (for [index 0 (- 360 1)]
    (: (: (: (stringMaker:appendint index) "append" (. (CommonSeps.getInstance) "FORWARD_SLASH")) "appendshort" (java_int (: (angleFactory:getClosestDirection index) "getValue"))) "append" (. (CommonSeps.getInstance) "NEW_LINE")))
  (: (LogUtil.getInstance) "putF" (tostring stringMaker) "main" "main")
  (values))
(set AngleFactory.instance_f (AngleFactory.new))
AngleFactory

