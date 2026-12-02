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
(var VectorAnimationFactory {})
(tset package.loaded "org.allbinary.animation.VectorAnimationFactory" VectorAnimationFactory)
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
(set VectorAnimationFactory.__index VectorAnimationFactory)
(set VectorAnimationFactory.className "VectorAnimationFactory")
(set VectorAnimationFactory.javaClassName "org.allbinary.animation.VectorAnimationFactory")
(set VectorAnimationFactory.java_implements " VectorAnimationFactoryInterface ")
(do
  (set VectorAnimationFactory.java_interfaces (fn []
      [VectorAnimationFactoryInterface])))
(fn VectorAnimationFactory._jinit [self]
  self)
(fn VectorAnimationFactory.new []
  (VectorAnimationFactory._jinit (setmetatable {} VectorAnimationFactory)))
(fn VectorAnimationFactory.getInstance [self points basicColor]
  (VectorAnimation.new points basicColor (AnimationBehavior.getInstance)))
VectorAnimationFactory

