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
(var VectorExplosionAnimationFactory {})
(tset package.loaded "org.allbinary.animation.VectorExplosionAnimationFactory" VectorExplosionAnimationFactory)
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
(var ProceduralAnimationInterfaceFactoryInterface (require "org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationBehaviorFactory (java_lazy "org.allbinary.animation.AnimationBehaviorFactory"))
(var VectorAnimationInterface (java_lazy "org.allbinary.animation.VectorAnimationInterface"))
(var VectorExplosionGenerator (java_lazy "org.allbinary.animation.VectorExplosionGenerator"))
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
(set VectorExplosionAnimationFactory.__index VectorExplosionAnimationFactory)
(set VectorExplosionAnimationFactory.className "VectorExplosionAnimationFactory")
(set VectorExplosionAnimationFactory.javaClassName "org.allbinary.animation.VectorExplosionAnimationFactory")
(set VectorExplosionAnimationFactory.java_implements " ProceduralAnimationInterfaceFactoryInterface ")
(do
  (set VectorExplosionAnimationFactory.java_interfaces (fn []
      [ProceduralAnimationInterfaceFactoryInterface])))
(fn VectorExplosionAnimationFactory._init_fields [self]
  (set self.vectorExplosionGenerator (VectorExplosionGenerator.getInstance))
  (set self.basicColor (. (BasicColorFactory.getInstance) "WHITE"))
  (if (= self.animationBehaviorFactory nil)
    (do
      (set self.animationBehaviorFactory nil))))
(fn VectorExplosionAnimationFactory._jinit [self basicColor animationBehaviorFactory]
  (VectorExplosionAnimationFactory._init_fields self)
  (set self.animationBehaviorFactory animationBehaviorFactory)
  (self:setBasicColorP basicColor)
  self)
(fn VectorExplosionAnimationFactory.new [...]
  (var self (setmetatable {} VectorExplosionAnimationFactory))
  (VectorExplosionAnimationFactory._jinit self ...)
  self)
(fn VectorExplosionAnimationFactory.getInstanceAnimation [self animationInterface]
  (var vectorRotationAnimationInterface animationInterface)
  (var frame (vectorRotationAnimationInterface:getFrame))
  (var framePoints (vectorRotationAnimationInterface:getPoints frame))
  (var points (self.vectorExplosionGenerator:getInstance framePoints 6 self.vectorExplosionGenerator.ROTATION))
  (VectorRotationAnimation.new points (self:getBasicColorP) (self.animationBehaviorFactory:getOrCreateInstance)))
(fn VectorExplosionAnimationFactory.setBasicColorP [self basicColor]
  (set self.basicColor basicColor))
(fn VectorExplosionAnimationFactory.getBasicColorP [self]
  self.basicColor)
VectorExplosionAnimationFactory

