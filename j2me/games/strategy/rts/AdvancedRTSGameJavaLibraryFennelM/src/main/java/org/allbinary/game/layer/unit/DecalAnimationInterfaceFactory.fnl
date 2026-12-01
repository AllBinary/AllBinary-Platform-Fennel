;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2006 AllBinary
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
;; package org.allbinary.game.layer.unit
(var DecalAnimationInterfaceFactory {})
(tset package.loaded "org.allbinary.game.layer.unit.DecalAnimationInterfaceFactory" DecalAnimationInterfaceFactory)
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
(var BasicGameResources (java_lazy "org.allbinary.game.layer.resources.BasicGameResources"))
(var AnimationInterfaceFactoryInterface (java_lazy "org.allbinary.animation.AnimationInterfaceFactoryInterface"))
(var FeaturedAnimationInterfaceFactoryInterfaceFactory (java_lazy "org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory"))
(var NullRotationAnimationFactory (java_lazy "org.allbinary.animation.NullRotationAnimationFactory"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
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
(set DecalAnimationInterfaceFactory.__index DecalAnimationInterfaceFactory)
(set DecalAnimationInterfaceFactory.className "DecalAnimationInterfaceFactory")
(set DecalAnimationInterfaceFactory.javaClassName "org.allbinary.game.layer.unit.DecalAnimationInterfaceFactory")
(fn DecalAnimationInterfaceFactory._jinit [self]
  self)
(fn DecalAnimationInterfaceFactory.new []
  (DecalAnimationInterfaceFactory._jinit (setmetatable {} DecalAnimationInterfaceFactory)))
(fn DecalAnimationInterfaceFactory.getInstance []
  DecalAnimationInterfaceFactory.instance_f)
(fn DecalAnimationInterfaceFactory.getAnimationFactory [self basicGameResources basicColor]
  (var animationInterfaceFactoryInterface nil)
  (if (rawequal basicColor (. (BasicColorFactory.getInstance) "RED"))
    (do
      (set animationInterfaceFactoryInterface (: (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) "get" basicGameResources.RESOURCE)))
    (do
      (set animationInterfaceFactoryInterface (NullRotationAnimationFactory.getFactoryInstance))))
  animationInterfaceFactoryInterface)
(set DecalAnimationInterfaceFactory.instance_f (DecalAnimationInterfaceFactory.new))
DecalAnimationInterfaceFactory

