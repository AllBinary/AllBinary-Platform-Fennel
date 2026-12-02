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
(var VectorAnimationInterfaceFactory {})
(tset package.loaded "org.allbinary.animation.VectorAnimationInterfaceFactory" VectorAnimationInterfaceFactory)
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
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var AnimationInterfaceFactoryInterface (require "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var AnimationBehaviorFactory (java_lazy "org.allbinary.animation.AnimationBehaviorFactory"))
(var VectorAnimation (java_lazy "org.allbinary.animation.VectorAnimation"))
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
(set VectorAnimationInterfaceFactory.__index VectorAnimationInterfaceFactory)
(set VectorAnimationInterfaceFactory.className "VectorAnimationInterfaceFactory")
(set VectorAnimationInterfaceFactory.javaClassName "org.allbinary.animation.VectorAnimationInterfaceFactory")
(set VectorAnimationInterfaceFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set VectorAnimationInterfaceFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn VectorAnimationInterfaceFactory._init_fields [self]
  (if (= self.currentPoints nil)
    (do
      (set self.currentPoints nil)))
  (set self.basicColor (. (BasicColorFactory.getInstance) "WHITE"))
  (if (= self.animationBehaviorFactory nil)
    (do
      (set self.animationBehaviorFactory nil))))
(fn VectorAnimationInterfaceFactory._jinit [self currentPoints basicColor animationBehaviorFactory]
  (VectorAnimationInterfaceFactory._init_fields self)
  (set self.currentPoints currentPoints)
  (self:setBasicColorP basicColor)
  (set self.animationBehaviorFactory animationBehaviorFactory)
  self)
(fn VectorAnimationInterfaceFactory.new [...]
  (var self (setmetatable {} VectorAnimationInterfaceFactory))
  (VectorAnimationInterfaceFactory._jinit self ...)
  self)
(fn VectorAnimationInterfaceFactory.getInstance [self instanceId]
  (VectorAnimation.new self.currentPoints (self:getBasicColorP) (self.animationBehaviorFactory:getOrCreateInstance)))
(fn VectorAnimationInterfaceFactory.setBasicColorP [self basicColor]
  (set self.basicColor basicColor))
(fn VectorAnimationInterfaceFactory.getBasicColorP [self]
  self.basicColor)
(fn VectorAnimationInterfaceFactory.setInitialScale [self scaleProperties] nil)
VectorAnimationInterfaceFactory

