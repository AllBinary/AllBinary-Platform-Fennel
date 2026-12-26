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
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCellType (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellType"))
(var GeographicMapCellTypeFactory (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory"))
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
(set SimpleGeographicMap.__index SimpleGeographicMap)
(set SimpleGeographicMap.className "SimpleGeographicMap")
(set SimpleGeographicMap.javaClassName "org.allbinary.media.graphics.geography.map.SimpleGeographicMap")
(fn SimpleGeographicMap._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.id_pSimpleGeographicMap nil)
    (do
      (set self.id_pSimpleGeographicMap nil)))
  (if (= self.name_f_pSimpleGeographicMap nil)
    (do
      (set self.name_f_pSimpleGeographicMap nil)))
  (if (= self.cellTypeIdToGeographicMapCellType nil)
    (do
      (set self.cellTypeIdToGeographicMapCellType nil)))
  (if (= self.tiledLayer_pSimpleGeographicMap nil)
    (do
      (set self.tiledLayer_pSimpleGeographicMap nil)))
  (set self.foregroundBasicColor_pSimpleGeographicMap (. (BasicColorFactory.getInstance) "NULL_COLOR"))
  (set self.backgroundBasicColor_pSimpleGeographicMap (. (BasicColorFactory.getInstance) "NULL_COLOR"))
  (set self.geographicMapCellTypeFactory_pSimpleGeographicMap (GeographicMapCellTypeFactory.getInstance)))
(fn SimpleGeographicMap._jinit [self id name cellTypeIdToGeographicMapCellType tiledLayer foregroundBasicColor backgroundBasicColor]
  (SimpleGeographicMap._init_fields self)
  (set self.id_pSimpleGeographicMap id)
  (set self.name_f_pSimpleGeographicMap name)
  (set self.cellTypeIdToGeographicMapCellType cellTypeIdToGeographicMapCellType)
  (set self.tiledLayer_pSimpleGeographicMap tiledLayer)
  (self:setBackgroundBasicColor backgroundBasicColor)
  (self:setForegroundBasicColor foregroundBasicColor)
  self)
(fn SimpleGeographicMap.new [...]
  (var self (setmetatable {} SimpleGeographicMap))
  (SimpleGeographicMap._jinit self ...)
  self)
(fn SimpleGeographicMap.getId [self]
  self.id_pSimpleGeographicMap)
(fn SimpleGeographicMap.getName [self]
  self.name_f_pSimpleGeographicMap)
(fn SimpleGeographicMap.reset [self] nil)
(fn SimpleGeographicMap.getAllBinaryTiledLayer [self]
  self.tiledLayer_pSimpleGeographicMap)
(fn SimpleGeographicMap.getCellTypeAt [self cellPosition]
  (var i_column (cellPosition:getColumn))
  (var i_row (cellPosition:getRow))
  (var cellTypeId (self.tiledLayer_pSimpleGeographicMap:getCell i_column i_row))
  (if (< cellTypeId 0)
    (do
      (set cellTypeId (self.tiledLayer_pSimpleGeographicMap:getAnimatedTile cellTypeId))))
  (self.geographicMapCellTypeFactory_pSimpleGeographicMap:get (. self.cellTypeIdToGeographicMapCellType (+ cellTypeId 1))))
(fn SimpleGeographicMap.getCellTypeFromMapCellTypeInt [self cellTypeId]
  (. self.cellTypeIdToGeographicMapCellType (+ cellTypeId 1)))
(fn SimpleGeographicMap.getForegroundBasicColor [self]
  self.foregroundBasicColor_pSimpleGeographicMap)
(fn SimpleGeographicMap.setForegroundBasicColor [self foregroundBasicColor]
  (set self.foregroundBasicColor_pSimpleGeographicMap foregroundBasicColor))
(fn SimpleGeographicMap.getBackgroundBasicColor [self]
  self.backgroundBasicColor_pSimpleGeographicMap)
(fn SimpleGeographicMap.setBackgroundBasicColor [self backgroundBasicColor]
  (set self.backgroundBasicColor_pSimpleGeographicMap backgroundBasicColor))
SimpleGeographicMap

