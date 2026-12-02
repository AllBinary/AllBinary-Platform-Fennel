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
(var TimedVectorAnimationFactory {})
(tset package.loaded "org.allbinary.animation.TimedVectorAnimationFactory" TimedVectorAnimationFactory)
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
(var VectorAnimationFactoryInterface (require "org.allbinary.animation.VectorAnimationFactoryInterface"))
(var AnimationBehavior (java_lazy "org.allbinary.animation.AnimationBehavior"))
(var TimedVectorAnimation (java_lazy "org.allbinary.animation.TimedVectorAnimation"))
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
(set TimedVectorAnimationFactory.__index TimedVectorAnimationFactory)
(set TimedVectorAnimationFactory.className "TimedVectorAnimationFactory")
(set TimedVectorAnimationFactory.javaClassName "org.allbinary.animation.TimedVectorAnimationFactory")
(set TimedVectorAnimationFactory.java_implements " VectorAnimationFactoryInterface ")
(do
  (set TimedVectorAnimationFactory.java_interfaces (fn []
      [VectorAnimationFactoryInterface])))
(fn TimedVectorAnimationFactory._jinit [self]
  self)
(fn TimedVectorAnimationFactory.new []
  (TimedVectorAnimationFactory._jinit (setmetatable {} TimedVectorAnimationFactory)))
(fn TimedVectorAnimationFactory.getInstance [self points basicColor]
  (TimedVectorAnimation.new points basicColor (AnimationBehavior.getInstance)))
TimedVectorAnimationFactory

