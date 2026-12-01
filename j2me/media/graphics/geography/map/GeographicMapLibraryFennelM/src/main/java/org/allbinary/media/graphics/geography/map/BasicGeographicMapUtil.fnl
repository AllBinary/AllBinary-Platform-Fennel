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
(var BasicGeographicMapUtil {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil" BasicGeographicMapUtil)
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
(var Layer (java_lazy "org.allbinary.layer.Layer"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set BasicGeographicMapUtil.__index BasicGeographicMapUtil)
(set BasicGeographicMapUtil.className "BasicGeographicMapUtil")
(set BasicGeographicMapUtil.javaClassName "org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil")
(fn BasicGeographicMapUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn BasicGeographicMapUtil._jinit [self]
  (BasicGeographicMapUtil._init_fields self)
  self)
(fn BasicGeographicMapUtil.new []
  (BasicGeographicMapUtil._jinit (setmetatable {} BasicGeographicMapUtil)))
(fn BasicGeographicMapUtil.getInstance []
  BasicGeographicMapUtil.instance_f)
(fn BasicGeographicMapUtil.getBorderingRow [self direction oldGeographicMapCellPosition]
  (var LOCATION_CHANGE 1)
  (do
    (var switch_value direction)
    (if (= switch_value 0)
      (do
        (oldGeographicMapCellPosition:getRow)) (= switch_value 1)
      (do
        (oldGeographicMapCellPosition:getRow)) (= switch_value 2)
      (do
        (+ (oldGeographicMapCellPosition:getRow) LOCATION_CHANGE)) (= switch_value 3)
      (do
        (- (oldGeographicMapCellPosition:getRow) LOCATION_CHANGE))
      (do
        (error ((. (require "java.lang.Exception") "new") "Only Four Directions") 0)
        (values)))))
(fn BasicGeographicMapUtil.getBorderingColumn [self direction oldGeographicMapCellPosition]
  (var LOCATION_CHANGE 1)
  (do
    (var switch_value direction)
    (if (= switch_value 0)
      (do
        (- (oldGeographicMapCellPosition:getColumn) LOCATION_CHANGE)) (= switch_value 1)
      (do
        (+ (oldGeographicMapCellPosition:getColumn) LOCATION_CHANGE)) (= switch_value 2)
      (do
        (oldGeographicMapCellPosition:getColumn)) (= switch_value 3)
      (do
        (oldGeographicMapCellPosition:getColumn))
      (do
        (error ((. (require "java.lang.Exception") "new") "Only Four Directions") 0)
        (values)))))
(fn BasicGeographicMapUtil.isSameCellPosition [self fromGeographicMapCellPosition toGeographicMapCellPosition]
  (var fromColumn (fromGeographicMapCellPosition:getColumn))
  (var fromRow (fromGeographicMapCellPosition:getRow))
  (var goColumn (toGeographicMapCellPosition:getColumn))
  (var goRow (toGeographicMapCellPosition:getRow))
  (if (and (rawequal fromColumn goColumn) (rawequal fromRow goRow))
    (do
      true)
    (do
      false)))
(fn BasicGeographicMapUtil.createAllBinaryTiledLayerArray [self geographicMapInterfaceArray]
  (var tiledLayerArray (java_new_array nil (or geographicMapInterfaceArray.n (length geographicMapInterfaceArray))))
  (self:getAllBinaryTiledLayerArray geographicMapInterfaceArray tiledLayerArray 0))
(fn BasicGeographicMapUtil.getAllBinaryTiledLayerArray [self geographicMapInterfaceArray tiledLayerArray startIndex]
  (var geographicMapInterface nil)
  (var size (or geographicMapInterfaceArray.n (length geographicMapInterfaceArray)))
  (var count 0)
  (do
    (var index (+ size startIndex))
    (while (>= ((fn []
      (set index (- index 1))
      index)) startIndex)
      (set geographicMapInterface (. geographicMapInterfaceArray (+ index 1)))
      (tset tiledLayerArray (+ ((fn []
      (var value count)
      (set count (+ value 1))
      value)) 1) (geographicMapInterface:getAllBinaryTiledLayer))))
  tiledLayerArray)
(fn BasicGeographicMapUtil.move [self geographicMapInterfaceArray dx dy]
  (var geographicMapInterface nil)
  (var size (or geographicMapInterfaceArray.n (length geographicMapInterfaceArray)))
  (do
    (var index size)
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (set geographicMapInterface (. geographicMapInterfaceArray (+ index 1)))
      (: (geographicMapInterface:getAllBinaryTiledLayer) "moveDXY" dx dy))))
(fn BasicGeographicMapUtil.setPosition [self geographicMapInterfaceArray x y]
  (var geographicMapInterface nil)
  (var size (or geographicMapInterfaceArray.n (length geographicMapInterfaceArray)))
  (do
    (var index size)
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (set geographicMapInterface (. geographicMapInterfaceArray (+ index 1)))
      (: (geographicMapInterface:getAllBinaryTiledLayer) "setPosition" x y (: (geographicMapInterface:getAllBinaryTiledLayer) "getZP")))))
(set BasicGeographicMapUtil.instance_f (BasicGeographicMapUtil.new))
BasicGeographicMapUtil

