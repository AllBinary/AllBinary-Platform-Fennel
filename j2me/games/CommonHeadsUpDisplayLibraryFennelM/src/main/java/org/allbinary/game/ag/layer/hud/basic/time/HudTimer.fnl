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
(var PrimitiveLongSingleton (java_lazy "org.allbinary.logic.math.PrimitiveLongSingleton"))
(var PrimitiveLongUtil (java_lazy "org.allbinary.logic.math.PrimitiveLongUtil"))
(var GameTickTimeDelayHelper (java_lazy "org.allbinary.time.GameTickTimeDelayHelper"))
(var GameTickTimeDelayHelperFactory (java_lazy "org.allbinary.time.GameTickTimeDelayHelperFactory"))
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
(set HudTimer.__index HudTimer)
(set HudTimer.className "HudTimer")
(set HudTimer.javaClassName "org.allbinary.game.ag.layer.hud.basic.time.HudTimer")
(fn HudTimer._init_fields [self]
  (set self.startTime (- 1))
  (if (= self.hundredthTime nil)
    (do
      (set self.hundredthTime 0)))
  (if (= self.maxTime nil)
    (do
      (set self.maxTime 0)))
  (if (= self.modifier nil)
    (do
      (set self.modifier 0)))
  (set self.hundrethsString (. (PrimitiveLongSingleton.getInstance) "ZERO"))
  (set self.totalDigits 1)
  (if (= self.primitiveLongUtil nil)
    (do
      (set self.primitiveLongUtil nil)))
  (set self.MAX ["L" "O" "L"])
  (set self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance)))
(fn HudTimer._jinit [self maxTime]
  (HudTimer._init_fields self)
  (set self.primitiveLongUtil (PrimitiveLongUtil.createPowerOfTen maxTime))
  (set self.maxTime maxTime)
  self)
(fn HudTimer.new [...]
  (var self (setmetatable {} HudTimer))
  (HudTimer._jinit self ...)
  self)
(fn HudTimer.start [self]
  (set self.hundredthTime 0)
  (set self.startTime self.gameTickTimeDelayHelper.startTime))
(fn HudTimer.get [self]
  self.hundredthTime)
(fn HudTimer.update [self]
  (var lastLowerTime self.hundredthTime)
  (var currentTime (- (+ self.modifier self.gameTickTimeDelayHelper.startTime) self.startTime))
  (if (< currentTime 0)
    (do
      (set currentTime 0)))
  (set self.hundredthTime (java_idiv currentTime 100))
  (if (>= self.hundredthTime self.maxTime)
    (do
      (if (> self.startTime 0)
        (do
          (set self.hundrethsString self.MAX)))) (not (rawequal lastLowerTime self.hundredthTime))
    (do
      (set self.hundrethsString (self.primitiveLongUtil:getCharArray self.hundredthTime))
      (set self.totalDigits (self.primitiveLongUtil:getCurrentTotalDigits)))))
(fn HudTimer.reduce [self value]
  (set self.modifier (- self.modifier value)))
(fn HudTimer.add [self value]
  (set self.modifier (+ self.modifier value)))
(fn HudTimer.getTimeChars [self]
  self.hundrethsString)
(fn HudTimer.getCurrentTotalDigits [self]
  self.totalDigits)
HudTimer

