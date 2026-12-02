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
(var SpeedTechnology {})
(tset package.loaded "org.allbinary.game.rts.technology.SpeedTechnology" SpeedTechnology)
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
(set SpeedTechnology.__index SpeedTechnology)
(set SpeedTechnology.className "SpeedTechnology")
(set SpeedTechnology.javaClassName "org.allbinary.game.rts.technology.SpeedTechnology")
(set SpeedTechnology.java_implements " RTSInterface ")
(do
  (set SpeedTechnology.java_interfaces (fn []
      [RTSInterface])))
(fn SpeedTechnology._init_fields [self]
  (if (= self.level nil)
    (do
      (set self.level 0)))
  (if (= self.maxLevel nil)
    (do
      (set self.maxLevel 0))))
(fn SpeedTechnology._jinit [self maxLevel]
  (SpeedTechnology._init_fields self)
  (set self.maxLevel maxLevel)
  self)
(fn SpeedTechnology.new [...]
  (var self (setmetatable {} SpeedTechnology))
  (SpeedTechnology._jinit self ...)
  self)
(fn SpeedTechnology.isCompleted [self]
  false)
(fn SpeedTechnology.getPercentComplete [self]
  0)
(fn SpeedTechnology.getLevel [self]
  self.level)
(fn SpeedTechnology.getMaxLevel [self]
  self.maxLevel)
(fn SpeedTechnology.getCost [self]
  0)
(fn SpeedTechnology.downgrade [self] nil)
(fn SpeedTechnology.getDowngradeCost [self]
  0)
(fn SpeedTechnology.isDowngradeable [self]
  false)
(fn SpeedTechnology.getUpgradeCost [self]
  (* (* (self:getLevel) (self:getLevel)) 1000))
(fn SpeedTechnology.isUpgradeable [self]
  (if (< (self:getLevel) (self:getMaxLevel))
    (do
      true)
    (do
      false)))
(fn SpeedTechnology.upgrade [self]
  (set self.level (+ self.level 1))
  (var unitTechnologySingletonFactory (UnitTechnologySingletonFactory.getInstance))
  (unitTechnologySingletonFactory:setSpeed (+ (unitTechnologySingletonFactory:getSpeed) (* (self:getLevel) 100)))
  (values))
(fn SpeedTechnology.isSelfUpgradeable [self]
  false)
SpeedTechnology

