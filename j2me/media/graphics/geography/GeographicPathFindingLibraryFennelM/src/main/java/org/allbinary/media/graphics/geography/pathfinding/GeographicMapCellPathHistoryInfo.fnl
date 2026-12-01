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
;; package org.allbinary.media.graphics.geography.pathfinding
(var GeographicMapCellPathHistoryInfo {})
(tset package.loaded "org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo" GeographicMapCellPathHistoryInfo)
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
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var SimpleGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory"))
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
(set GeographicMapCellPathHistoryInfo.__index GeographicMapCellPathHistoryInfo)
(set GeographicMapCellPathHistoryInfo.className "GeographicMapCellPathHistoryInfo")
(set GeographicMapCellPathHistoryInfo.javaClassName "org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo")
(fn GeographicMapCellPathHistoryInfo._init_fields [self]
  (set self.previousGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (set self.previousOnPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (set self.nextUnvisitedOnPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (set self.nextOnPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (set self.nextChosenOnPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
(fn GeographicMapCellPathHistoryInfo._jinit [self]
  (GeographicMapCellPathHistoryInfo._init_fields self)
  self)
(fn GeographicMapCellPathHistoryInfo.new []
  (GeographicMapCellPathHistoryInfo._jinit (setmetatable {} GeographicMapCellPathHistoryInfo)))
(fn GeographicMapCellPathHistoryInfo.getPreviousGeographicMapCellPosition [self]
  self.previousGeographicMapCellPosition)
(fn GeographicMapCellPathHistoryInfo.setPreviousGeographicMapCellPosition [self previousGeographicMapCellPosition]
  (set self.previousGeographicMapCellPosition previousGeographicMapCellPosition))
(fn GeographicMapCellPathHistoryInfo.getPreviousOnPathGeographicMapCellPosition [self]
  self.previousOnPathGeographicMapCellPosition)
(fn GeographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition [self previousOnPathGeographicMapCellPosition]
  (set self.previousOnPathGeographicMapCellPosition previousOnPathGeographicMapCellPosition))
(fn GeographicMapCellPathHistoryInfo.getNextUnvisitedOnPathGeographicMapCellPosition [self]
  self.nextUnvisitedOnPathGeographicMapCellPosition)
(fn GeographicMapCellPathHistoryInfo.setNextUnvisitedOnPathGeographicMapCellPosition [self nextUnvisitedOnPathGeographicMapCellPosition]
  (set self.nextUnvisitedOnPathGeographicMapCellPosition nextUnvisitedOnPathGeographicMapCellPosition))
(fn GeographicMapCellPathHistoryInfo.getNextOnPathGeographicMapCellPosition [self]
  self.nextOnPathGeographicMapCellPosition)
(fn GeographicMapCellPathHistoryInfo.setNextOnPathGeographicMapCellPosition [self nextOnPathGeographicMapCellPosition]
  (set self.nextOnPathGeographicMapCellPosition nextOnPathGeographicMapCellPosition))
(fn GeographicMapCellPathHistoryInfo.getNextChosenOnPathGeographicMapCellPosition [self]
  self.nextChosenOnPathGeographicMapCellPosition)
(fn GeographicMapCellPathHistoryInfo.setNextChosenOnPathGeographicMapCellPosition [self nextChosenOnPathGeographicMapCellPosition]
  (set self.nextChosenOnPathGeographicMapCellPosition nextChosenOnPathGeographicMapCellPosition))
GeographicMapCellPathHistoryInfo

