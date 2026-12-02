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
(var AllBinaryFlickerAndroidImageRotationAnimationFactory {})
(tset package.loaded "org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimationFactory" AllBinaryFlickerAndroidImageRotationAnimationFactory)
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
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationBehaviorFactory (java_lazy "org.allbinary.animation.AnimationBehaviorFactory"))
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var ImageCopyUtil (java_lazy "org.allbinary.media.image.ImageCopyUtil"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
(var AngleInfo (java_lazy "org.allbinary.math.AngleInfo"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var AllBinaryFlickerAndroidImageRotationAnimation (java_lazy "org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimation"))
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
(set AllBinaryFlickerAndroidImageRotationAnimationFactory.__index AllBinaryFlickerAndroidImageRotationAnimationFactory)
(set AllBinaryFlickerAndroidImageRotationAnimationFactory.className "AllBinaryFlickerAndroidImageRotationAnimationFactory")
(set AllBinaryFlickerAndroidImageRotationAnimationFactory.javaClassName "org.allbinary.animation.image.AllBinaryFlickerAndroidImageRotationAnimationFactory")
(set AllBinaryFlickerAndroidImageRotationAnimationFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set AllBinaryFlickerAndroidImageRotationAnimationFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn AllBinaryFlickerAndroidImageRotationAnimationFactory._init_fields [self]
  (set self.image NullImage.NULL_IMAGE)
  (if (= self.angleIncrement nil)
    (do
      (set self.angleIncrement 0)))
  (if (= self.animationBehaviorFactory nil)
    (do
      (set self.animationBehaviorFactory nil))))
(fn AllBinaryFlickerAndroidImageRotationAnimationFactory._jinit [self image width height angleIncrement animationBehaviorFactory]
  (AllBinaryFlickerAndroidImageRotationAnimationFactory._init_fields self)
  (self:setImage image)
  (set self.angleIncrement angleIncrement)
  (set self.animationBehaviorFactory animationBehaviorFactory)
  self)
(fn AllBinaryFlickerAndroidImageRotationAnimationFactory.new [...]
  (var self (setmetatable {} AllBinaryFlickerAndroidImageRotationAnimationFactory))
  (AllBinaryFlickerAndroidImageRotationAnimationFactory._jinit self ...)
  self)
(fn AllBinaryFlickerAndroidImageRotationAnimationFactory.getInstance [self instanceId]
  (var image (: (ImageCopyUtil.getInstance) "createImage" (self:getImage)))
  (AllBinaryFlickerAndroidImageRotationAnimation.new (self:getImage) image (AngleInfo.getInstance self.angleIncrement) (. (AngleFactory.getInstance) "TOTAL_ANGLE") (self.animationBehaviorFactory:getOrCreateInstance)))
(fn AllBinaryFlickerAndroidImageRotationAnimationFactory.getAngleIncrement [self]
  self.angleIncrement)
(fn AllBinaryFlickerAndroidImageRotationAnimationFactory.setImage [self image]
  (set self.image image))
(fn AllBinaryFlickerAndroidImageRotationAnimationFactory.getImage [self]
  self.image)
(fn AllBinaryFlickerAndroidImageRotationAnimationFactory.setInitialScale [self scaleProperties] nil)
AllBinaryFlickerAndroidImageRotationAnimationFactory

