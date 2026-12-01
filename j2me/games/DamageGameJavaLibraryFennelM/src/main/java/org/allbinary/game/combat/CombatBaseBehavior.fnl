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
;; package org.allbinary.game.combat
(var CombatBaseBehavior {})
(tset package.loaded "org.allbinary.game.combat.CombatBaseBehavior" CombatBaseBehavior)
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
(var DamageableBaseBehavior (java_lazy "org.allbinary.game.combat.damage.DamageableBaseBehavior"))
(var DestroyableBaseBehavior (java_lazy "org.allbinary.game.combat.destroy.DestroyableBaseBehavior"))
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
(set CombatBaseBehavior.__index CombatBaseBehavior)
(set CombatBaseBehavior.className "CombatBaseBehavior")
(set CombatBaseBehavior.javaClassName "org.allbinary.game.combat.CombatBaseBehavior")
(fn CombatBaseBehavior._init_fields [self]
  (if (= self.damageableBaseBehavior nil)
    (do
      (set self.damageableBaseBehavior nil)))
  (if (= self.destroyableBaseBehavior nil)
    (do
      (set self.destroyableBaseBehavior nil)))
  (if (= self.readyForExplosion nil)
    (do
      (set self.readyForExplosion false))))
(fn CombatBaseBehavior._jinit [self damageableBaseBehavior destroyableBaseBehavior]
  (CombatBaseBehavior._init_fields self)
  (set self.damageableBaseBehavior damageableBaseBehavior)
  (set self.destroyableBaseBehavior destroyableBaseBehavior)
  self)
(fn CombatBaseBehavior.new [...]
  (var self (setmetatable {} CombatBaseBehavior))
  (CombatBaseBehavior._jinit self ...)
  self)
(fn CombatBaseBehavior.getDamageableBaseBehavior [self]
  self.damageableBaseBehavior)
(fn CombatBaseBehavior.getDestroyableBaseBehavior [self]
  self.destroyableBaseBehavior)
(fn CombatBaseBehavior.isReadyForExplosion [self]
  self.readyForExplosion)
(fn CombatBaseBehavior.setReadyForExplosion [self readyForExplosion]
  (set self.readyForExplosion readyForExplosion))
(set CombatBaseBehavior.NULL_COMBAT_BEHAVIOR (CombatBaseBehavior.new (DamageableBaseBehavior.getInstance) (DestroyableBaseBehavior.getInstance)))
CombatBaseBehavior

