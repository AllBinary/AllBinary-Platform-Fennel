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
;; package org.allbinary.game.layer
(var Aggression {})
(tset package.loaded "org.allbinary.game.layer.Aggression" Aggression)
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
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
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
(set Aggression.__index Aggression)
(set Aggression.className "Aggression")
(set Aggression.javaClassName "org.allbinary.game.layer.Aggression")
(fn Aggression._init_fields [self]
  (set self.ram (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0))
  (set self.projectile (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0))
  (set self.drops (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0)))
(fn Aggression._jinit [self ram projectile drops]
  (Aggression._init_fields self)
  (self:setRam ram)
  (self:setProjectile projectile)
  (self:setDrops drops)
  self)
(fn Aggression.new [...]
  (var self (setmetatable {} Aggression))
  (Aggression._jinit self ...)
  self)
(fn Aggression.getRam [self]
  self.ram)
(fn Aggression.setRam [self ram]
  (set self.ram ram))
(fn Aggression.getProjectile [self]
  self.projectile)
(fn Aggression.setProjectile [self projectile]
  (set self.projectile projectile))
(fn Aggression.getDrops [self]
  self.drops)
(fn Aggression.setDrops [self drops]
  (set self.drops drops))
Aggression

