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
(var VectorRotationAnimationInterfaceFactory {})
(tset package.loaded "org.allbinary.animation.VectorRotationAnimationInterfaceFactory" VectorRotationAnimationInterfaceFactory)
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
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var AnimationInterfaceFactoryInterface (require "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationBehaviorFactory (java_lazy "org.allbinary.animation.AnimationBehaviorFactory"))
(var VectorRotationAnimation (java_lazy "org.allbinary.animation.VectorRotationAnimation"))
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
(set VectorRotationAnimationInterfaceFactory.__index VectorRotationAnimationInterfaceFactory)
(set VectorRotationAnimationInterfaceFactory.className "VectorRotationAnimationInterfaceFactory")
(set VectorRotationAnimationInterfaceFactory.javaClassName "org.allbinary.animation.VectorRotationAnimationInterfaceFactory")
(set VectorRotationAnimationInterfaceFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set VectorRotationAnimationInterfaceFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn VectorRotationAnimationInterfaceFactory._init_fields [self]
  (set self.currentPoints (. (NullUtil.getInstance) "NULL_INT_ARRAY_ARRAY_ARRAY"))
  (set self.basicColor (. (BasicColorFactory.getInstance) "WHITE"))
  (if (= self.animationBehaviorFactory nil)
    (do
      (set self.animationBehaviorFactory nil))))
(fn VectorRotationAnimationInterfaceFactory._jinit [self currentPoints basicColor animationBehaviorFactory]
  (VectorRotationAnimationInterfaceFactory._init_fields self)
  (set self.currentPoints currentPoints)
  (self:setBasicColorP basicColor)
  (set self.animationBehaviorFactory animationBehaviorFactory)
  self)
(fn VectorRotationAnimationInterfaceFactory.new [...]
  (var self (setmetatable {} VectorRotationAnimationInterfaceFactory))
  (VectorRotationAnimationInterfaceFactory._jinit self ...)
  self)
(fn VectorRotationAnimationInterfaceFactory.getInstance [self instanceId]
  (VectorRotationAnimation.new self.currentPoints (self:getBasicColorP) (self.animationBehaviorFactory:getOrCreateInstance)))
(fn VectorRotationAnimationInterfaceFactory.setBasicColorP [self basicColor]
  (set self.basicColor basicColor))
(fn VectorRotationAnimationInterfaceFactory.getBasicColorP [self]
  self.basicColor)
(fn VectorRotationAnimationInterfaceFactory.setInitialScale [self scaleProperties] nil)
VectorRotationAnimationInterfaceFactory

