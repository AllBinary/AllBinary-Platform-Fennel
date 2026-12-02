;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
(var LazyImageRotationAnimationFactory {})
(tset package.loaded "org.allbinary.animation.image.LazyImageRotationAnimationFactory" LazyImageRotationAnimationFactory)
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
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationBehaviorFactory (java_lazy "org.allbinary.animation.AnimationBehaviorFactory"))
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var ImageCacheFactory (java_lazy "org.allbinary.image.ImageCacheFactory"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var BaseImageAnimationFactory (java_lazy "org.allbinary.animation.image.BaseImageAnimationFactory"))
(var LazyImageRotationAnimation (java_lazy "org.allbinary.animation.image.LazyImageRotationAnimation"))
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
(set LazyImageRotationAnimationFactory.__index LazyImageRotationAnimationFactory)
(set LazyImageRotationAnimationFactory.className "LazyImageRotationAnimationFactory")
(set LazyImageRotationAnimationFactory.javaClassName "org.allbinary.animation.image.LazyImageRotationAnimationFactory")
(set LazyImageRotationAnimationFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set LazyImageRotationAnimationFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn LazyImageRotationAnimationFactory._init_fields [self]
  (if (= self.layoutIndex nil)
    (do
      (set self.layoutIndex 0)))
  (if (= self.animationInterfaceFactoryInterface nil)
    (do
      (set self.animationInterfaceFactoryInterface nil)))
  (set self.scaleProperties ScaleProperties.instance_f))
(fn LazyImageRotationAnimationFactory._jinit [self layoutIndex associatedLazyAnimationId animationInterfaceFactoryInterface]
  (LazyImageRotationAnimationFactory._init_fields self)
  (set self.layoutIndex layoutIndex)
  (set self.animationInterfaceFactoryInterface animationInterfaceFactoryInterface)
  (tset (ImageCacheFactory.getInstance) "hasAnyLazyAnimationFactories" true)
  (if (rawequal self.animationInterfaceFactoryInterface.animationBehaviorFactory (AnimationBehaviorFactory.getInstance))
    (do
      (ForcedLogUtil.log "Using default AnimationBehaviorFactory with IndexedAnimationFactory" self)))
  self)
(fn LazyImageRotationAnimationFactory.new [...]
  (var self (setmetatable {} LazyImageRotationAnimationFactory))
  (LazyImageRotationAnimationFactory._jinit self ...)
  self)
(fn LazyImageRotationAnimationFactory.getInstance [self instanceId]
  (if (: (self.animationInterfaceFactoryInterface:getImage) "isReady")
    (do
      (self.animationInterfaceFactoryInterface:setInitialScale self.scaleProperties)
      (self.animationInterfaceFactoryInterface:getInstance instanceId))
    (do
      (LazyImageRotationAnimation.new self.layoutIndex instanceId self.scaleProperties self.animationInterfaceFactoryInterface (self.animationInterfaceFactoryInterface.animationBehaviorFactory:getOrCreateInstance)))))
(fn LazyImageRotationAnimationFactory.setInitialScale [self scaleProperties]
  (set self.scaleProperties scaleProperties))
LazyImageRotationAnimationFactory

