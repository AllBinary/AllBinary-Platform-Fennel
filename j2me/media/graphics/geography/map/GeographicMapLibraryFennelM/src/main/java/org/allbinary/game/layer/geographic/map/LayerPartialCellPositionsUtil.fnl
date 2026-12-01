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
;; package org.allbinary.game.layer.geographic.map
(var LayerPartialCellPositionsUtil {})
(tset package.loaded "org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil" LayerPartialCellPositionsUtil)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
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
(set LayerPartialCellPositionsUtil.__index LayerPartialCellPositionsUtil)
(set LayerPartialCellPositionsUtil.className "LayerPartialCellPositionsUtil")
(set LayerPartialCellPositionsUtil.javaClassName "org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil")
(fn LayerPartialCellPositionsUtil._jinit [self]
  self)
(fn LayerPartialCellPositionsUtil.new []
  (LayerPartialCellPositionsUtil._jinit (setmetatable {} LayerPartialCellPositionsUtil)))
(fn LayerPartialCellPositionsUtil.getAll [self geographicMapInterface layerInterface reusableList]
  (reusableList:clear)
  (var topLeftGeographicMapCellPosition (geographicMapInterface:getCellPositionAtXYNoThrow (layerInterface:getXP) (layerInterface:getYP)))
  (var topRightGeographicMapCellPosition (geographicMapInterface:getCellPositionAtXYNoThrow (+ (layerInterface:getXP) (layerInterface:getWidth)) (layerInterface:getYP)))
  (var bottomLeftGeographicMapCellPosition (geographicMapInterface:getCellPositionAtXYNoThrow (layerInterface:getXP) (+ (layerInterface:getYP) (layerInterface:getHeight))))
  (var bottomRightGeographicMapCellPosition (geographicMapInterface:getCellPositionAtXYNoThrow (+ (layerInterface:getXP) (layerInterface:getWidth)) (+ (layerInterface:getYP) (layerInterface:getHeight))))
  (if (not (rawequal topLeftGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (do
      (reusableList:add topLeftGeographicMapCellPosition)))
  (if (and (not (rawequal topRightGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) (not (rawequal topLeftGeographicMapCellPosition topRightGeographicMapCellPosition)))
    (do
      (reusableList:add topRightGeographicMapCellPosition)))
  (if (and (not (rawequal bottomLeftGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) (not (pick-values 1 (reusableList:contains bottomLeftGeographicMapCellPosition))))
    (do
      (reusableList:add bottomLeftGeographicMapCellPosition)))
  (if (and (not (rawequal bottomRightGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) (not (pick-values 1 (reusableList:contains bottomRightGeographicMapCellPosition))))
    (do
      (reusableList:add bottomRightGeographicMapCellPosition)))
  reusableList)
(fn LayerPartialCellPositionsUtil.getAllDXY [self geographicMapInterface layerInterface dx dy reusableList]
  (reusableList:clear)
  (var topLeftGeographicMapCellPosition (geographicMapInterface:getCellPositionAtXYNoThrow (+ (layerInterface:getXP) dx) (+ (layerInterface:getYP) dy)))
  (var topRightGeographicMapCellPosition (geographicMapInterface:getCellPositionAtXYNoThrow (+ (+ (layerInterface:getXP) (layerInterface:getWidth)) dx) (+ (layerInterface:getYP) dy)))
  (var bottomLeftGeographicMapCellPosition (geographicMapInterface:getCellPositionAtXYNoThrow (+ (layerInterface:getXP) dx) (+ (+ (layerInterface:getYP) (layerInterface:getHeight)) dy)))
  (var bottomRightGeographicMapCellPosition (geographicMapInterface:getCellPositionAtXYNoThrow (+ (+ (layerInterface:getXP) (layerInterface:getWidth)) dx) (+ (+ (layerInterface:getYP) (layerInterface:getHeight)) dy)))
  (if (not (rawequal topLeftGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (do
      (reusableList:add topLeftGeographicMapCellPosition)))
  (if (and (not (rawequal topRightGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) (not (rawequal topLeftGeographicMapCellPosition topRightGeographicMapCellPosition)))
    (do
      (reusableList:add topRightGeographicMapCellPosition)))
  (if (and (not (rawequal bottomLeftGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) (not (pick-values 1 (reusableList:contains bottomLeftGeographicMapCellPosition))))
    (do
      (reusableList:add bottomLeftGeographicMapCellPosition)))
  (if (and (not (rawequal bottomRightGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) (not (pick-values 1 (reusableList:contains bottomRightGeographicMapCellPosition))))
    (do
      (reusableList:add bottomRightGeographicMapCellPosition)))
  reusableList)
(fn LayerPartialCellPositionsUtil.getInstance []
  LayerPartialCellPositionsUtil.instance_f)
(set LayerPartialCellPositionsUtil.instance_f (LayerPartialCellPositionsUtil.new))
LayerPartialCellPositionsUtil

