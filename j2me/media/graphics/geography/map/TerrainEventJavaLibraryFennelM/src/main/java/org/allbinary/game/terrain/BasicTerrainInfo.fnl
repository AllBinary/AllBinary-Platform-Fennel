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
;; package org.allbinary.game.terrain
(var BasicTerrainInfo {})
(tset package.loaded "org.allbinary.game.terrain.BasicTerrainInfo" BasicTerrainInfo)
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
(var Angle (java_lazy "org.allbinary.math.Angle"))
(var AngleFactory (java_lazy "org.allbinary.math.AngleFactory"))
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
(set BasicTerrainInfo.__index BasicTerrainInfo)
(set BasicTerrainInfo.className "BasicTerrainInfo")
(set BasicTerrainInfo.javaClassName "org.allbinary.game.terrain.BasicTerrainInfo")
(fn BasicTerrainInfo._init_fields [self]
  (if (= self.angle nil)
    (do
      (set self.angle nil))))
(fn BasicTerrainInfo._jinit [self angle]
  (BasicTerrainInfo._init_fields self)
  (set self.angle angle)
  self)
(fn BasicTerrainInfo.new [...]
  (var self (setmetatable {} BasicTerrainInfo))
  (BasicTerrainInfo._jinit self ...)
  self)
(fn BasicTerrainInfo.getAngle [self]
  self.angle)
(fn BasicTerrainInfo.setAngle [self angle]
  (set self.angle angle))
(set BasicTerrainInfo.NULL_BASIC_TERRAIN_INFO (BasicTerrainInfo.new (. (AngleFactory.getInstance) "NOT_ANGLE")))
BasicTerrainInfo

