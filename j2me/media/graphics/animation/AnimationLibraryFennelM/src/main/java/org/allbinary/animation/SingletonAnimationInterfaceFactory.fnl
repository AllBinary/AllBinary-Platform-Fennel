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
(var SingletonAnimationInterfaceFactory {})
(tset package.loaded "org.allbinary.animation.SingletonAnimationInterfaceFactory" SingletonAnimationInterfaceFactory)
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
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var AnimationInterfaceFactoryInterface (require "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var ProceduralAnimationInterfaceFactoryInterface (require "org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface"))
(var Animation (java_lazy "org.allbinary.animation.Animation"))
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
(set SingletonAnimationInterfaceFactory.__index SingletonAnimationInterfaceFactory)
(set SingletonAnimationInterfaceFactory.className "SingletonAnimationInterfaceFactory")
(set SingletonAnimationInterfaceFactory.javaClassName "org.allbinary.animation.SingletonAnimationInterfaceFactory")
(set SingletonAnimationInterfaceFactory.java_implements " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface ")
(do
  (set SingletonAnimationInterfaceFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface])))
(fn SingletonAnimationInterfaceFactory._init_fields [self]
  (if (= self.animationInterface nil)
    (do
      (set self.animationInterface nil))))
(fn SingletonAnimationInterfaceFactory._jinit [self animationInterface]
  (SingletonAnimationInterfaceFactory._init_fields self)
  (set self.animationInterface animationInterface)
  self)
(fn SingletonAnimationInterfaceFactory.new [...]
  (var self (setmetatable {} SingletonAnimationInterfaceFactory))
  (SingletonAnimationInterfaceFactory._jinit self ...)
  self)
(fn SingletonAnimationInterfaceFactory.getInstance [self instanceId]
  self.animationInterface)
(fn SingletonAnimationInterfaceFactory.getInstanceAnimation [self animationInterface]
  self.animationInterface)
(fn SingletonAnimationInterfaceFactory.setInitialScale [self scaleProperties] nil)
SingletonAnimationInterfaceFactory

