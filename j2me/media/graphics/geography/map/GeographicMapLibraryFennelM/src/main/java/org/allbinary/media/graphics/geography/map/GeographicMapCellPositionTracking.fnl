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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var GeographicMapCellPositionTracking {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking" GeographicMapCellPositionTracking)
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
(var AllBinaryGameCanvasInterface (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvasInterface"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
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
(set GeographicMapCellPositionTracking.__index GeographicMapCellPositionTracking)
(set GeographicMapCellPositionTracking.className "GeographicMapCellPositionTracking")
(set GeographicMapCellPositionTracking.javaClassName "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking")
(fn GeographicMapCellPositionTracking._init_fields [self]
  (set self.currentGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (set self.previousGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (set self.newGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (set self.currentCellType GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE))
(fn GeographicMapCellPositionTracking._jinit [self]
  (GeographicMapCellPositionTracking._init_fields self)
  self)
(fn GeographicMapCellPositionTracking.new [...]
  (var self (setmetatable {} GeographicMapCellPositionTracking))
  (GeographicMapCellPositionTracking._jinit self ...)
  self)
(fn GeographicMapCellPositionTracking.getCurrentOverCellType [self geographicMap]
  (var geographicMapCellPosition self.currentGeographicMapCellPosition)
  (if (not (rawequal geographicMapCellPosition self.previousGeographicMapCellPosition))
    (do
      (set self.currentCellType (geographicMap:getCellTypeAt geographicMapCellPosition))))
  self.currentCellType)
(fn GeographicMapCellPositionTracking.updateStart [self gameCanvasInterface layer]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (if (not (rawequal gameCanvasInterface SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (do
      (var geographicMapCompositeInterface (gameCanvasInterface:getLayerManager))
      (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
      (set self.newGeographicMapCellPosition (geographicMapInterface:getCellPositionAtXY (+ (layer:getXP) (layer:getHalfWidth)) (+ (layer:getYP) (layer:getHalfHeight))))
      (if (not (rawequal self.newGeographicMapCellPosition self.currentGeographicMapCellPosition))
        (do
          (set self.currentGeographicMapCellPosition self.newGeographicMapCellPosition)
          (set jf_ret_12 true) (set jf_val_12 true)))))
  (if jf_ret_12 jf_val_12
    (do
    false)))
(fn GeographicMapCellPositionTracking.updateEnd [self]
  (if (not (rawequal self.currentGeographicMapCellPosition self.previousGeographicMapCellPosition))
    (do
      (set self.previousGeographicMapCellPosition self.currentGeographicMapCellPosition)
      true)
    (do
      false)))
(fn GeographicMapCellPositionTracking.getPreviousGeographicMapCellPosition [self]
  self.previousGeographicMapCellPosition)
(fn GeographicMapCellPositionTracking.getCurrentGeographicMapCellPosition [self]
  self.currentGeographicMapCellPosition)
GeographicMapCellPositionTracking

