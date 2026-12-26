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
(var NoShakeAnimationListener (java_lazy "org.allbinary.animation.transition.shake.NoShakeAnimationListener"))
(var ShakeAnimationListener (java_lazy "org.allbinary.animation.transition.shake.ShakeAnimationListener"))
(var ShakeAnimationListenerFactory (java_lazy "org.allbinary.animation.transition.shake.ShakeAnimationListenerFactory"))
(var GameConfigurationCentral (java_lazy "org.allbinary.game.configuration.GameConfigurationCentral"))
(var TickableInterface (java_lazy "org.allbinary.game.tick.TickableInterface"))
(var AllBinaryNoVibration (java_lazy "org.allbinary.media.AllBinaryNoVibration"))
(var AllBinaryVibration (java_lazy "org.allbinary.media.AllBinaryVibration"))
(var AllBinaryVibrationME (java_lazy "org.allbinary.media.AllBinaryVibrationME"))
(var WaypointBehaviorBase (java_lazy "org.allbinary.game.layer.WaypointBehaviorBase"))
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
  (AdvancedRTSProperties.new (ShakeAnimationListenerFactory.getInstance) (AllBinaryVibration.getInstance) (- (band (+ (* ((. (require "allbinary_java") "number_value") (: (. (GameConfigurationCentral.getInstance) "VIBRATION") "getValue") "intValue") 100) 0x80000000) 0xFFFFFFFF) 0x80000000) (WaypointBehaviorBase.new)))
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

