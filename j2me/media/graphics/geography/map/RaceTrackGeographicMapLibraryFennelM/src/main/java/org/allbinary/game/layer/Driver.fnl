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
;; package org.allbinary.game.layer
(var Driver {})
(tset package.loaded "org.allbinary.game.layer.Driver" Driver)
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
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var Aggression (java_lazy "org.allbinary.game.layer.Aggression"))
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
(set Driver.__index Driver)
(set Driver.className "Driver")
(set Driver.javaClassName "org.allbinary.game.layer.Driver")
(fn Driver._init_fields [self]
  (set self.turnSpeed_pDriver (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0))
  (set self.trackPathSelectionSkill_pDriver (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0))
  (if (= self.aggression_pDriver nil)
    (do
      (set self.aggression_pDriver nil))))
(fn Driver._jinit [self turnSpeed trackPathSelectionSkill aggression]
  (Driver._init_fields self)
  (self:setTurnSpeed turnSpeed)
  (self:setTrackPathSelectionSkill trackPathSelectionSkill)
  (set self.aggression_pDriver aggression)
  self)
(fn Driver.new [...]
  (var self (setmetatable {} Driver))
  (Driver._jinit self ...)
  self)
(fn Driver.getTurnSpeed [self]
  self.turnSpeed_pDriver)
(fn Driver.setTurnSpeed [self turnSpeed]
  (set self.turnSpeed_pDriver turnSpeed))
(fn Driver.getTrackPathSelectionSkill [self]
  self.trackPathSelectionSkill_pDriver)
(fn Driver.setTrackPathSelectionSkill [self trackPathSelectionSkill]
  (set self.trackPathSelectionSkill_pDriver trackPathSelectionSkill))
(fn Driver.getAggression [self]
  self.aggression_pDriver)
(fn Driver.setAggression [self aggression]
  (set self.aggression_pDriver aggression))
(set Driver.NULL_DRIVER (Driver.new (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0) (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0) (Aggression.new (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0) (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0) (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0))))
Driver

