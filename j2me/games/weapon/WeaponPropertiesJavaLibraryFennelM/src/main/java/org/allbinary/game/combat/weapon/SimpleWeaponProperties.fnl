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
;; package org.allbinary.game.combat.weapon
(var SimpleWeaponProperties {})
(tset package.loaded "org.allbinary.game.combat.weapon.SimpleWeaponProperties" SimpleWeaponProperties)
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
(set SimpleWeaponProperties.__index SimpleWeaponProperties)
(set SimpleWeaponProperties.className "SimpleWeaponProperties")
(set SimpleWeaponProperties.javaClassName "org.allbinary.game.combat.weapon.SimpleWeaponProperties")
(fn SimpleWeaponProperties._init_fields [self]
  (if (= self.damage nil)
    (do
      (set self.damage 0)))
  (if (= self.dissipation nil)
    (do
      (set self.dissipation 0)))
  (if (= self.range nil)
    (do
      (set self.range 0))))
(fn SimpleWeaponProperties._jinit [self]
  (SimpleWeaponProperties._init_fields self)
  self)
(fn SimpleWeaponProperties.new []
  (SimpleWeaponProperties._jinit (setmetatable {} SimpleWeaponProperties)))
(tset SimpleWeaponProperties "set" (fn [self simpleWeaponProperties]
  (self:setDamage (simpleWeaponProperties:getDamage))
  (self:setDissipation (simpleWeaponProperties:getDissipation))
  (self:setRange (simpleWeaponProperties:getRange))
  (values)))
(fn SimpleWeaponProperties.setDamage [self damage]
  (set self.damage damage))
(fn SimpleWeaponProperties.getDamage [self]
  self.damage)
(fn SimpleWeaponProperties.setDissipation [self dissipation]
  (set self.dissipation dissipation))
(fn SimpleWeaponProperties.getDissipation [self]
  self.dissipation)
(fn SimpleWeaponProperties.getRange [self]
  self.range)
(fn SimpleWeaponProperties.setRange [self range]
  (set self.range range))
SimpleWeaponProperties

