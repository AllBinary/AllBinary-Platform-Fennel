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
(var DamageableBaseBehavior {})
(tset package.loaded "org.allbinary.game.combat.damage.DamageableBaseBehavior" DamageableBaseBehavior)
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
(var DamageableInterface (require "org.allbinary.game.combat.damage.DamageableInterface"))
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
(set DamageableBaseBehavior.__index DamageableBaseBehavior)
(set DamageableBaseBehavior.className "DamageableBaseBehavior")
(set DamageableBaseBehavior.javaClassName "org.allbinary.game.combat.damage.DamageableBaseBehavior")
(set DamageableBaseBehavior.java_implements " DamageableInterface ")
(do
  (set DamageableBaseBehavior.java_interfaces (fn []
      [DamageableInterface])))
(fn DamageableBaseBehavior._jinit [self]
  self)
(fn DamageableBaseBehavior.new []
  (DamageableBaseBehavior._jinit (setmetatable {} DamageableBaseBehavior)))
(fn DamageableBaseBehavior.getInstance []
  DamageableBaseBehavior.instance_f)
(fn DamageableBaseBehavior.getName [self]
  (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")))
(fn DamageableBaseBehavior.damage [self damage damageType] nil)
(fn DamageableBaseBehavior.getDamage [self damageType]
  6000)
(set DamageableBaseBehavior.instance_f (DamageableBaseBehavior.new))
DamageableBaseBehavior

