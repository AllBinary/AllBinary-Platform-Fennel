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
(var SimultaneousCompoundIndexAnimationInterfaceFactory {})
(tset package.loaded "org.allbinary.animation.compound.SimultaneousCompoundIndexAnimationInterfaceFactory" SimultaneousCompoundIndexAnimationInterfaceFactory)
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
(var IndexedAnimation (java_lazy "org.allbinary.animation.IndexedAnimation"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var SimultaneousCompoundIndexAnimation (java_lazy "org.allbinary.animation.compound.SimultaneousCompoundIndexAnimation"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set SimultaneousCompoundIndexAnimationInterfaceFactory.__index SimultaneousCompoundIndexAnimationInterfaceFactory)
(set SimultaneousCompoundIndexAnimationInterfaceFactory.className "SimultaneousCompoundIndexAnimationInterfaceFactory")
(set SimultaneousCompoundIndexAnimationInterfaceFactory.javaClassName "org.allbinary.animation.compound.SimultaneousCompoundIndexAnimationInterfaceFactory")
(set SimultaneousCompoundIndexAnimationInterfaceFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set SimultaneousCompoundIndexAnimationInterfaceFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn SimultaneousCompoundIndexAnimationInterfaceFactory._init_fields [self]
  (if (= self.basicAnimationInterfaceFactoryInterfaceArray nil)
    (do
      (set self.basicAnimationInterfaceFactoryInterfaceArray nil)))
  (if (= self.animationBehaviorFactory nil)
    (do
      (set self.animationBehaviorFactory nil))))
(fn SimultaneousCompoundIndexAnimationInterfaceFactory._jinit [self basicAnimationInterfaceFactoryInterfaceArray animationBehaviorFactory]
  (SimultaneousCompoundIndexAnimationInterfaceFactory._init_fields self)
  (set self.basicAnimationInterfaceFactoryInterfaceArray basicAnimationInterfaceFactoryInterfaceArray)
  (set self.animationBehaviorFactory animationBehaviorFactory)
  self)
(fn SimultaneousCompoundIndexAnimationInterfaceFactory.new [...]
  (var self (setmetatable {} SimultaneousCompoundIndexAnimationInterfaceFactory))
  (SimultaneousCompoundIndexAnimationInterfaceFactory._jinit self ...)
  self)
(fn SimultaneousCompoundIndexAnimationInterfaceFactory.getInstance [self instanceId]
  (var size (or self.basicAnimationInterfaceFactoryInterfaceArray.n (length self.basicAnimationInterfaceFactoryInterfaceArray)))
  (var animationInterfaceArray (java_new_array nil size))
  (for [index 0 (- size 1)]
    (tset animationInterfaceArray (+ index 1) (: (. self.basicAnimationInterfaceFactoryInterfaceArray (+ index 1)) "getInstance" instanceId)))
  (self:getOrCreate animationInterfaceArray))
(fn SimultaneousCompoundIndexAnimationInterfaceFactory.getOrCreate [self animationInterfaceArray]
  (SimultaneousCompoundIndexAnimation.new animationInterfaceArray (self.animationBehaviorFactory:getOrCreateInstance)))
(fn SimultaneousCompoundIndexAnimationInterfaceFactory.getBasicAnimationInterfaceFactoryInterfaceArray [self]
  self.basicAnimationInterfaceFactoryInterfaceArray)
(fn SimultaneousCompoundIndexAnimationInterfaceFactory.setInitialScale [self scaleProperties] nil)
SimultaneousCompoundIndexAnimationInterfaceFactory

