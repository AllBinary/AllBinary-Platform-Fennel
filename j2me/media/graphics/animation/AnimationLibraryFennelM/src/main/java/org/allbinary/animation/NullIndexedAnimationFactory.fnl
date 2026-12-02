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
(var NullIndexedAnimationFactory {})
(tset package.loaded "org.allbinary.animation.NullIndexedAnimationFactory" NullIndexedAnimationFactory)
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
(var IndexedAnimation (java_lazy "org.allbinary.animation.IndexedAnimation"))
(var NullIndexedAnimationInner (java_lazy "org.allbinary.animation.NullIndexedAnimationInner"))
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
(set NullIndexedAnimationFactory.__index NullIndexedAnimationFactory)
(set NullIndexedAnimationFactory.className "NullIndexedAnimationFactory")
(set NullIndexedAnimationFactory.javaClassName "org.allbinary.animation.NullIndexedAnimationFactory")
(set NullIndexedAnimationFactory.java_implements " AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface ")
(do
  (set NullIndexedAnimationFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface ProceduralAnimationInterfaceFactoryInterface])))
(fn NullIndexedAnimationFactory._init_fields [self]
  (set self.NULL_ANIMATION (NullIndexedAnimationInner.new)))
(fn NullIndexedAnimationFactory._jinit [self]
  (NullIndexedAnimationFactory._init_fields self)
  self)
(fn NullIndexedAnimationFactory.new [...]
  (var self (setmetatable {} NullIndexedAnimationFactory))
  (NullIndexedAnimationFactory._jinit self ...)
  self)
(fn NullIndexedAnimationFactory.getFactoryInstance []
  NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_FACTORY)
(fn NullIndexedAnimationFactory.getInstance [self instanceId]
  self.NULL_ANIMATION)
(fn NullIndexedAnimationFactory.getInstanceAnimation [self animationInterface]
  self.NULL_ANIMATION)
(fn NullIndexedAnimationFactory.setInitialScale [self scaleProperties] nil)
(set NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_ARRAY (java_new_array nil 0))
(set NullIndexedAnimationFactory.NULL_INDEXED_ANIMATION_FACTORY (NullIndexedAnimationFactory.new))
NullIndexedAnimationFactory

