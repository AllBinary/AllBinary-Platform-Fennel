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
;; package org.allbinary.game.health
(var HealthBarAnimationInterfaceFactory {})
(tset package.loaded "org.allbinary.game.health.HealthBarAnimationInterfaceFactory" HealthBarAnimationInterfaceFactory)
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
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var ProceduralAnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var HealthBarAnimation (java_lazy "org.allbinary.game.health.HealthBarAnimation"))
(var HealthBarThreedAnimation (java_lazy "org.allbinary.game.health.HealthBarThreedAnimation"))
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
(set HealthBarAnimationInterfaceFactory.__index HealthBarAnimationInterfaceFactory)
(set HealthBarAnimationInterfaceFactory.className "HealthBarAnimationInterfaceFactory")
(set HealthBarAnimationInterfaceFactory.javaClassName "org.allbinary.game.health.HealthBarAnimationInterfaceFactory")
(set HealthBarAnimationInterfaceFactory.java_implements " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface ")
(do
  (set HealthBarAnimationInterfaceFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface])))
(fn HealthBarAnimationInterfaceFactory._jinit [self]
  self)
(fn HealthBarAnimationInterfaceFactory.new [...]
  (var self (setmetatable {} HealthBarAnimationInterfaceFactory))
  (HealthBarAnimationInterfaceFactory._jinit self ...)
  self)
(fn HealthBarAnimationInterfaceFactory.getInstanceByLocation [self layerInterface location]
  (HealthBarThreedAnimation.new layerInterface location))
(fn HealthBarAnimationInterfaceFactory.getInstance [self instanceId]
  nil)
(fn HealthBarAnimationInterfaceFactory.getInstanceAnimation [self animationInterface]
  nil)
(fn HealthBarAnimationInterfaceFactory.setInitialScale [self scaleProperties] nil)
HealthBarAnimationInterfaceFactory

