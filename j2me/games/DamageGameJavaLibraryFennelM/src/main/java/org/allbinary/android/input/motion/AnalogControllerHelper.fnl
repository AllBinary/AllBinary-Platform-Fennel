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
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var AnalogControllerConfigurationFactory (java_lazy "org.allbinary.android.input.motion.AnalogControllerConfigurationFactory"))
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
(set AnalogControllerHelper.__index AnalogControllerHelper)
(set AnalogControllerHelper.className "AnalogControllerHelper")
(set AnalogControllerHelper.javaClassName "org.allbinary.android.input.motion.AnalogControllerHelper")
(fn AnalogControllerHelper._init_fields [self]
  (if (= self.reduceTimeFactor nil)
    (do
      (set self.reduceTimeFactor 0)))
  (set self.SCALE_VALUE (. (AnalogControllerConfigurationFactory.getInstance) "SCALE_VALUE"))
  (set self.rightTimeElapsedHelper (TimeDelayHelper.new 0))
  (set self.leftTimeElapsedHelper (TimeDelayHelper.new 0))
  (set self.downTimeElapsedHelper (TimeDelayHelper.new 0))
  (set self.upTimeElapsedHelper (TimeDelayHelper.new 0)))
(fn AnalogControllerHelper._jinit [self reduceTimeFactor]
  (AnalogControllerHelper._init_fields self)
  (set self.reduceTimeFactor reduceTimeFactor)
  self)
(fn AnalogControllerHelper.new [...]
  (var self (setmetatable {} AnalogControllerHelper))
  (AnalogControllerHelper._jinit self ...)
  self)
(fn AnalogControllerHelper.right [self collidableDestroyableDamageableLayer xAnalogValue]
  (set self.rightTimeElapsedHelper.delay (// (- self.SCALE_VALUE xAnalogValue) (lshift 1 self.reduceTimeFactor)))
  (if (self.rightTimeElapsedHelper:isTimeTNT)
    (do
      (collidableDestroyableDamageableLayer:right))))
(fn AnalogControllerHelper.left [self collidableDestroyableDamageableLayer xAnalogValue]
  (set self.leftTimeElapsedHelper.delay (// (+ self.SCALE_VALUE xAnalogValue) (lshift 1 self.reduceTimeFactor)))
  (if (self.leftTimeElapsedHelper:isTimeTNT)
    (do
      (collidableDestroyableDamageableLayer:left))))
(fn AnalogControllerHelper.up [self collidableDestroyableDamageableLayer xAnalogValue]
  (set self.upTimeElapsedHelper.delay (// (- self.SCALE_VALUE xAnalogValue) (lshift 1 self.reduceTimeFactor)))
  (if (self.upTimeElapsedHelper:isTimeTNT)
    (do
      (collidableDestroyableDamageableLayer:up))))
(fn AnalogControllerHelper.down [self collidableDestroyableDamageableLayer xAnalogValue]
  (set self.downTimeElapsedHelper.delay (// (+ self.SCALE_VALUE xAnalogValue) (lshift 1 self.reduceTimeFactor)))
  (if (self.downTimeElapsedHelper:isTimeTNT)
    (do
      (collidableDestroyableDamageableLayer:down))))
AnalogControllerHelper

