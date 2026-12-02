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
;; package org.allbinary.game.rts.technology
(var ReloadTechnology {})
(tset package.loaded "org.allbinary.game.rts.technology.ReloadTechnology" ReloadTechnology)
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
(var RTSInterface (java_lazy "org.allbinary.game.layer.RTSInterface"))
(var UnitTechnologySingletonFactory (java_lazy "org.allbinary.game.rts.technology.UnitTechnologySingletonFactory"))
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
(set ReloadTechnology.__index ReloadTechnology)
(set ReloadTechnology.className "ReloadTechnology")
(set ReloadTechnology.javaClassName "org.allbinary.game.rts.technology.ReloadTechnology")
(set ReloadTechnology.java_implements " RTSInterface ")
(do
  (set ReloadTechnology.java_interfaces (fn []
      [RTSInterface])))
(fn ReloadTechnology._init_fields [self]
  (if (= self.level nil)
    (do
      (set self.level 0)))
  (if (= self.maxLevel nil)
    (do
      (set self.maxLevel 0))))
(fn ReloadTechnology._jinit [self maxLevel]
  (ReloadTechnology._init_fields self)
  (set self.maxLevel maxLevel)
  self)
(fn ReloadTechnology.new [...]
  (var self (setmetatable {} ReloadTechnology))
  (ReloadTechnology._jinit self ...)
  self)
(fn ReloadTechnology.isCompleted [self]
  false)
(fn ReloadTechnology.getPercentComplete [self]
  0)
(fn ReloadTechnology.getLevel [self]
  self.level)
(fn ReloadTechnology.getMaxLevel [self]
  self.maxLevel)
(fn ReloadTechnology.getCost [self]
  0)
(fn ReloadTechnology.downgrade [self] nil)
(fn ReloadTechnology.getDowngradeCost [self]
  0)
(fn ReloadTechnology.isDowngradeable [self]
  false)
(fn ReloadTechnology.getUpgradeCost [self]
  (* (* (self:getLevel) (self:getLevel)) 1000))
(fn ReloadTechnology.isUpgradeable [self]
  (if (< (self:getLevel) (self:getMaxLevel))
    (do
      true)
    (do
      false)))
(fn ReloadTechnology.upgrade [self]
  (set self.level (+ self.level 1))
  (var unitTechnologySingletonFactory (UnitTechnologySingletonFactory.getInstance))
  (unitTechnologySingletonFactory:setReload (+ (unitTechnologySingletonFactory:getReload) (* (self:getLevel) 10)))
  (values))
(fn ReloadTechnology.isSelfUpgradeable [self]
  false)
ReloadTechnology

