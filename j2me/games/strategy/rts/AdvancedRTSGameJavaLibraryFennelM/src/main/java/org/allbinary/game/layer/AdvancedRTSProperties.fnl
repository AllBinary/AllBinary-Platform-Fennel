;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
(var AdvancedRTSProperties {})
(tset package.loaded "org.allbinary.game.layer.AdvancedRTSProperties" AdvancedRTSProperties)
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
(var NoShakeAnimationListener (java_lazy "org.allbinary.animation.transition.shake.NoShakeAnimationListener"))
(var ShakeAnimationListener (java_lazy "org.allbinary.animation.transition.shake.ShakeAnimationListener"))
(var ShakeAnimationListenerFactory (java_lazy "org.allbinary.animation.transition.shake.ShakeAnimationListenerFactory"))
(var GameConfigurationCentral (java_lazy "org.allbinary.game.configuration.GameConfigurationCentral"))
(var TickableInterface (java_lazy "org.allbinary.game.tick.TickableInterface"))
(var AllBinaryNoVibration (java_lazy "org.allbinary.media.AllBinaryNoVibration"))
(var AllBinaryVibration (java_lazy "org.allbinary.media.AllBinaryVibration"))
(var AllBinaryVibrationME (java_lazy "org.allbinary.media.AllBinaryVibrationME"))
(var WaypointBehaviorBase (java_lazy "org.allbinary.game.layer.WaypointBehaviorBase"))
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
(set AdvancedRTSProperties.__index AdvancedRTSProperties)
(set AdvancedRTSProperties.className "AdvancedRTSProperties")
(set AdvancedRTSProperties.javaClassName "org.allbinary.game.layer.AdvancedRTSProperties")
(fn AdvancedRTSProperties._init_fields [self]
  (if (= self.shakeListener nil)
    (do
      (set self.shakeListener nil)))
  (if (= self.vibration nil)
    (do
      (set self.vibration nil)))
  (if (= self.duration nil)
    (do
      (set self.duration 0)))
  (if (= self.waypointBehaviorBase nil)
    (do
      (set self.waypointBehaviorBase nil))))
(fn AdvancedRTSProperties.createPropertiesSimulated []
  (AdvancedRTSProperties.new NoShakeAnimationListener.NO_SHAKE_ANIMATION_LISTENER AllBinaryNoVibration.NO_VIBRATION 0 (WaypointBehaviorBase.new)))
(fn AdvancedRTSProperties.createProperties []
  (AdvancedRTSProperties.new (ShakeAnimationListenerFactory.getInstance) (AllBinaryVibration.getInstance) (* ((. (require "allbinary_java") "number_value") (: (. (GameConfigurationCentral.getInstance) "VIBRATION") "getValue") "intValue") 100) (WaypointBehaviorBase.new)))
(fn AdvancedRTSProperties._jinit [self shakeListener vibration duration waypointBehaviorBase]
  (AdvancedRTSProperties._init_fields self)
  (set self.shakeListener shakeListener)
  (set self.vibration vibration)
  (set self.duration duration)
  (set self.waypointBehaviorBase waypointBehaviorBase)
  self)
(fn AdvancedRTSProperties.new [...]
  (var self (setmetatable {} AdvancedRTSProperties))
  (AdvancedRTSProperties._jinit self ...)
  self)
AdvancedRTSProperties

