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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set AngleFactory.__index AngleFactory)
(set AngleFactory.className "AngleFactory")
(set AngleFactory.javaClassName "org.allbinary.math.AngleFactory")
(fn AngleFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.TOTAL_ANGLE 360)
  (set self.QUARTER_TOTAL_ANGLE 90)
  (set self.angleArray_pAngleFactory (java_new_array nil self.TOTAL_ANGLE))
  (set self.NEGATIVE_ONE_pAngleFactory (- (band (+ (- 1) 0x8000) 0xFFFF) 0x8000))
  (set self.NOT_ANGLE (NamedAngle.new self.NEGATIVE_ONE_pAngleFactory (. (CommonStrings.getInstance) "EMPTY")))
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
  (set self.frameUtil_pAngleFactory (FrameUtil.getInstance)))
(fn AngleFactory.getInstance []
  AngleFactory.instance_f)
(fn AngleFactory._jinit [self]
  (AngleFactory._init_fields self)
  (var commonPhoneStrings (CommonPhoneStrings.getInstance))
  (var total (- (band (+ (or self.angleArray_pAngleFactory.n (length self.angleArray_pAngleFactory)) 0x8000) 0xFFFF) 0x8000))
  (set self.UP (NamedAngle.new (- (band (+ 0 0x8000) 0xFFFF) 0x8000) commonPhoneStrings.UP))
  (tset self.angleArray_pAngleFactory 1 self.UP)
  (for [index 1 (- 90 1)]
    (tset self.angleArray_pAngleFactory (+ index 1) (Angle.new (- (band (+ index 0x8000) 0xFFFF) 0x8000))))
  (set self.RIGHT (NamedAngle.new (- (band (+ 90 0x8000) 0xFFFF) 0x8000) commonPhoneStrings.RIGHT))
  (tset self.angleArray_pAngleFactory 91 self.RIGHT)
  (for [index 91 (- 180 1)]
    (tset self.angleArray_pAngleFactory (+ index 1) (Angle.new (- (band (+ index 0x8000) 0xFFFF) 0x8000))))
  (set self.DOWN (NamedAngle.new (- (band (+ 180 0x8000) 0xFFFF) 0x8000) commonPhoneStrings.DOWN))
  (tset self.angleArray_pAngleFactory 181 self.DOWN)
  (for [index 181 (- 270 1)]
    (tset self.angleArray_pAngleFactory (+ index 1) (Angle.new (- (band (+ index 0x8000) 0xFFFF) 0x8000))))
  (set self.LEFT (NamedAngle.new (- (band (+ 270 0x8000) 0xFFFF) 0x8000) commonPhoneStrings.LEFT))
  (tset self.angleArray_pAngleFactory 271 self.LEFT)
  (for [index 271 (- total 1)]
    (tset self.angleArray_pAngleFactory (+ index 1) (Angle.new (- (band (+ index 0x8000) 0xFFFF) 0x8000))))
  self)
(fn AngleFactory.new [...]
  (var self (setmetatable {} AngleFactory))
  (AngleFactory._jinit self ...)
  self)
(fn AngleFactory.getAt [self index]
  (var adjustedIndex (self.frameUtil_pAngleFactory:adjustAngleToFrameAngle index))
  (. self.angleArray_pAngleFactory (+ adjustedIndex 1)))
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
    (: (: (: (stringMaker:appendint index) "append" (. (CommonSeps.getInstance) "FORWARD_SLASH")) "appendshort" (: (angleFactory:getClosestDirection index) "getValue")) "append" (. (CommonSeps.getInstance) "NEW_LINE")))
  (: (LogUtil.getInstance) "putF" ((. (require "allbinary_java") "to_string") stringMaker) "main" "main")
  (values))
(set AngleFactory.instance_f (AngleFactory.new))
AngleFactory

