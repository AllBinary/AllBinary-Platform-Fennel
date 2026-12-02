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
(var HealthTechnology {})
(tset package.loaded "org.allbinary.game.rts.technology.HealthTechnology" HealthTechnology)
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
(set HealthTechnology.__index HealthTechnology)
(set HealthTechnology.className "HealthTechnology")
(set HealthTechnology.javaClassName "org.allbinary.game.rts.technology.HealthTechnology")
(set HealthTechnology.java_implements " RTSInterface ")
(do
  (set HealthTechnology.java_interfaces (fn []
      [RTSInterface])))
(fn HealthTechnology._init_fields [self]
  (if (= self.level nil)
    (do
      (set self.level 0)))
  (if (= self.maxLevel nil)
    (do
      (set self.maxLevel 0))))
(fn HealthTechnology._jinit [self maxLevel]
  (HealthTechnology._init_fields self)
  (set self.maxLevel maxLevel)
  self)
(fn HealthTechnology.new [...]
  (var self (setmetatable {} HealthTechnology))
  (HealthTechnology._jinit self ...)
  self)
(fn HealthTechnology.isCompleted [self]
  false)
(fn HealthTechnology.getPercentComplete [self]
  0)
(fn HealthTechnology.getLevel [self]
  self.level)
(fn HealthTechnology.getMaxLevel [self]
  self.maxLevel)
(fn HealthTechnology.getCost [self]
  0)
(fn HealthTechnology.downgrade [self] nil)
(fn HealthTechnology.getDowngradeCost [self]
  0)
(fn HealthTechnology.isDowngradeable [self]
  false)
(fn HealthTechnology.getUpgradeCost [self]
  (* (* (self:getLevel) (self:getLevel)) 1000))
(fn HealthTechnology.isUpgradeable [self]
  (if (< (self:getLevel) (self:getMaxLevel))
    (do
      true)
    (do
      false)))
(fn HealthTechnology.upgrade [self]
  (set self.level (+ self.level 1))
  (var unitTechnologySingletonFactory (UnitTechnologySingletonFactory.getInstance))
  (unitTechnologySingletonFactory:setHealth (+ (unitTechnologySingletonFactory:getHealth) (* (self:getLevel) 100)))
  (values))
(fn HealthTechnology.isSelfUpgradeable [self]
  false)
HealthTechnology

