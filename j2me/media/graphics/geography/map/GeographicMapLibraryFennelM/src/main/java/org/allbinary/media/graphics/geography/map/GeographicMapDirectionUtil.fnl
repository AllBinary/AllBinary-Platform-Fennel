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
(var GeographicMapDirectionUtil {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil" GeographicMapDirectionUtil)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var Direction (java_lazy "org.allbinary.direction.Direction"))
(var DirectionFactory (java_lazy "org.allbinary.direction.DirectionFactory"))
(var CellPosition (java_lazy "org.allbinary.graphics.CellPosition"))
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
(set GeographicMapDirectionUtil.__index GeographicMapDirectionUtil)
(set GeographicMapDirectionUtil.className "GeographicMapDirectionUtil")
(set GeographicMapDirectionUtil.javaClassName "org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil")
(fn GeographicMapDirectionUtil._init_fields [self]
  (set self.MESSAGE "Cell Position should have been cached!!!")
  (set self.ERROR "Error: ")
  (set self.EQUAL " == "))
(fn GeographicMapDirectionUtil.getInstance []
  GeographicMapDirectionUtil.instance_f)
(fn GeographicMapDirectionUtil._jinit [self]
  (GeographicMapDirectionUtil._init_fields self)
  self)
(fn GeographicMapDirectionUtil.new [...]
  (var self (setmetatable {} GeographicMapDirectionUtil))
  (GeographicMapDirectionUtil._jinit self ...)
  self)
(fn GeographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition [self fromGeographicMapCellPosition toGeographicMapCellPosition]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var fromColumn (fromGeographicMapCellPosition:getColumn))
  (var fromRow (fromGeographicMapCellPosition:getRow))
  (var goColumn (toGeographicMapCellPosition:getColumn))
  (var goRow (toGeographicMapCellPosition:getRow))
  (var directionFactory (DirectionFactory.getInstance))
  (if (rawequal (- fromColumn 1) goColumn)
    (do
      (set jf_ret_17 true) (set jf_val_17 directionFactory.LEFT)) (rawequal (+ fromColumn 1) goColumn)
    (do
      (set jf_ret_17 true) (set jf_val_17 directionFactory.RIGHT)) (rawequal (- fromRow 1) goRow)
    (do
      (set jf_ret_17 true) (set jf_val_17 directionFactory.UP)) (rawequal (+ fromRow 1) goRow)
    (do
      (set jf_ret_17 true) (set jf_val_17 directionFactory.DOWN)) (rawequal fromGeographicMapCellPosition toGeographicMapCellPosition)
    (do
      (set jf_ret_17 true) (set jf_val_17 directionFactory.NO_DIRECTION)) (and (rawequal fromRow goRow) (rawequal fromColumn goColumn))
    (do
      (error ((. (require "java.lang.Exception") "new") self.MESSAGE) 0)))
  (if jf_ret_17 jf_val_17
    (do
    directionFactory.NOT_BORDERED_WITH)))
(fn GeographicMapDirectionUtil.getEightDirectionFromCellPositionToAdjacentCellPosition [self fromGeographicMapCellPosition toGeographicMapCellPosition]
  (var jf_ret_18 false)
  (var jf_val_18 nil)
  (var fromColumn (fromGeographicMapCellPosition:getColumn))
  (var fromRow (fromGeographicMapCellPosition:getRow))
  (var goColumn (toGeographicMapCellPosition:getColumn))
  (var goRow (toGeographicMapCellPosition:getRow))
  (var directionFactory (DirectionFactory.getInstance))
  (if (rawequal fromRow goRow)
    (do
      (if (rawequal (- fromColumn 1) goColumn)
        (do
          (set jf_ret_18 true) (set jf_val_18 directionFactory.LEFT)) (rawequal (+ fromColumn 1) goColumn)
        (do
          (set jf_ret_18 true) (set jf_val_18 directionFactory.RIGHT)))) (rawequal (- fromRow 1) goRow)
    (do
      (if (rawequal fromColumn goColumn)
        (do
          (set jf_ret_18 true) (set jf_val_18 directionFactory.UP)))
      (when (not jf_ret_18)
        (if (rawequal (- fromColumn 1) goColumn)
          (do
            (set jf_ret_18 true) (set jf_val_18 directionFactory.UP_LEFT)) (rawequal (+ fromColumn 1) goColumn)
          (do
            (set jf_ret_18 true) (set jf_val_18 directionFactory.UP_RIGHT))))) (rawequal (+ fromRow 1) goRow)
    (do
      (if (rawequal fromColumn goColumn)
        (do
          (set jf_ret_18 true) (set jf_val_18 directionFactory.DOWN)))
      (when (not jf_ret_18)
        (if (rawequal (- fromColumn 1) goColumn)
          (do
            (set jf_ret_18 true) (set jf_val_18 directionFactory.DOWN_LEFT)) (rawequal (+ fromColumn 1) goColumn)
          (do
            (set jf_ret_18 true) (set jf_val_18 directionFactory.DOWN_RIGHT))))) (rawequal fromGeographicMapCellPosition toGeographicMapCellPosition)
    (do
      (set jf_ret_18 true) (set jf_val_18 directionFactory.NO_DIRECTION)) (and (rawequal fromRow goRow) (rawequal fromColumn goColumn))
    (do
      (error ((. (require "java.lang.Exception") "new") self.MESSAGE) 0)))
  (if jf_ret_18 jf_val_18
    (do
    directionFactory.NOT_BORDERED_WITH)))
(fn GeographicMapDirectionUtil.getDirectionFromCellPositionToCellPosition [self fromGeographicMapCellPosition toGeographicMapCellPosition]
  (var fromColumn (fromGeographicMapCellPosition:getColumn))
  (var fromRow (fromGeographicMapCellPosition:getRow))
  (var goColumn (toGeographicMapCellPosition:getColumn))
  (var goRow (toGeographicMapCellPosition:getRow))
  (var directionFactory (DirectionFactory.getInstance))
  (if (> fromColumn goColumn)
    (do
      directionFactory.LEFT) (< fromColumn goColumn)
    (do
      directionFactory.RIGHT) (> fromRow goRow)
    (do
      directionFactory.UP) (< fromRow goRow)
    (do
      directionFactory.DOWN)
    (do
      (var stringMaker (StringMaker.new))
      (var string_ (tostring (: (: (stringMaker:append (CellPosition.toStringCellPosition fromGeographicMapCellPosition)) "append" " == ") "append" (CellPosition.toStringCellPosition toGeographicMapCellPosition))))
      (stringMaker:delete 0 (: stringMaker "length"))
      (error ((. (require "java.lang.Exception") "new") (tostring (: (stringMaker:append "Error: ") "append" string_))) 0)
      (values))))
(fn GeographicMapDirectionUtil.getEightDirectionFromCellPositionToCellPosition [self fromGeographicMapCellPosition toGeographicMapCellPosition]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var fromColumn (fromGeographicMapCellPosition:getColumn))
  (var fromRow (fromGeographicMapCellPosition:getRow))
  (var goColumn (toGeographicMapCellPosition:getColumn))
  (var goRow (toGeographicMapCellPosition:getRow))
  (var directionFactory (DirectionFactory.getInstance))
  (if (rawequal fromGeographicMapCellPosition toGeographicMapCellPosition)
    (do
      (set jf_ret_20 true) (set jf_val_20 directionFactory.NO_DIRECTION)) (rawequal fromRow goRow)
    (do
      (if (> fromColumn goColumn)
        (do
          (set jf_ret_20 true) (set jf_val_20 directionFactory.LEFT)) (< fromColumn goColumn)
        (do
          (set jf_ret_20 true) (set jf_val_20 directionFactory.RIGHT)))) (> fromRow goRow)
    (do
      (if (> fromColumn goColumn)
        (do
          (set jf_ret_20 true) (set jf_val_20 directionFactory.UP_LEFT)) (< fromColumn goColumn)
        (do
          (set jf_ret_20 true) (set jf_val_20 directionFactory.UP_RIGHT)) (rawequal fromColumn goColumn)
        (do
          (set jf_ret_20 true) (set jf_val_20 directionFactory.UP)))) (< fromRow goRow)
    (do
      (if (> fromColumn goColumn)
        (do
          (set jf_ret_20 true) (set jf_val_20 directionFactory.DOWN_LEFT)) (< fromColumn goColumn)
        (do
          (set jf_ret_20 true) (set jf_val_20 directionFactory.DOWN_RIGHT)) (rawequal fromColumn goColumn)
        (do
          (set jf_ret_20 true) (set jf_val_20 directionFactory.DOWN)))))
  (if jf_ret_20 jf_val_20
    (do
    (var stringBuffer (StringMaker.new))
    (stringBuffer:append self.ERROR)
    (stringBuffer:append (CellPosition.toStringCellPosition fromGeographicMapCellPosition))
    (stringBuffer:append self.EQUAL)
    (stringBuffer:append (CellPosition.toStringCellPosition toGeographicMapCellPosition))
    (error ((. (require "java.lang.Exception") "new") (tostring stringBuffer)) 0)
    (values))))
(set GeographicMapDirectionUtil.instance_f (GeographicMapDirectionUtil.new))
GeographicMapDirectionUtil

