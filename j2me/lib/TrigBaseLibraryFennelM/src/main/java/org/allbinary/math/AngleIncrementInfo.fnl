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
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsConstructor (java_lazy "jsinterop.annotations.JsConstructor"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
(var FrameUtil (java_lazy "org.allbinary.math.FrameUtil"))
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
(set AngleIncrementInfo.__index AngleIncrementInfo)
(set AngleIncrementInfo.className "AngleIncrementInfo")
(set AngleIncrementInfo.javaClassName "org.allbinary.math.AngleIncrementInfo")
(fn AngleIncrementInfo._init_fields [self]
  (if (= self.angleIncrement_pAngleIncrementInfo nil)
    (do
      (set self.angleIncrement_pAngleIncrementInfo 0)))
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
  (set self.frameUtil_pAngleIncrementInfo (FrameUtil.getInstance)))
(fn AngleIncrementInfo._jinit [self angleIncrement]
  (AngleIncrementInfo._init_fields self)
  (set self.angleIncrement_pAngleIncrementInfo angleIncrement)
  (var angleFactory (AngleFactory.getInstance))
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (set self.DOWN_FRAME (smallIntegerSingletonFactory:getAt (java_idiv (angleFactory.DOWN:getValue) self.angleIncrement_pAngleIncrementInfo)))
  (set self.UP_FRAME (smallIntegerSingletonFactory:getAt (angleFactory.UP:getValue)))
  (set self.LEFT_FRAME (smallIntegerSingletonFactory:getAt (java_idiv (angleFactory.LEFT:getValue) self.angleIncrement_pAngleIncrementInfo)))
  (set self.RIGHT_FRAME (smallIntegerSingletonFactory:getAt (java_idiv (angleFactory.RIGHT:getValue) self.angleIncrement_pAngleIncrementInfo)))
  self)
(fn AngleIncrementInfo.new [...]
  (var self (setmetatable {} AngleIncrementInfo))
  (AngleIncrementInfo._jinit self ...)
  self)
(fn AngleIncrementInfo.getFrameAngle [self frame]
  (self.frameUtil_pAngleIncrementInfo:getFrameAngle frame self.angleIncrement_pAngleIncrementInfo))
(fn AngleIncrementInfo.getAngleIncrement [self]
  self.angleIncrement_pAngleIncrementInfo)
(fn AngleIncrementInfo.toString [self]
  ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" AngleIncrementInfo.INCREMENT) "appendshort" self.angleIncrement_pAngleIncrementInfo)))
(do
  (set AngleIncrementInfo.__tostring (fn [self]
      (self:toString))))
(fn AngleIncrementInfo.getClosestGeneralDirection [self angle]
  (var closestDirection (: (SmallIntegerSingletonFactory.getInstance) "getAt" 360))
  (if (< (- (band (+ (- ((. (require "allbinary_java") "number_value") self.UP_FRAME "intValue") angle) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- ((. (require "allbinary_java") "number_value") closestDirection "intValue") angle) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (set closestDirection self.UP_FRAME)))
  (if (< (- (band (+ (- ((. (require "allbinary_java") "number_value") self.DOWN_FRAME "intValue") angle) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- ((. (require "allbinary_java") "number_value") closestDirection "intValue") angle) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (set closestDirection self.DOWN_FRAME)))
  (if (< (- (band (+ (- ((. (require "allbinary_java") "number_value") self.LEFT_FRAME "intValue") angle) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- ((. (require "allbinary_java") "number_value") closestDirection "intValue") angle) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (set closestDirection self.LEFT_FRAME)))
  (if (< (- (band (+ (- ((. (require "allbinary_java") "number_value") self.RIGHT_FRAME "intValue") angle) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- ((. (require "allbinary_java") "number_value") closestDirection "intValue") angle) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (set closestDirection self.RIGHT_FRAME)))
  ((. (require "allbinary_java") "number_value") closestDirection "intValue"))
(set AngleIncrementInfo.INCREMENT "Inc: ")
AngleIncrementInfo

