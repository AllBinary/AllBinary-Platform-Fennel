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
(var IndependentVectorExplosionRotationAnimationFactory {})
(tset package.loaded "org.allbinary.animation.IndependentVectorExplosionRotationAnimationFactory" IndependentVectorExplosionRotationAnimationFactory)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var VectorInfo (java_lazy "org.allbinary.vector.VectorInfo"))
(var ProceduralAnimationInterfaceFactoryInterface (require "org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var IndexedAnimation (java_lazy "org.allbinary.animation.IndexedAnimation"))
(var VectorAnimationFactoryInterface (java_lazy "org.allbinary.animation.VectorAnimationFactoryInterface"))
(var VectorExplosionGenerator (java_lazy "org.allbinary.animation.VectorExplosionGenerator"))
(var VectorRotationGenerator (java_lazy "org.allbinary.animation.VectorRotationGenerator"))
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
(set IndependentVectorExplosionRotationAnimationFactory.__index IndependentVectorExplosionRotationAnimationFactory)
(set IndependentVectorExplosionRotationAnimationFactory.className "IndependentVectorExplosionRotationAnimationFactory")
(set IndependentVectorExplosionRotationAnimationFactory.javaClassName "org.allbinary.animation.IndependentVectorExplosionRotationAnimationFactory")
(set IndependentVectorExplosionRotationAnimationFactory.java_implements " ProceduralAnimationInterfaceFactoryInterface ")
(do
  (set IndependentVectorExplosionRotationAnimationFactory.java_interfaces (fn []
      [ProceduralAnimationInterfaceFactoryInterface])))
(fn IndependentVectorExplosionRotationAnimationFactory._init_fields [self]
  (set self.framePoints (. (NullUtil.getInstance) "NULL_INT_ARRAY_ARRAY_ARRAY"))
  (if (= self.vectorInfo nil)
    (do
      (set self.vectorInfo nil)))
  (if (= self.basicColor nil)
    (do
      (set self.basicColor nil)))
  (if (= self.vectorAnimationFactoryInterface nil)
    (do
      (set self.vectorAnimationFactoryInterface nil)))
  (set self.vectorExplosionGenerator (VectorExplosionGenerator.getInstance)))
(fn IndependentVectorExplosionRotationAnimationFactory._jinit [self vectorInfo basicColor vectorAnimationFactoryInterface]
  (IndependentVectorExplosionRotationAnimationFactory._init_fields self)
  (set self.vectorInfo vectorInfo)
  (set self.basicColor basicColor)
  (set self.vectorAnimationFactoryInterface vectorAnimationFactoryInterface)
  (self:init)
  self)
(fn IndependentVectorExplosionRotationAnimationFactory.new [...]
  (var self (setmetatable {} IndependentVectorExplosionRotationAnimationFactory))
  (IndependentVectorExplosionRotationAnimationFactory._jinit self ...)
  self)
(fn IndependentVectorExplosionRotationAnimationFactory.init [self]
  (set self.framePoints (: (VectorRotationGenerator.getInstance) "getInstance" self.vectorInfo)))
(fn IndependentVectorExplosionRotationAnimationFactory.getInstanceAnimation [self animationInterface]
  (var frame 0)
  (if (not (rawequal animationInterface nil))
    (do
      (var rotationAnimationInterface animationInterface)
      (set frame (rotationAnimationInterface:getFrame))))
  (var points (self.vectorExplosionGenerator:getInstance (. self.framePoints (+ frame 1)) 6 self.vectorExplosionGenerator.ROTATION))
  (self.vectorAnimationFactoryInterface:getInstance points self.basicColor))
IndependentVectorExplosionRotationAnimationFactory

