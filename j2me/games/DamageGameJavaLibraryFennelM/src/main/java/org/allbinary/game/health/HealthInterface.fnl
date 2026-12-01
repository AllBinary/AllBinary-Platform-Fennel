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
(var HealthInterface {})
(tset package.loaded "org.allbinary.game.health.HealthInterface" HealthInterface)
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
(var HealthListenerInterface (java_lazy "org.allbinary.game.health.HealthListenerInterface"))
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
(set HealthInterface.__index HealthInterface)
(set HealthInterface.className "HealthInterface")
(set HealthInterface.javaClassName "org.allbinary.game.health.HealthInterface")
(fn HealthInterface.isAlive [self]
  (error "abstract method isAlive")
  (values))
(fn HealthInterface.damage [self ahealth]
  (error "abstract method damage")
  (values))
(fn HealthInterface.heal [self ahealth]
  (error "abstract method heal")
  (values))
(fn HealthInterface.healMax [self]
  (error "abstract method healMax")
  (values))
(fn HealthInterface.getMaxHealth [self]
  (error "abstract method getMaxHealth")
  (values))
(fn HealthInterface.setMaxHealth [self maxHealth]
  (error "abstract method setMaxHealth")
  (values))
(fn HealthInterface.getHealth [self]
  (error "abstract method getHealth")
  (values))
(fn HealthInterface.addListener [self healthListenerInterface]
  (error "abstract method addListener")
  (values))
HealthInterface

