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
(var CellPositionsUtil {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.CellPositionsUtil" CellPositionsUtil)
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
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var BasicArrayListS (java_lazy "org.allbinary.util.BasicArrayListS"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var BasicGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory"))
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
(set CellPositionsUtil.__index CellPositionsUtil)
(set CellPositionsUtil.className "CellPositionsUtil")
(set CellPositionsUtil.javaClassName "org.allbinary.media.graphics.geography.map.CellPositionsUtil")
(fn CellPositionsUtil._init_fields [self]
  (set self.reusableSingleThreadedSurroundingList (BasicArrayListS.new 8))
  (set self.surroundArray [{"jt" "I" 1 (- 1) 2 (- 1)} {"jt" "I" 1 0 2 (- 1)} {"jt" "I" 1 1 2 (- 1)} {"jt" "I" 1 (- 1) 2 1} {"jt" "I" 1 0 2 1} {"jt" "I" 1 1 2 1} {"jt" "I" 1 1 2 0} {"jt" "I" 1 (- 1) 2 0}]))
(fn CellPositionsUtil._jinit [self]
  (CellPositionsUtil._init_fields self)
  self)
(fn CellPositionsUtil.new []
  (CellPositionsUtil._jinit (setmetatable {} CellPositionsUtil)))
(fn CellPositionsUtil.getInstance []
  CellPositionsUtil.instance_f)
(fn CellPositionsUtil.getAll [self geographicMapInterface topRightGeographicMapCellPosition columns rows reusableList]
  (reusableList:clear)
  (var geographicMapCellPositionFactory (geographicMapInterface:getGeographicMapCellPositionFactory))
  (var lastColumn (+ (topRightGeographicMapCellPosition:getColumn) columns))
  (var lastRow (+ (topRightGeographicMapCellPosition:getRow) rows))
  (if (or (and (> columns 1) (> lastColumn (: (geographicMapInterface:getAllBinaryTiledLayer) "getColumns"))) (and (> rows 1) (> lastRow (: (geographicMapInterface:getAllBinaryTiledLayer) "getRows"))))
    (do
      reusableList)
    (do
      (for [rowIndex 0 (- rows 1)]
        (for [columnIndex 0 (- columns 1)]
          (var geographicMapCellPosition (geographicMapCellPositionFactory:getAt (+ (topRightGeographicMapCellPosition:getColumn) columnIndex) (+ (topRightGeographicMapCellPosition:getRow) rowIndex)))
          (reusableList:add geographicMapCellPosition)))
      reusableList)))
(fn CellPositionsUtil.getAllSurrounding [self geographicMapInterface occupyList reusableList]
  (reusableList:clear)
  (for [index (- (occupyList:size) 1) 0 (- 1)]
    (var layerGeographicMapCellPosition (occupyList:get index))
    (var surroundingGeographicMapCellPositionList (self:getAllSurroundingAt geographicMapInterface layerGeographicMapCellPosition self.reusableSingleThreadedSurroundingList))
    (for [index2 (- (surroundingGeographicMapCellPositionList:size) 1) 0 (- 1)]
      (var geographicMapCellPosition (surroundingGeographicMapCellPositionList:get index2))
      (if (and (not (pick-values 1 (reusableList:contains geographicMapCellPosition))) (not (pick-values 1 (occupyList:contains geographicMapCellPosition))))
        (do
          (reusableList:add geographicMapCellPosition)))))
  reusableList)
(fn CellPositionsUtil.getAllSurroundingAt [self geographicMapInterface layerGeographicMapCellPosition reusableSurroundingList]
  (reusableSurroundingList:clear)
  (var geographicMapCellPositionFactory (geographicMapInterface:getGeographicMapCellPositionFactory))
  (var tiledLayer (geographicMapInterface:getAllBinaryTiledLayer))
  (var row 0)
  (var column 0)
  (for [index 0 (- 8 1)]
    (set column (+ (layerGeographicMapCellPosition:getColumn) (. (. self.surroundArray (+ index 1)) 1)))
    (set row (+ (layerGeographicMapCellPosition:getRow) (. (. self.surroundArray (+ index 1)) 2)))
    (if (tiledLayer:isOnTileLayer column row)
      (do
        (var geographicMapCellPosition (geographicMapCellPositionFactory:getAt column row))
        (reusableSurroundingList:add geographicMapCellPosition))))
  reusableSurroundingList)
(set CellPositionsUtil.instance_f (CellPositionsUtil.new))
CellPositionsUtil

