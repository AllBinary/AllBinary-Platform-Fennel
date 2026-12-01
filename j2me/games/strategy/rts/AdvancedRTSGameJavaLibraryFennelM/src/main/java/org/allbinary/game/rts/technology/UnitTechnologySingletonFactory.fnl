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
(var UnitTechnologySingletonFactory {})
(tset package.loaded "org.allbinary.game.rts.technology.UnitTechnologySingletonFactory" UnitTechnologySingletonFactory)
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
(set UnitTechnologySingletonFactory.__index UnitTechnologySingletonFactory)
(set UnitTechnologySingletonFactory.className "UnitTechnologySingletonFactory")
(set UnitTechnologySingletonFactory.javaClassName "org.allbinary.game.rts.technology.UnitTechnologySingletonFactory")
(fn UnitTechnologySingletonFactory._init_fields [self]
  (if (= self.damage nil)
    (do
      (set self.damage 0)))
  (if (= self.health nil)
    (do
      (set self.health 0)))
  (if (= self.reload nil)
    (do
      (set self.reload 0)))
  (if (= self.repair nil)
    (do
      (set self.repair 0)))
  (if (= self.speed nil)
    (do
      (set self.speed 0))))
(fn UnitTechnologySingletonFactory.getInstance []
  UnitTechnologySingletonFactory.instance_f)
(fn UnitTechnologySingletonFactory._jinit [self]
  (UnitTechnologySingletonFactory._init_fields self)
  self)
(fn UnitTechnologySingletonFactory.new [...]
  (var self (setmetatable {} UnitTechnologySingletonFactory))
  (UnitTechnologySingletonFactory._jinit self ...)
  self)
(fn UnitTechnologySingletonFactory.init [self]
  (self:setDamage 0)
  (self:setHealth 0)
  (self:setReload 0)
  (self:setRepair 0)
  (self:setSpeed 0)
  (values))
(fn UnitTechnologySingletonFactory.getDamage [self]
  self.damage)
(fn UnitTechnologySingletonFactory.setDamage [self damage]
  (set self.damage damage))
(fn UnitTechnologySingletonFactory.getHealth [self]
  self.health)
(fn UnitTechnologySingletonFactory.setHealth [self health]
  (set self.health health))
(fn UnitTechnologySingletonFactory.getReload [self]
  self.reload)
(fn UnitTechnologySingletonFactory.setReload [self reload]
  (set self.reload reload))
(fn UnitTechnologySingletonFactory.getRepair [self]
  self.repair)
(fn UnitTechnologySingletonFactory.setRepair [self repair]
  (set self.repair repair))
(fn UnitTechnologySingletonFactory.getSpeed [self]
  self.speed)
(fn UnitTechnologySingletonFactory.setSpeed [self speed]
  (set self.speed speed))
(set UnitTechnologySingletonFactory.instance_f (UnitTechnologySingletonFactory.new))
UnitTechnologySingletonFactory

