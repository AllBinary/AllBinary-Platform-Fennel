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
;; package org.allbinary.animation.image
(var PooledImageArrayRotationAnimationFactory {})
(tset package.loaded "org.allbinary.animation.image.PooledImageArrayRotationAnimationFactory" PooledImageArrayRotationAnimationFactory)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationBehaviorFactory (java_lazy "org.allbinary.animation.AnimationBehaviorFactory"))
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var GameConfigurationCentral (java_lazy "org.allbinary.game.configuration.GameConfigurationCentral"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var ImageToRotationImageArrayUtil (java_lazy "org.allbinary.media.image.ImageToRotationImageArrayUtil"))
(var AdjustedImageArrayRotationAnimation (java_lazy "org.allbinary.animation.image.AdjustedImageArrayRotationAnimation"))
(var ImageArrayRotationAnimationInfo (java_lazy "org.allbinary.animation.image.ImageArrayRotationAnimationInfo"))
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
(set PooledImageArrayRotationAnimationFactory.__index PooledImageArrayRotationAnimationFactory)
(set PooledImageArrayRotationAnimationFactory.className "PooledImageArrayRotationAnimationFactory")
(set PooledImageArrayRotationAnimationFactory.javaClassName "org.allbinary.animation.image.PooledImageArrayRotationAnimationFactory")
(set PooledImageArrayRotationAnimationFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set PooledImageArrayRotationAnimationFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn PooledImageArrayRotationAnimationFactory._init_fields [self]
  (set self.allBinaryImageRotationAnimationInfo (. (NullUtil.getInstance) "NULL_OBJECT"))
  (if (= self.animationBehaviorFactory nil)
    (do
      (set self.animationBehaviorFactory nil))))
(fn PooledImageArrayRotationAnimationFactory.createFactory [image animationBehaviorFactory]
  (var totalAngle (java_int (. (AngleFactory.getInstance) "TOTAL_ANGLE")))
  (var angleIncrement (/ totalAngle (: (GameConfigurationCentral.getInstance) "getGameControlFidelity")))
  (PooledImageArrayRotationAnimationFactory.new image (image:getWidth) (image:getHeight) (- (// (pick-values 1 (image:getWidth)) (lshift 1 2))) (- (// (pick-values 1 (image:getHeight)) (lshift 1 2))) angleIncrement animationBehaviorFactory))
(fn PooledImageArrayRotationAnimationFactory.createDXY [image dx dy animationBehaviorFactory]
  (var totalAngle (java_int (. (AngleFactory.getInstance) "TOTAL_ANGLE")))
  (var angleIncrement (/ totalAngle (: (GameConfigurationCentral.getInstance) "getGameControlFidelity")))
  (PooledImageArrayRotationAnimationFactory.new image (image:getWidth) (image:getHeight) dx dy angleIncrement animationBehaviorFactory))
(fn PooledImageArrayRotationAnimationFactory._jinit [self image width height dx dy angleIncrement animationBehaviorFactory]
  (PooledImageArrayRotationAnimationFactory._init_fields self)
  (set self.animationBehaviorFactory animationBehaviorFactory)
  (var totalAngle (java_int (. (AngleFactory.getInstance) "TOTAL_ANGLE")))
  (var imageArray (: (ImageToRotationImageArrayUtil.getInstance) "generate" image angleIncrement totalAngle))
  (set self.allBinaryImageRotationAnimationInfo (ImageArrayRotationAnimationInfo.new imageArray angleIncrement totalAngle dx dy))
  self)
(fn PooledImageArrayRotationAnimationFactory.new [...]
  (var self (setmetatable {} PooledImageArrayRotationAnimationFactory))
  (PooledImageArrayRotationAnimationFactory._jinit self ...)
  self)
(fn PooledImageArrayRotationAnimationFactory.getInstance [self instanceId]
  (AdjustedImageArrayRotationAnimation.createAdjustedImageArrayRotationAnimationInfo self.allBinaryImageRotationAnimationInfo (self.animationBehaviorFactory:getOrCreateInstance)))
(fn PooledImageArrayRotationAnimationFactory.setInitialScale [self scaleProperties] nil)
PooledImageArrayRotationAnimationFactory

