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
;; package org.allbinary.media.graphics.geography.map
(var SimpleGeographicMap {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.SimpleGeographicMap" SimpleGeographicMap)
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
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
(var GeographicMapCellTypeFactory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory"))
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
(set SimpleGeographicMap.__index SimpleGeographicMap)
(set SimpleGeographicMap.className "SimpleGeographicMap")
(set SimpleGeographicMap.javaClassName "org.allbinary.media.graphics.geography.map.SimpleGeographicMap")
(fn SimpleGeographicMap._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.id nil)
    (do
      (set self.id nil)))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.cellTypeIdToGeographicMapCellType nil)
    (do
      (set self.cellTypeIdToGeographicMapCellType nil)))
  (if (= self.tiledLayer nil)
    (do
      (set self.tiledLayer nil)))
  (set self.foregroundBasicColor (. (BasicColorFactory.getInstance) "NULL_COLOR"))
  (set self.backgroundBasicColor (. (BasicColorFactory.getInstance) "NULL_COLOR"))
  (set self.geographicMapCellTypeFactory (GeographicMapCellTypeFactory.getInstance)))
(fn SimpleGeographicMap._jinit [self id name cellTypeIdToGeographicMapCellType tiledLayer foregroundBasicColor backgroundBasicColor]
  (SimpleGeographicMap._init_fields self)
  (set self.id id)
  (set self.name_f name)
  (set self.cellTypeIdToGeographicMapCellType cellTypeIdToGeographicMapCellType)
  (set self.tiledLayer tiledLayer)
  (self:setBackgroundBasicColor backgroundBasicColor)
  (self:setForegroundBasicColor foregroundBasicColor)
  self)
(fn SimpleGeographicMap.new [...]
  (var self (setmetatable {} SimpleGeographicMap))
  (SimpleGeographicMap._jinit self ...)
  self)
(fn SimpleGeographicMap.getId [self]
  self.id)
(fn SimpleGeographicMap.getName [self]
  self.name_f)
(fn SimpleGeographicMap.reset [self] nil)
(fn SimpleGeographicMap.getAllBinaryTiledLayer [self]
  self.tiledLayer)
(fn SimpleGeographicMap.getCellTypeAt [self cellPosition]
  (var i_column (cellPosition:getColumn))
  (var i_row (cellPosition:getRow))
  (var cellTypeId (self.tiledLayer:getCell i_column i_row))
  (if (< cellTypeId 0)
    (do
      (set cellTypeId (self.tiledLayer:getAnimatedTile cellTypeId))))
  (self.geographicMapCellTypeFactory:get (. self.cellTypeIdToGeographicMapCellType (+ cellTypeId 1))))
(fn SimpleGeographicMap.getCellTypeFromMapCellTypeInt [self cellTypeId]
  (. self.cellTypeIdToGeographicMapCellType (+ cellTypeId 1)))
(fn SimpleGeographicMap.getForegroundBasicColor [self]
  self.foregroundBasicColor)
(fn SimpleGeographicMap.setForegroundBasicColor [self foregroundBasicColor]
  (set self.foregroundBasicColor foregroundBasicColor))
(fn SimpleGeographicMap.getBackgroundBasicColor [self]
  self.backgroundBasicColor)
(fn SimpleGeographicMap.setBackgroundBasicColor [self backgroundBasicColor]
  (set self.backgroundBasicColor backgroundBasicColor))
SimpleGeographicMap

