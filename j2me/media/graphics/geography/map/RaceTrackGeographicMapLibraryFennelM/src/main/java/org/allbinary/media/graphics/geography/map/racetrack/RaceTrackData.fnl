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
;; package org.allbinary.media.graphics.geography.map.racetrack
(var RaceTrackData {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData" RaceTrackData)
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
(var Image (java_lazy "javax.microedition.lcdui.Image"))
(var NullImage (java_lazy "javax.microedition.lcdui.NullImage"))
(var CellPosition (java_lazy "org.allbinary.graphics.CellPosition"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set RaceTrackData.__index RaceTrackData)
(set RaceTrackData.className "RaceTrackData")
(set RaceTrackData.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData")
(fn RaceTrackData._init_fields [self]
  (set self.tileSetImage NullImage.NULL_IMAGE)
  (set self.miniTileSetImage NullImage.NULL_IMAGE)
  (set self.cellWidth 0)
  (set self.cellHeight 0)
  (set self.miniCellWidth 0)
  (set self.miniCellHeight 0)
  (set self.mapArray (. (NullUtil.getInstance) "NULL_INT_ARRAY_ARRAY"))
  (set self.cellTypeIdToGeographicMapCellTypeArray (. (NullUtil.getInstance) "NULL_INT_ARRAY"))
  (set self.NO_OVER_PASSES_ARRAY (java_new_array nil 0))
  (set self.overPassGeographicMapCellPositionArray self.NO_OVER_PASSES_ARRAY)
  (if (= self.id nil)
    (do
      (set self.id nil))))
(fn RaceTrackData._jinit [self id cellWidth cellHeight miniCellWidth miniCellHeight cellTypeIdToGeographicMapCellTypeArray mapArray]
  (RaceTrackData._init_fields self)
  (set self.id id)
  (set self.cellWidth cellWidth)
  (set self.cellHeight cellHeight)
  (set self.miniCellWidth miniCellWidth)
  (set self.miniCellHeight miniCellHeight)
  (set self.mapArray mapArray)
  (set self.cellTypeIdToGeographicMapCellTypeArray cellTypeIdToGeographicMapCellTypeArray)
  self)
(fn RaceTrackData.new [...]
  (var self (setmetatable {} RaceTrackData))
  (RaceTrackData._jinit self ...)
  self)
(fn RaceTrackData.setMapArray [self mapArray]
  (set self.mapArray mapArray))
(fn RaceTrackData.getMapArray [self]
  self.mapArray)
(fn RaceTrackData.setCellTypeIdToGeographicMapCellTypeArray [self cellTypeIdToGeographicMapCellTypeArray]
  (set self.cellTypeIdToGeographicMapCellTypeArray cellTypeIdToGeographicMapCellTypeArray))
(fn RaceTrackData.getCellTypeIdToGeographicMapCellTypeArray [self]
  self.cellTypeIdToGeographicMapCellTypeArray)
(fn RaceTrackData.setCellWidth [self cellWidth]
  (set self.cellWidth cellWidth))
(fn RaceTrackData.getCellWidth [self]
  self.cellWidth)
(fn RaceTrackData.setCellHeight [self cellHeight]
  (set self.cellHeight cellHeight))
(fn RaceTrackData.getCellHeight [self]
  self.cellHeight)
(fn RaceTrackData.getOverPassGeographicMapCellPositionArray [self]
  self.overPassGeographicMapCellPositionArray)
(fn RaceTrackData.setOverPassGeographicMapCellPositionArray [self overPassGeographicMapCellPositionArray]
  (set self.overPassGeographicMapCellPositionArray overPassGeographicMapCellPositionArray))
(fn RaceTrackData.getTileSetImage [self]
  self.tileSetImage)
(fn RaceTrackData.setTileSetImage [self tileSetImage]
  (set self.tileSetImage tileSetImage))
(fn RaceTrackData.getMiniTileSetImage [self]
  self.miniTileSetImage)
(fn RaceTrackData.setMiniTileSetImage [self miniTileSetImage]
  (set self.miniTileSetImage miniTileSetImage))
(fn RaceTrackData.getMiniCellWidth [self]
  self.miniCellWidth)
(fn RaceTrackData.setMiniCellWidth [self miniCellWidth]
  (set self.miniCellWidth miniCellWidth))
(fn RaceTrackData.getMiniCellHeight [self]
  self.miniCellHeight)
(fn RaceTrackData.setMiniCellHeight [self miniCellHeight]
  (set self.miniCellHeight miniCellHeight))
(fn RaceTrackData.setId [self id]
  (set self.id id))
(fn RaceTrackData.getId [self]
  self.id)
RaceTrackData

