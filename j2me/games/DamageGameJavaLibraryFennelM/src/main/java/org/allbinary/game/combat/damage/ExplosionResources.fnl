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
;; package org.allbinary.game.combat.damage
(var ExplosionResources {})
(tset package.loaded "org.allbinary.game.combat.damage.ExplosionResources" ExplosionResources)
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
(set ExplosionResources.__index ExplosionResources)
(set ExplosionResources.className "ExplosionResources")
(set ExplosionResources.javaClassName "org.allbinary.game.combat.damage.ExplosionResources")
(fn ExplosionResources._init_fields [self]
  (set self.EXPLOSION_90_RESOURCE "/explosion_sprite_90_by_90.png")
  (set self.EXPLOSION_60_RESOURCE "/explosion_sprite_60_by_60.png")
  (set self.HALF_EXPLOSION_RESOURCE "/explosion_sprite_30_by_30.png")
  (set self.THIRD_EXPLOSION_RESOURCE "/explosion_sprite_15_by_15.png"))
(fn ExplosionResources.getInstance []
  ExplosionResources.instance_f)
(fn ExplosionResources._jinit [self]
  (ExplosionResources._init_fields self)
  self)
(fn ExplosionResources.new [...]
  (var self (setmetatable {} ExplosionResources))
  (ExplosionResources._jinit self ...)
  self)
(set ExplosionResources.instance_f (ExplosionResources.new))
ExplosionResources

