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
(var NullRotationAnimationFactory {})
(tset package.loaded "org.allbinary.animation.NullRotationAnimationFactory" NullRotationAnimationFactory)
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
(var NullRotationAnimation2 (java_lazy "org.allbinary.animation.NullRotationAnimation2"))
(var RotationAnimation (java_lazy "org.allbinary.animation.RotationAnimation"))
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
(set NullRotationAnimationFactory.__index NullRotationAnimationFactory)
(set NullRotationAnimationFactory.className "NullRotationAnimationFactory")
(set NullRotationAnimationFactory.javaClassName "org.allbinary.animation.NullRotationAnimationFactory")
(set NullRotationAnimationFactory.java_implements " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface ")
(do
  (set NullRotationAnimationFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface])))
(fn NullRotationAnimationFactory._init_fields [self]
  (set self.NULL_ROTATION_ANIMATION_ARRAY (java_new_array nil 0))
  (set self.NULL_ANIMATION (NullRotationAnimation2.new)))
(fn NullRotationAnimationFactory._jinit [self]
  (NullRotationAnimationFactory._init_fields self)
  self)
(fn NullRotationAnimationFactory.new [...]
  (var self (setmetatable {} NullRotationAnimationFactory))
  (NullRotationAnimationFactory._jinit self ...)
  self)
(fn NullRotationAnimationFactory.getFactoryInstance []
  NullRotationAnimationFactory.NULL_ROTATION_ANIMATION_FACTORY)
(fn NullRotationAnimationFactory.getInstance [self instanceId]
  self.NULL_ANIMATION)
(fn NullRotationAnimationFactory.getInstanceAnimation [self animationInterface]
  self.NULL_ANIMATION)
(fn NullRotationAnimationFactory.setInitialScale [self scaleProperties] nil)
(set NullRotationAnimationFactory.NULL_ROTATION_ANIMATION_FACTORY (NullRotationAnimationFactory.new))
NullRotationAnimationFactory

