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
(var NullSpecialAnimationFactory {})
(tset package.loaded "org.allbinary.animation.NullSpecialAnimationFactory" NullSpecialAnimationFactory)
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
(var SpecialAnimation (java_lazy "org.allbinary.animation.special.SpecialAnimation"))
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
(set NullSpecialAnimationFactory.__index NullSpecialAnimationFactory)
(set NullSpecialAnimationFactory.className "NullSpecialAnimationFactory")
(set NullSpecialAnimationFactory.javaClassName "org.allbinary.animation.NullSpecialAnimationFactory")
(set NullSpecialAnimationFactory.java_implements " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface ")
(do
  (set NullSpecialAnimationFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface])))
(fn NullSpecialAnimationFactory._jinit [self]
  self)
(fn NullSpecialAnimationFactory.new [...]
  (var self (setmetatable {} NullSpecialAnimationFactory))
  (NullSpecialAnimationFactory._jinit self ...)
  self)
(fn NullSpecialAnimationFactory.getFactoryInstance []
  NullSpecialAnimationFactory.NULL_SPECIAL_ANIMATION_FACTORY)
(fn NullSpecialAnimationFactory.getInstance [self instanceId]
  (SpecialAnimation.getInstance))
(fn NullSpecialAnimationFactory.getInstanceAnimation [self animationInterface]
  (SpecialAnimation.getInstance))
(fn NullSpecialAnimationFactory.setInitialScale [self scaleProperties] nil)
(set NullSpecialAnimationFactory.NULL_SPECIAL_ANIMATION_FACTORY (NullSpecialAnimationFactory.new))
NullSpecialAnimationFactory

