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
(var AnimationInterfaceFactoryInterfaceComposite {})
(tset package.loaded "org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite" AnimationInterfaceFactoryInterfaceComposite)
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
(var Animation (java_lazy "org.allbinary.animation.Animation"))
(var NullAnimationFactory (java_lazy "org.allbinary.animation.NullAnimationFactory"))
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
(set AnimationInterfaceFactoryInterfaceComposite.__index AnimationInterfaceFactoryInterfaceComposite)
(set AnimationInterfaceFactoryInterfaceComposite.className "AnimationInterfaceFactoryInterfaceComposite")
(set AnimationInterfaceFactoryInterfaceComposite.javaClassName "org.allbinary.animation.AnimationInterfaceFactoryInterfaceComposite")
(set AnimationInterfaceFactoryInterfaceComposite.java_implements " AnimationInterfaceFactoryInterface ")
(do
  (set AnimationInterfaceFactoryInterfaceComposite.java_interfaces (fn []
      [AnimationInterfaceFactoryInterface])))
(fn AnimationInterfaceFactoryInterfaceComposite._init_fields [self]
  (if (= self.animationInterfaceFactoryInterfaceArray nil)
    (do
      (set self.animationInterfaceFactoryInterfaceArray nil))))
(fn AnimationInterfaceFactoryInterfaceComposite._jinit [self basicAnimationInterfaceFactoryInterfaceArray]
  (AnimationInterfaceFactoryInterfaceComposite._init_fields self)
  (set self.animationInterfaceFactoryInterfaceArray basicAnimationInterfaceFactoryInterfaceArray)
  self)
(fn AnimationInterfaceFactoryInterfaceComposite.new [...]
  (var self (setmetatable {} AnimationInterfaceFactoryInterfaceComposite))
  (AnimationInterfaceFactoryInterfaceComposite._jinit self ...)
  self)
(fn AnimationInterfaceFactoryInterfaceComposite.getInstance [self instanceId]
  (: (NullAnimationFactory.getFactoryInstance) "getInstance" 0))
(fn AnimationInterfaceFactoryInterfaceComposite.getAnimationInterfaceFactoryInterfaceArray [self]
  self.animationInterfaceFactoryInterfaceArray)
(fn AnimationInterfaceFactoryInterfaceComposite.setInitialScale [self scaleProperties] nil)
AnimationInterfaceFactoryInterfaceComposite

