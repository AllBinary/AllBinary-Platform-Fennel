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
(var LayerCoveringCellPositionsUtil {})
(tset package.loaded "org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil" LayerCoveringCellPositionsUtil)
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
(var CellPositionsUtil (java_lazy "org.allbinary.media.graphics.geography.map.CellPositionsUtil"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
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
(set LayerCoveringCellPositionsUtil.__index LayerCoveringCellPositionsUtil)
(set LayerCoveringCellPositionsUtil.className "LayerCoveringCellPositionsUtil")
(set LayerCoveringCellPositionsUtil.javaClassName "org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil")
(fn LayerCoveringCellPositionsUtil._init_fields [self]
  (set self.cellPositionsUtil (CellPositionsUtil.getInstance)))
(fn LayerCoveringCellPositionsUtil._jinit [self]
  (LayerCoveringCellPositionsUtil._init_fields self)
  self)
(fn LayerCoveringCellPositionsUtil.new []
  (LayerCoveringCellPositionsUtil._jinit (setmetatable {} LayerCoveringCellPositionsUtil)))
(fn LayerCoveringCellPositionsUtil.getInstance []
  LayerCoveringCellPositionsUtil.instance_f)
(fn LayerCoveringCellPositionsUtil.getAllXY [self geographicMapInterface layerInterface x y reusableList]
  (var topLeftGeographicMapCellPosition (geographicMapInterface:getCellPositionAtXY x y))
  (self:getAll geographicMapInterface topLeftGeographicMapCellPosition layerInterface reusableList))
(fn LayerCoveringCellPositionsUtil.getAll [self geographicMapInterface topLeftGeographicMapCellPosition layerInterface reusableList]
  (reusableList:clear)
  (var columns (/ (layerInterface:getWidth) (: (geographicMapInterface:getAllBinaryTiledLayer) "getCellWidth")))
  (var rows (/ (layerInterface:getHeight) (: (geographicMapInterface:getAllBinaryTiledLayer) "getCellHeight")))
  (if (rawequal columns 0)
    (do
      (set columns 1)))
  (if (rawequal rows 0)
    (do
      (set rows 1)))
  (self.cellPositionsUtil:getAll geographicMapInterface topLeftGeographicMapCellPosition columns rows reusableList))
(set LayerCoveringCellPositionsUtil.instance_f (LayerCoveringCellPositionsUtil.new))
LayerCoveringCellPositionsUtil

