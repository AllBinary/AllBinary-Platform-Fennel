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
(var ImageArrayAnimationFactory {})
(tset package.loaded "org.allbinary.animation.image.ImageArrayAnimationFactory" ImageArrayAnimationFactory)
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
(var AnimationBehavior (java_lazy "org.allbinary.animation.AnimationBehavior"))
(var AnimationBehaviorFactory (java_lazy "org.allbinary.animation.AnimationBehaviorFactory"))
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var AdjustedImageArrayAnimation (java_lazy "org.allbinary.animation.image.AdjustedImageArrayAnimation"))
(var ImageArrayAnimation (java_lazy "org.allbinary.animation.image.ImageArrayAnimation"))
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
(set ImageArrayAnimationFactory.__index ImageArrayAnimationFactory)
(set ImageArrayAnimationFactory.className "ImageArrayAnimationFactory")
(set ImageArrayAnimationFactory.javaClassName "org.allbinary.animation.image.ImageArrayAnimationFactory")
(set ImageArrayAnimationFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set ImageArrayAnimationFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn ImageArrayAnimationFactory._init_fields [self]
  (set self.dx 0)
  (set self.dy 0)
  (if (= self.imageArray nil)
    (do
      (set self.imageArray nil)))
  (if (= self.animationBehaviorFactory nil)
    (do
      (set self.animationBehaviorFactory nil))))
(fn ImageArrayAnimationFactory._jinit [self imageArray dx dy animationBehaviorFactory]
  (ImageArrayAnimationFactory._init_fields self)
  (set self.imageArray imageArray)
  (set self.animationBehaviorFactory animationBehaviorFactory)
  (set self.dx dx)
  (set self.dy dy)
  self)
(fn ImageArrayAnimationFactory.new [...]
  (var self (setmetatable {} ImageArrayAnimationFactory))
  (ImageArrayAnimationFactory._jinit self ...)
  self)
(fn ImageArrayAnimationFactory.getInstance [self instanceId]
  (if (or (not (rawequal self.dx 0)) (not (rawequal self.dy 0)))
    (do
      (AdjustedImageArrayAnimation.new self.imageArray self.dx self.dy (self.animationBehaviorFactory:getOrCreateInstance)))
    (do
      (ImageArrayAnimation.new self.imageArray (AnimationBehavior.getInstance)))))
(fn ImageArrayAnimationFactory.setInitialScale [self scaleProperties] nil)
ImageArrayAnimationFactory

