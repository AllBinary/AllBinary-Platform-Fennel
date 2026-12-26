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
;; package org.allbinary.game.ag.layer.hud.basic.time
(var HudTimer {})
(tset package.loaded "org.allbinary.game.ag.layer.hud.basic.time.HudTimer" HudTimer)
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
(var PrimitiveLongSingleton (java_lazy "org.allbinary.logic.math.PrimitiveLongSingleton"))
(var PrimitiveLongUtil (java_lazy "org.allbinary.logic.math.PrimitiveLongUtil"))
(var GameTickTimeDelayHelper (java_lazy "org.allbinary.time.GameTickTimeDelayHelper"))
(var GameTickTimeDelayHelperFactory (java_lazy "org.allbinary.time.GameTickTimeDelayHelperFactory"))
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
(set HudTimer.__index HudTimer)
(set HudTimer.className "HudTimer")
(set HudTimer.javaClassName "org.allbinary.game.ag.layer.hud.basic.time.HudTimer")
(fn HudTimer._init_fields [self]
  (set self.startTime_pHudTimer (- 1))
  (if (= self.hundredthTime_pHudTimer nil)
    (do
      (set self.hundredthTime_pHudTimer 0)))
  (if (= self.maxTime_pHudTimer nil)
    (do
      (set self.maxTime_pHudTimer 0)))
  (if (= self.modifier_pHudTimer nil)
    (do
      (set self.modifier_pHudTimer 0)))
  (set self.hundrethsString_pHudTimer (. (PrimitiveLongSingleton.getInstance) "ZERO"))
  (set self.totalDigits_pHudTimer 1)
  (if (= self.primitiveLongUtil_pHudTimer nil)
    (do
      (set self.primitiveLongUtil_pHudTimer nil)))
  (set self.MAX_pHudTimer ["L" "O" "L"])
  (set self.gameTickTimeDelayHelper_pHudTimer (GameTickTimeDelayHelperFactory.getInstance)))
(fn HudTimer._jinit [self maxTime]
  (HudTimer._init_fields self)
  (set self.primitiveLongUtil_pHudTimer (PrimitiveLongUtil.createPowerOfTen maxTime))
  (set self.maxTime_pHudTimer maxTime)
  self)
(fn HudTimer.new [...]
  (var self (setmetatable {} HudTimer))
  (HudTimer._jinit self ...)
  self)
(fn HudTimer.start [self]
  (set self.hundredthTime_pHudTimer 0)
  (set self.startTime_pHudTimer self.gameTickTimeDelayHelper_pHudTimer.startTime))
(fn HudTimer.get [self]
  self.hundredthTime_pHudTimer)
(fn HudTimer.update [self]
  (var lastLowerTime self.hundredthTime_pHudTimer)
  (var currentTime (- (+ self.modifier_pHudTimer self.gameTickTimeDelayHelper_pHudTimer.startTime) self.startTime_pHudTimer))
  (if (< currentTime 0)
    (do
      (set currentTime 0)))
  (set self.hundredthTime_pHudTimer (java_ldiv currentTime 100))
  (if (>= self.hundredthTime_pHudTimer self.maxTime_pHudTimer)
    (do
      (if (> self.startTime_pHudTimer 0)
        (do
          (set self.hundrethsString_pHudTimer self.MAX_pHudTimer)))) (not (rawequal lastLowerTime self.hundredthTime_pHudTimer))
    (do
      (set self.hundrethsString_pHudTimer (self.primitiveLongUtil_pHudTimer:getCharArray (- (band (+ self.hundredthTime_pHudTimer 0x80000000) 0xFFFFFFFF) 0x80000000)))
      (set self.totalDigits_pHudTimer (self.primitiveLongUtil_pHudTimer:getCurrentTotalDigits)))))
(fn HudTimer.reduce [self value]
  (set self.modifier_pHudTimer (- self.modifier_pHudTimer value)))
(fn HudTimer.add [self value]
  (set self.modifier_pHudTimer (+ self.modifier_pHudTimer value)))
(fn HudTimer.getTimeChars [self]
  self.hundrethsString_pHudTimer)
(fn HudTimer.getCurrentTotalDigits [self]
  self.totalDigits_pHudTimer)
HudTimer

