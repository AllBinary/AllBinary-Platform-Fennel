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
    (var jf_go_switch_N65849 false)
    (var switch_value direction)
    (if (= switch_value 0)
      (do
        (oldGeographicMapCellPosition:getRow)) (= switch_value 1)
      (do
        (oldGeographicMapCellPosition:getRow)) (= switch_value 2)
      (do
        (- (band (+ (+ (oldGeographicMapCellPosition:getRow) LOCATION_CHANGE) 0x80000000) 0xFFFFFFFF) 0x80000000)) (= switch_value 3)
      (do
        (- (band (+ (- (oldGeographicMapCellPosition:getRow) LOCATION_CHANGE) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (do
        (error ((. (require "java.lang.Exception") "new") "Only Four Directions") 0)
        (values)))))
(fn BasicGeographicMapUtil.getBorderingColumn [self direction oldGeographicMapCellPosition]
  (var LOCATION_CHANGE 1)
  (do
    (var jf_go_switch_N66184 false)
    (var switch_value direction)
    (if (= switch_value 0)
      (do
        (- (band (+ (- (oldGeographicMapCellPosition:getColumn) LOCATION_CHANGE) 0x80000000) 0xFFFFFFFF) 0x80000000)) (= switch_value 1)
      (do
        (- (band (+ (+ (oldGeographicMapCellPosition:getColumn) LOCATION_CHANGE) 0x80000000) 0xFFFFFFFF) 0x80000000)) (= switch_value 2)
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
    (var index (- (band (+ (+ size startIndex) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) startIndex)
      (set geographicMapInterface (. geographicMapInterfaceArray (+ index 1)))
      (do
        (var (java_a java_i) (values tiledLayerArray ((fn []
      (var java_v count)
      (set count (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
        (tset java_a (+ java_i 1) (geographicMapInterface:getAllBinaryTiledLayer)))))
  tiledLayerArray)
(fn BasicGeographicMapUtil.move [self geographicMapInterfaceArray dx dy]
  (var geographicMapInterface nil)
  (var size (or geographicMapInterfaceArray.n (length geographicMapInterfaceArray)))
  (do
    (var index size)
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
      (set geographicMapInterface (. geographicMapInterfaceArray (+ index 1)))
      (: (geographicMapInterface:getAllBinaryTiledLayer) "moveDXY" dx dy))))
(fn BasicGeographicMapUtil.setPosition [self geographicMapInterfaceArray x y]
  (var geographicMapInterface nil)
  (var size (or geographicMapInterfaceArray.n (length geographicMapInterfaceArray)))
  (do
    (var index size)
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
      (set geographicMapInterface (. geographicMapInterfaceArray (+ index 1)))
      (: (geographicMapInterface:getAllBinaryTiledLayer) "setPosition" x y (: (geographicMapInterface:getAllBinaryTiledLayer) "getZP")))))
(set BasicGeographicMapUtil.instance_f (BasicGeographicMapUtil.new))
BasicGeographicMapUtil

