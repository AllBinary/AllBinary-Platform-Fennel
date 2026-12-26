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
;; package org.allbinary.android.input.motion
(var AnalogControllerHelper {})
(tset package.loaded "org.allbinary.android.input.motion.AnalogControllerHelper" AnalogControllerHelper)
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
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var AnalogControllerConfigurationFactory (java_lazy "org.allbinary.android.input.motion.AnalogControllerConfigurationFactory"))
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
(set AnalogControllerHelper.__index AnalogControllerHelper)
(set AnalogControllerHelper.className "AnalogControllerHelper")
(set AnalogControllerHelper.javaClassName "org.allbinary.android.input.motion.AnalogControllerHelper")
(fn AnalogControllerHelper._init_fields [self]
  (if (= self.reduceTimeFactor_pAnalogControllerHelper nil)
    (do
      (set self.reduceTimeFactor_pAnalogControllerHelper 0)))
  (set self.SCALE_VALUE_pAnalogControllerHelper (. (AnalogControllerConfigurationFactory.getInstance) "SCALE_VALUE"))
  (set self.rightTimeElapsedHelper_pAnalogControllerHelper (TimeDelayHelper.new 0))
  (set self.leftTimeElapsedHelper_pAnalogControllerHelper (TimeDelayHelper.new 0))
  (set self.downTimeElapsedHelper_pAnalogControllerHelper (TimeDelayHelper.new 0))
  (set self.upTimeElapsedHelper_pAnalogControllerHelper (TimeDelayHelper.new 0)))
(fn AnalogControllerHelper._jinit [self reduceTimeFactor]
  (AnalogControllerHelper._init_fields self)
  (set self.reduceTimeFactor_pAnalogControllerHelper reduceTimeFactor)
  self)
(fn AnalogControllerHelper.new [...]
  (var self (setmetatable {} AnalogControllerHelper))
  (AnalogControllerHelper._jinit self ...)
  self)
(fn AnalogControllerHelper.right [self collidableDestroyableDamageableLayer xAnalogValue]
  (set self.rightTimeElapsedHelper_pAnalogControllerHelper.delay (// (- (band (+ (- self.SCALE_VALUE_pAnalogControllerHelper xAnalogValue) 0x80000000) 0xFFFFFFFF) 0x80000000) (lshift 1 (band self.reduceTimeFactor_pAnalogControllerHelper 31))))
  (if (self.rightTimeElapsedHelper_pAnalogControllerHelper:isTimeTNT)
    (do
      (collidableDestroyableDamageableLayer:right))))
(fn AnalogControllerHelper.left [self collidableDestroyableDamageableLayer xAnalogValue]
  (set self.leftTimeElapsedHelper_pAnalogControllerHelper.delay (// (- (band (+ (+ self.SCALE_VALUE_pAnalogControllerHelper xAnalogValue) 0x80000000) 0xFFFFFFFF) 0x80000000) (lshift 1 (band self.reduceTimeFactor_pAnalogControllerHelper 31))))
  (if (self.leftTimeElapsedHelper_pAnalogControllerHelper:isTimeTNT)
    (do
      (collidableDestroyableDamageableLayer:left))))
(fn AnalogControllerHelper.up [self collidableDestroyableDamageableLayer xAnalogValue]
  (set self.upTimeElapsedHelper_pAnalogControllerHelper.delay (// (- (band (+ (- self.SCALE_VALUE_pAnalogControllerHelper xAnalogValue) 0x80000000) 0xFFFFFFFF) 0x80000000) (lshift 1 (band self.reduceTimeFactor_pAnalogControllerHelper 31))))
  (if (self.upTimeElapsedHelper_pAnalogControllerHelper:isTimeTNT)
    (do
      (collidableDestroyableDamageableLayer:up))))
(fn AnalogControllerHelper.down [self collidableDestroyableDamageableLayer xAnalogValue]
  (set self.downTimeElapsedHelper_pAnalogControllerHelper.delay (// (- (band (+ (+ self.SCALE_VALUE_pAnalogControllerHelper xAnalogValue) 0x80000000) 0xFFFFFFFF) 0x80000000) (lshift 1 (band self.reduceTimeFactor_pAnalogControllerHelper 31))))
  (if (self.downTimeElapsedHelper_pAnalogControllerHelper:isTimeTNT)
    (do
      (collidableDestroyableDamageableLayer:down))))
AnalogControllerHelper

