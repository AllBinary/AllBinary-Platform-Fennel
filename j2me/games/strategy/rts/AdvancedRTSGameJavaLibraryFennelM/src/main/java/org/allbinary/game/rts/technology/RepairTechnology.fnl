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
(var RepairTechnology {})
(tset package.loaded "org.allbinary.game.rts.technology.RepairTechnology" RepairTechnology)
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
(set RepairTechnology.__index RepairTechnology)
(set RepairTechnology.className "RepairTechnology")
(set RepairTechnology.javaClassName "org.allbinary.game.rts.technology.RepairTechnology")
(set RepairTechnology.java_implements " RTSInterface ")
(do
  (set RepairTechnology.java_interfaces (fn []
      [RTSInterface])))
(fn RepairTechnology._init_fields [self]
  (if (= self.level nil)
    (do
      (set self.level 0)))
  (if (= self.maxLevel nil)
    (do
      (set self.maxLevel 0))))
(fn RepairTechnology._jinit [self maxLevel]
  (RepairTechnology._init_fields self)
  (set self.maxLevel maxLevel)
  self)
(fn RepairTechnology.new [...]
  (var self (setmetatable {} RepairTechnology))
  (RepairTechnology._jinit self ...)
  self)
(fn RepairTechnology.isCompleted [self]
  false)
(fn RepairTechnology.getPercentComplete [self]
  0)
(fn RepairTechnology.getLevel [self]
  self.level)
(fn RepairTechnology.getMaxLevel [self]
  self.maxLevel)
(fn RepairTechnology.getCost [self]
  0)
(fn RepairTechnology.downgrade [self] nil)
(fn RepairTechnology.getDowngradeCost [self]
  0)
(fn RepairTechnology.isDowngradeable [self]
  false)
(fn RepairTechnology.getUpgradeCost [self]
  (* (* (self:getLevel) (self:getLevel)) 1000))
(fn RepairTechnology.isUpgradeable [self]
  (if (< (self:getLevel) (self:getMaxLevel))
    (do
      true)
    (do
      false)))
(fn RepairTechnology.upgrade [self]
  (set self.level (+ self.level 1))
  (var unitTechnologySingletonFactory (UnitTechnologySingletonFactory.getInstance))
  (unitTechnologySingletonFactory:setRepair (+ (unitTechnologySingletonFactory:getRepair) (* (self:getLevel) 10)))
  (values))
(fn RepairTechnology.isSelfUpgradeable [self]
  false)
RepairTechnology

