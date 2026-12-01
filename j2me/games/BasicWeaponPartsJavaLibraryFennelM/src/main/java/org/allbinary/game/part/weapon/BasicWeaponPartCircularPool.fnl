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
;; package org.allbinary.game.part.weapon
(var BasicWeaponPartCircularPool {})
(tset package.loaded "org.allbinary.game.part.weapon.BasicWeaponPartCircularPool" BasicWeaponPartCircularPool)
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
(var WeaponProperties (java_lazy "org.allbinary.game.combat.weapon.WeaponProperties"))
(var ScoreableInterface (java_lazy "org.allbinary.game.score.ScoreableInterface"))
(var RelativeRelationship (java_lazy "org.allbinary.graphics.RelativeRelationship"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var BasicWeaponPart (java_lazy "org.allbinary.game.part.weapon.BasicWeaponPart"))
(var BasicWeaponPartFactoryInterface (java_lazy "org.allbinary.game.part.weapon.BasicWeaponPartFactoryInterface"))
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
(set BasicWeaponPartCircularPool.__index BasicWeaponPartCircularPool)
(set BasicWeaponPartCircularPool.className "BasicWeaponPartCircularPool")
(set BasicWeaponPartCircularPool.javaClassName "org.allbinary.game.part.weapon.BasicWeaponPartCircularPool")
(fn BasicWeaponPartCircularPool._init_fields [self]
  (set self.basicWeaponPart BasicWeaponPart.NULL_BASIC_WEAPON_PART))
(fn BasicWeaponPartCircularPool._jinit [self]
  (BasicWeaponPartCircularPool._init_fields self)
  self)
(fn BasicWeaponPartCircularPool.new []
  (BasicWeaponPartCircularPool._jinit (setmetatable {} BasicWeaponPartCircularPool)))
(fn BasicWeaponPartCircularPool.init [self basicWeaponPartFactoryInterface]
  (set self.basicWeaponPart (basicWeaponPartFactoryInterface:getInstance)))
(fn BasicWeaponPartCircularPool.getInstance [self sourceLayerInterface weaponProperties scoreableInterface relativeRelationship]
  (self.basicWeaponPart:init sourceLayerInterface weaponProperties scoreableInterface relativeRelationship)
  self.basicWeaponPart)
(set BasicWeaponPartCircularPool.NULL_BASIC_WEAPON_PART_CIRCULAR_POOL (BasicWeaponPartCircularPool.new))
BasicWeaponPartCircularPool

