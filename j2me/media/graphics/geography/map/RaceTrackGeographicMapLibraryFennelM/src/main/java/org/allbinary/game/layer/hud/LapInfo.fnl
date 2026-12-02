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
;; package org.allbinary.game.layer.hud
(var LapInfo {})
(tset package.loaded "org.allbinary.game.layer.hud.LapInfo" LapInfo)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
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
(set LapInfo.__index LapInfo)
(set LapInfo.className "LapInfo")
(set LapInfo.javaClassName "org.allbinary.game.layer.hud.LapInfo")
(fn LapInfo._init_fields [self]
  (if (= self.numberOfLaps nil)
    (do
      (set self.numberOfLaps 0)))
  (if (= self.totalLaps nil)
    (do
      (set self.totalLaps 0))))
(fn LapInfo._jinit [self totalLaps]
  (LapInfo._init_fields self)
  (set self.totalLaps totalLaps)
  (set self.numberOfLaps 1)
  self)
(fn LapInfo.new [...]
  (var self (setmetatable {} LapInfo))
  (LapInfo._jinit self ...)
  self)
(fn LapInfo.add [self]
  (set self.numberOfLaps (+ self.numberOfLaps 1)))
(fn LapInfo.getCurrentLap [self]
  self.numberOfLaps)
(fn LapInfo.getTotalLaps [self]
  self.totalLaps)
(fn LapInfo.isDone [self]
  (if (>= self.numberOfLaps self.totalLaps)
    (do
      true)
    (do
      false)))
(fn LapInfo.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "isDone: ")
  (stringBuffer:appendboolean (self:isDone))
  (stringBuffer:append " CurrentLap: ")
  (stringBuffer:appendint (self:getCurrentLap))
  (stringBuffer:append " Total Laps: ")
  (stringBuffer:appendint (self:getTotalLaps))
  (tostring stringBuffer))
(do
  (set LapInfo.__tostring (fn [self]
      (self:toString))))
(set LapInfo.NULL_LAP_INFO (LapInfo.new (- 1)))
LapInfo

