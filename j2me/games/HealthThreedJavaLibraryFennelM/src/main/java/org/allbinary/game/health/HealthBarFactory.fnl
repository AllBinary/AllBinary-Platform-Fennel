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
;; package org.allbinary.game.health
(var HealthBarFactory {})
(tset package.loaded "org.allbinary.game.health.HealthBarFactory" HealthBarFactory)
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
(var OpenGLFeatureUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureUtil"))
(var FeaturedAnimationInterfaceFactoryInterfaceFactory (java_lazy "org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var Health (java_lazy "org.allbinary.game.health.Health"))
(var HealthBar (java_lazy "org.allbinary.game.health.HealthBar"))
(var HealthBarAnimationInterfaceFactory (java_lazy "org.allbinary.game.health.HealthBarAnimationInterfaceFactory"))
(var HealthBarTwodAnimation (java_lazy "org.allbinary.game.health.HealthBarTwodAnimation"))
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
(set HealthBarFactory.__index HealthBarFactory)
(set HealthBarFactory.className "HealthBarFactory")
(set HealthBarFactory.javaClassName "org.allbinary.game.health.HealthBarFactory")
(fn HealthBarFactory._jinit [self]
  self)
(fn HealthBarFactory.new []
  (HealthBarFactory._jinit (setmetatable {} HealthBarFactory)))
(fn HealthBarFactory.getInstance [self layerInterface healthInterface location direction]
  (if (: (OpenGLFeatureUtil.getInstance) "isAnyThreed")
    (do
      (var featuredAnimationInterfaceFactoryInterfaceFactory (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance))
      (var healthBarAnimationInterfaceFactory (featuredAnimationInterfaceFactoryInterfaceFactory:get Health.NAME))
      (HealthBar.new layerInterface healthInterface (healthBarAnimationInterfaceFactory:getInstanceByLocation layerInterface location) direction))
    (do
      (HealthBar.new layerInterface healthInterface (HealthBarTwodAnimation.new layerInterface location) direction))))
HealthBarFactory

