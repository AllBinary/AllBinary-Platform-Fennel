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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set RaceTrackData.__index RaceTrackData)
(set RaceTrackData.className "RaceTrackData")
(set RaceTrackData.javaClassName "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData")
(fn RaceTrackData._init_fields [self]
  (set self.tileSetImage_pRaceTrackData NullImage.NULL_IMAGE)
  (set self.miniTileSetImage_pRaceTrackData NullImage.NULL_IMAGE)
  (set self.cellWidth_pRaceTrackData 0)
  (set self.cellHeight_pRaceTrackData 0)
  (set self.miniCellWidth_pRaceTrackData 0)
  (set self.miniCellHeight_pRaceTrackData 0)
  (set self.mapArray_pRaceTrackData (. (NullUtil.getInstance) "NULL_INT_ARRAY_ARRAY"))
  (set self.cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData (. (NullUtil.getInstance) "NULL_INT_ARRAY"))
  (set self.NO_OVER_PASSES_ARRAY_pRaceTrackData (java_new_array nil 0))
  (set self.overPassGeographicMapCellPositionArray_pRaceTrackData self.NO_OVER_PASSES_ARRAY_pRaceTrackData)
  (if (= self.id_pRaceTrackData nil)
    (do
      (set self.id_pRaceTrackData nil))))
(fn RaceTrackData._jinit [self id cellWidth cellHeight miniCellWidth miniCellHeight cellTypeIdToGeographicMapCellTypeArray mapArray]
  (RaceTrackData._init_fields self)
  (set self.id_pRaceTrackData id)
  (set self.cellWidth_pRaceTrackData cellWidth)
  (set self.cellHeight_pRaceTrackData cellHeight)
  (set self.miniCellWidth_pRaceTrackData miniCellWidth)
  (set self.miniCellHeight_pRaceTrackData miniCellHeight)
  (set self.mapArray_pRaceTrackData mapArray)
  (set self.cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData cellTypeIdToGeographicMapCellTypeArray)
  self)
(fn RaceTrackData.new [...]
  (var self (setmetatable {} RaceTrackData))
  (RaceTrackData._jinit self ...)
  self)
(fn RaceTrackData.setMapArray [self mapArray]
  (set self.mapArray_pRaceTrackData mapArray))
(fn RaceTrackData.getMapArray [self]
  self.mapArray_pRaceTrackData)
(fn RaceTrackData.setCellTypeIdToGeographicMapCellTypeArray [self cellTypeIdToGeographicMapCellTypeArray]
  (set self.cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData cellTypeIdToGeographicMapCellTypeArray))
(fn RaceTrackData.getCellTypeIdToGeographicMapCellTypeArray [self]
  self.cellTypeIdToGeographicMapCellTypeArray_pRaceTrackData)
(fn RaceTrackData.setCellWidth [self cellWidth]
  (set self.cellWidth_pRaceTrackData cellWidth))
(fn RaceTrackData.getCellWidth [self]
  self.cellWidth_pRaceTrackData)
(fn RaceTrackData.setCellHeight [self cellHeight]
  (set self.cellHeight_pRaceTrackData cellHeight))
(fn RaceTrackData.getCellHeight [self]
  self.cellHeight_pRaceTrackData)
(fn RaceTrackData.getOverPassGeographicMapCellPositionArray [self]
  self.overPassGeographicMapCellPositionArray_pRaceTrackData)
(fn RaceTrackData.setOverPassGeographicMapCellPositionArray [self overPassGeographicMapCellPositionArray]
  (set self.overPassGeographicMapCellPositionArray_pRaceTrackData overPassGeographicMapCellPositionArray))
(fn RaceTrackData.getTileSetImage [self]
  self.tileSetImage_pRaceTrackData)
(fn RaceTrackData.setTileSetImage [self tileSetImage]
  (set self.tileSetImage_pRaceTrackData tileSetImage))
(fn RaceTrackData.getMiniTileSetImage [self]
  self.miniTileSetImage_pRaceTrackData)
(fn RaceTrackData.setMiniTileSetImage [self miniTileSetImage]
  (set self.miniTileSetImage_pRaceTrackData miniTileSetImage))
(fn RaceTrackData.getMiniCellWidth [self]
  self.miniCellWidth_pRaceTrackData)
(fn RaceTrackData.setMiniCellWidth [self miniCellWidth]
  (set self.miniCellWidth_pRaceTrackData miniCellWidth))
(fn RaceTrackData.getMiniCellHeight [self]
  self.miniCellHeight_pRaceTrackData)
(fn RaceTrackData.setMiniCellHeight [self miniCellHeight]
  (set self.miniCellHeight_pRaceTrackData miniCellHeight))
(fn RaceTrackData.setId [self id]
  (set self.id_pRaceTrackData id))
(fn RaceTrackData.getId [self]
  self.id_pRaceTrackData)
RaceTrackData

