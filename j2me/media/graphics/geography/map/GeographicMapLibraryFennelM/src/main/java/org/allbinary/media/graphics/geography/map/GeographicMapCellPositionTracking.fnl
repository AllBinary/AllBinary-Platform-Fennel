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
(var AllBinaryGameCanvasInterface (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvasInterface"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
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
(set GeographicMapCellPositionTracking.__index GeographicMapCellPositionTracking)
(set GeographicMapCellPositionTracking.className "GeographicMapCellPositionTracking")
(set GeographicMapCellPositionTracking.javaClassName "org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking")
(fn GeographicMapCellPositionTracking._init_fields [self]
  (set self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (set self.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (set self.newGeographicMapCellPosition_pGeographicMapCellPositionTracking SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
  (set self.currentCellType_pGeographicMapCellPositionTracking GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE))
(fn GeographicMapCellPositionTracking._jinit [self]
  (GeographicMapCellPositionTracking._init_fields self)
  self)
(fn GeographicMapCellPositionTracking.new [...]
  (var self (setmetatable {} GeographicMapCellPositionTracking))
  (GeographicMapCellPositionTracking._jinit self ...)
  self)
(fn GeographicMapCellPositionTracking.getCurrentOverCellType [self geographicMap]
  (var geographicMapCellPosition self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking)
  (if (not (rawequal geographicMapCellPosition self.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking))
    (do
      (set self.currentCellType_pGeographicMapCellPositionTracking (geographicMap:getCellTypeAt geographicMapCellPosition))))
  self.currentCellType_pGeographicMapCellPositionTracking)
(fn GeographicMapCellPositionTracking.updateStart [self gameCanvasInterface layer]
  (var jf_ret_19 false)
  (var jf_val_19 nil)
  (if (not (rawequal gameCanvasInterface SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (do
      (var geographicMapCompositeInterface (gameCanvasInterface:getLayerManager))
      (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
      (set self.newGeographicMapCellPosition_pGeographicMapCellPositionTracking (geographicMapInterface:getCellPositionAtXY (- (band (+ (+ (layer:getXP) (layer:getHalfWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (+ (layer:getYP) (layer:getHalfHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
      (if (not (rawequal self.newGeographicMapCellPosition_pGeographicMapCellPositionTracking self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking))
        (do
          (set self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking self.newGeographicMapCellPosition_pGeographicMapCellPositionTracking)
          (set jf_ret_19 true) (set jf_val_19 true)))))
  (if jf_ret_19 jf_val_19
    (do
    false)))
(fn GeographicMapCellPositionTracking.updateEnd [self]
  (if (not (rawequal self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking self.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking))
    (do
      (set self.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking)
      true)
    (do
      false)))
(fn GeographicMapCellPositionTracking.getPreviousGeographicMapCellPosition [self]
  self.previousGeographicMapCellPosition_pGeographicMapCellPositionTracking)
(fn GeographicMapCellPositionTracking.getCurrentGeographicMapCellPosition [self]
  self.currentGeographicMapCellPosition_pGeographicMapCellPositionTracking)
GeographicMapCellPositionTracking

