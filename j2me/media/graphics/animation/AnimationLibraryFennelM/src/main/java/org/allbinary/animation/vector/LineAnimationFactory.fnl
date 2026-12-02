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
;; package org.allbinary.animation.vector
(var LineAnimationFactory {})
(tset package.loaded "org.allbinary.animation.vector.LineAnimationFactory" LineAnimationFactory)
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
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var ScaleProperties (java_lazy "org.allbinary.media.ScaleProperties"))
(var LineAnimation (java_lazy "org.allbinary.animation.vector.LineAnimation"))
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
(set LineAnimationFactory.__index LineAnimationFactory)
(set LineAnimationFactory.className "LineAnimationFactory")
(set LineAnimationFactory.javaClassName "org.allbinary.animation.vector.LineAnimationFactory")
(set LineAnimationFactory.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set LineAnimationFactory.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn LineAnimationFactory._init_fields [self]
  (if (= self.basicColor nil)
    (do
      (set self.basicColor nil))))
(fn LineAnimationFactory._jinit [self basicColor]
  (LineAnimationFactory._init_fields self)
  (set self.basicColor basicColor)
  self)
(fn LineAnimationFactory.new [...]
  (var self (setmetatable {} LineAnimationFactory))
  (LineAnimationFactory._jinit self ...)
  self)
(fn LineAnimationFactory.getInstance [self instanceId]
  (LineAnimation.new self.basicColor))
(fn LineAnimationFactory.setInitialScale [self scaleProperties] nil)
LineAnimationFactory

