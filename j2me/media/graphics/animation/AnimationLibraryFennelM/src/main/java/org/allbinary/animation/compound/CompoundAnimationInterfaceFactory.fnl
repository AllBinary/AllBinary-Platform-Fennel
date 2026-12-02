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
;; package org.allbinary.animation.compound
(var CompoundAnimationInterfaceFactory {})
(tset package.loaded "org.allbinary.animation.compound.CompoundAnimationInterfaceFactory" CompoundAnimationInterfaceFactory)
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
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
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
(set CompoundAnimationInterfaceFactory.__index CompoundAnimationInterfaceFactory)
(set CompoundAnimationInterfaceFactory.className "CompoundAnimationInterfaceFactory")
(set CompoundAnimationInterfaceFactory.javaClassName "org.allbinary.animation.compound.CompoundAnimationInterfaceFactory")
(set CompoundAnimationInterfaceFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set CompoundAnimationInterfaceFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn CompoundAnimationInterfaceFactory._init_fields [self]
  (if (= self.basicAnimationInterfaceFactoryInterfaceArrayP nil)
    (do
      (set self.basicAnimationInterfaceFactoryInterfaceArrayP nil)))
  (if (= self.animationBehaviorFactory nil)
    (do
      (set self.animationBehaviorFactory nil))))
(fn CompoundAnimationInterfaceFactory._jinit [self basicAnimationInterfaceFactoryInterfaceArray animationBehaviorFactory]
  (CompoundAnimationInterfaceFactory._init_fields self)
  (set self.basicAnimationInterfaceFactoryInterfaceArrayP basicAnimationInterfaceFactoryInterfaceArray)
  (set self.animationBehaviorFactory animationBehaviorFactory)
  self)
(fn CompoundAnimationInterfaceFactory.new [...]
  (var self (setmetatable {} CompoundAnimationInterfaceFactory))
  (CompoundAnimationInterfaceFactory._jinit self ...)
  self)
(fn CompoundAnimationInterfaceFactory.getInstance [self instanceId]
  (var size (or self.basicAnimationInterfaceFactoryInterfaceArrayP.n (length self.basicAnimationInterfaceFactoryInterfaceArrayP)))
  (var animationInterfaceArray (self:createArray size))
  (for [index 0 (- size 1)]
    (tset animationInterfaceArray (+ index 1) (: (. self.basicAnimationInterfaceFactoryInterfaceArrayP (+ index 1)) "getInstance" instanceId)))
  (self:createAnimation animationInterfaceArray))
(fn CompoundAnimationInterfaceFactory.createArray [self size]
  (. (NullAnimationFactory.getFactoryInstance) "EMPTY_ARRAY"))
(fn CompoundAnimationInterfaceFactory.createAnimation [self animationInterfaceArray]
  (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0))
(fn CompoundAnimationInterfaceFactory.getBasicAnimationInterfaceFactoryInterfaceArray [self]
  self.basicAnimationInterfaceFactoryInterfaceArrayP)
(fn CompoundAnimationInterfaceFactory.setInitialScale [self scaleProperties]
  (var size (or self.basicAnimationInterfaceFactoryInterfaceArrayP.n (length self.basicAnimationInterfaceFactoryInterfaceArrayP)))
  (for [index 0 (- size 1)]
    (: (. self.basicAnimationInterfaceFactoryInterfaceArrayP (+ index 1)) "setInitialScale" scaleProperties)))
CompoundAnimationInterfaceFactory

