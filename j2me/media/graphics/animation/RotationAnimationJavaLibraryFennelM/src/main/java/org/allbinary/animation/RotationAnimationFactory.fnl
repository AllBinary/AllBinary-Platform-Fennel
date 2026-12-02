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
;; package org.allbinary.animation
(var RotationAnimationFactory {})
(tset package.loaded "org.allbinary.animation.RotationAnimationFactory" RotationAnimationFactory)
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
(var GameConfigurationCentral (java_lazy "org.allbinary.game.configuration.GameConfigurationCentral"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
(var AngleInfo (java_lazy "org.allbinary.math.AngleInfo"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var AnimationInterfaceFactoryInterface (require "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var ProceduralAnimationInterfaceFactoryInterface (require "org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationBehavior (java_lazy "org.allbinary.animation.AnimationBehavior"))
(var NullRotationAnimation (java_lazy "org.allbinary.animation.NullRotationAnimation"))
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
(set RotationAnimationFactory.__index RotationAnimationFactory)
(set RotationAnimationFactory.className "RotationAnimationFactory")
(set RotationAnimationFactory.javaClassName "org.allbinary.animation.RotationAnimationFactory")
(set RotationAnimationFactory.java_implements " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface ")
(do
  (set RotationAnimationFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface])))
(fn RotationAnimationFactory._init_fields [self]
  (if (= self.totalAngle nil)
    (do
      (set self.totalAngle 0)))
  (if (= self.angleIncrement nil)
    (do
      (set self.angleIncrement 0))))
(fn RotationAnimationFactory.createFactory []
  (var totalAngle (. (AngleFactory.getInstance) "TOTAL_ANGLE"))
  (RotationAnimationFactory.new totalAngle (java_int (/ totalAngle (: (GameConfigurationCentral.getInstance) "getGameControlFidelity")))))
(fn RotationAnimationFactory._jinit [self totalAngle angleIncrement]
  (RotationAnimationFactory._init_fields self)
  (set self.totalAngle totalAngle)
  (set self.angleIncrement angleIncrement)
  self)
(fn RotationAnimationFactory.new [...]
  (var self (setmetatable {} RotationAnimationFactory))
  (RotationAnimationFactory._jinit self ...)
  self)
(fn RotationAnimationFactory.getInstance [self instanceId]
  (NullRotationAnimation.createTotalAngle (AngleInfo.getInstance self.angleIncrement) self.totalAngle (AnimationBehavior.getInstance)))
(fn RotationAnimationFactory.getInstanceAnimation [self animationInterface]
  (NullRotationAnimation.createTotalAngle (AngleInfo.getInstance self.angleIncrement) self.totalAngle (AnimationBehavior.getInstance)))
(fn RotationAnimationFactory.setInitialScale [self scaleProperties] nil)
RotationAnimationFactory

