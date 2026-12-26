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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var SimpleGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory"))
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
  (var topRightGeographicMapCellPosition (geographicMapInterface:getCellPositionAtXYNoThrow (- (band (+ (+ (layerInterface:getXP) (layerInterface:getWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000) (layerInterface:getYP)))
  (var bottomLeftGeographicMapCellPosition (geographicMapInterface:getCellPositionAtXYNoThrow (layerInterface:getXP) (- (band (+ (+ (layerInterface:getYP) (layerInterface:getHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (var bottomRightGeographicMapCellPosition (geographicMapInterface:getCellPositionAtXYNoThrow (- (band (+ (+ (layerInterface:getXP) (layerInterface:getWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (layerInterface:getYP) (layerInterface:getHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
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
  (var topLeftGeographicMapCellPosition (geographicMapInterface:getCellPositionAtXYNoThrow (- (band (+ (+ (layerInterface:getXP) dx) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (layerInterface:getYP) dy) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (var topRightGeographicMapCellPosition (geographicMapInterface:getCellPositionAtXYNoThrow (- (band (+ (+ (+ (layerInterface:getXP) (layerInterface:getWidth)) dx) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (layerInterface:getYP) dy) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (var bottomLeftGeographicMapCellPosition (geographicMapInterface:getCellPositionAtXYNoThrow (- (band (+ (+ (layerInterface:getXP) dx) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (+ (layerInterface:getYP) (layerInterface:getHeight)) dy) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (var bottomRightGeographicMapCellPosition (geographicMapInterface:getCellPositionAtXYNoThrow (- (band (+ (+ (+ (layerInterface:getXP) (layerInterface:getWidth)) dx) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (+ (layerInterface:getYP) (layerInterface:getHeight)) dy) 0x80000000) 0xFFFFFFFF) 0x80000000)))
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

