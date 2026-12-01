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
(var DamageUtil {})
(tset package.loaded "org.allbinary.game.combat.damage.DamageUtil" DamageUtil)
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
(var CollidableCompositeLayer (java_lazy "org.allbinary.game.layer.CollidableCompositeLayer"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var DamageableInterface (java_lazy "org.allbinary.game.combat.damage.DamageableInterface"))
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
(set DamageUtil.__index DamageUtil)
(set DamageUtil.className "DamageUtil")
(set DamageUtil.javaClassName "org.allbinary.game.combat.damage.DamageUtil")
(fn DamageUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.COLLIDE "collide"))
(fn DamageUtil.getInstance []
  DamageUtil.instance_f)
(fn DamageUtil._jinit [self]
  (DamageUtil._init_fields self)
  self)
(fn DamageUtil.new [...]
  (var self (setmetatable {} DamageUtil))
  (DamageUtil._jinit self ...)
  self)
(fn DamageUtil.process [self damageableInterface damageableInterface2]
  (damageableInterface:damage (damageableInterface2:getDamage 0) 0)
  (values))
(fn DamageUtil.debugDamage [self collidableInterfaceCompositeInterface1 collidableInterfaceCompositeInterface]
  (var collidableDestroyableDamageableLayer collidableInterfaceCompositeInterface)
  (var damage (collidableDestroyableDamageableLayer:getDamage 0))
  (if (> damage 20000)
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append "Collision ")
      (stringBuffer:append (tostring collidableInterfaceCompositeInterface1))
      (stringBuffer:append " with: ")
      (stringBuffer:append (tostring collidableInterfaceCompositeInterface))
      (stringBuffer:append " damage: ")
      (stringBuffer:appendint damage)
      (self.logUtil:putF (tostring stringBuffer) collidableInterfaceCompositeInterface1 self.COLLIDE))))
(set DamageUtil.instance_f (DamageUtil.new))
DamageUtil

