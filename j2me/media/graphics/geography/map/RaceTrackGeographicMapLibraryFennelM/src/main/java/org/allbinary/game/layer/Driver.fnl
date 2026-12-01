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
(var Driver {})
(tset package.loaded "org.allbinary.game.layer.Driver" Driver)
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
(var Aggression (java_lazy "org.allbinary.game.layer.Aggression"))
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
(set Driver.__index Driver)
(set Driver.className "Driver")
(set Driver.javaClassName "org.allbinary.game.layer.Driver")
(fn Driver._init_fields [self]
  (set self.turnSpeed (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0))
  (set self.trackPathSelectionSkill (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0))
  (if (= self.aggression nil)
    (do
      (set self.aggression nil))))
(fn Driver._jinit [self turnSpeed trackPathSelectionSkill aggression]
  (Driver._init_fields self)
  (self:setTurnSpeed turnSpeed)
  (self:setTrackPathSelectionSkill trackPathSelectionSkill)
  (set self.aggression aggression)
  self)
(fn Driver.new [...]
  (var self (setmetatable {} Driver))
  (Driver._jinit self ...)
  self)
(fn Driver.getTurnSpeed [self]
  self.turnSpeed)
(fn Driver.setTurnSpeed [self turnSpeed]
  (set self.turnSpeed turnSpeed))
(fn Driver.getTrackPathSelectionSkill [self]
  self.trackPathSelectionSkill)
(fn Driver.setTrackPathSelectionSkill [self trackPathSelectionSkill]
  (set self.trackPathSelectionSkill trackPathSelectionSkill))
(fn Driver.getAggression [self]
  self.aggression)
(fn Driver.setAggression [self aggression]
  (set self.aggression aggression))
(set Driver.NULL_DRIVER (Driver.new (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0) (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0) (Aggression.new (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0) (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0) (: (SmallIntegerSingletonFactory.getInstance) "getAt" 0))))
Driver

