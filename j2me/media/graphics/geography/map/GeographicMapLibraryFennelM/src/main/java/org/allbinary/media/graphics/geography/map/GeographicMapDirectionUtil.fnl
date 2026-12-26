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
(var GeographicMapDirectionUtil {})
(tset package.loaded "org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil" GeographicMapDirectionUtil)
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
(set GeographicMapDirectionUtil.__index GeographicMapDirectionUtil)
(set GeographicMapDirectionUtil.className "GeographicMapDirectionUtil")
(set GeographicMapDirectionUtil.javaClassName "org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil")
(fn GeographicMapDirectionUtil._init_fields [self]
  (set self.MESSAGE_pGeographicMapDirectionUtil "Cell Position should have been cached!!!")
  (set self.ERROR_pGeographicMapDirectionUtil "Error: ")
  (set self.EQUAL_pGeographicMapDirectionUtil " == "))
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
  (var jf_ret_24 false)
  (var jf_val_24 nil)
  (var fromColumn (fromGeographicMapCellPosition:getColumn))
  (var fromRow (fromGeographicMapCellPosition:getRow))
  (var goColumn (toGeographicMapCellPosition:getColumn))
  (var goRow (toGeographicMapCellPosition:getRow))
  (var directionFactory (DirectionFactory.getInstance))
  (if (rawequal (- (band (+ (- fromColumn 1) 0x80000000) 0xFFFFFFFF) 0x80000000) goColumn)
    (do
      (set jf_ret_24 true) (set jf_val_24 directionFactory.LEFT)) (rawequal (- (band (+ (+ fromColumn 1) 0x80000000) 0xFFFFFFFF) 0x80000000) goColumn)
    (do
      (set jf_ret_24 true) (set jf_val_24 directionFactory.RIGHT)) (rawequal (- (band (+ (- fromRow 1) 0x80000000) 0xFFFFFFFF) 0x80000000) goRow)
    (do
      (set jf_ret_24 true) (set jf_val_24 directionFactory.UP)) (rawequal (- (band (+ (+ fromRow 1) 0x80000000) 0xFFFFFFFF) 0x80000000) goRow)
    (do
      (set jf_ret_24 true) (set jf_val_24 directionFactory.DOWN)) (rawequal fromGeographicMapCellPosition toGeographicMapCellPosition)
    (do
      (set jf_ret_24 true) (set jf_val_24 directionFactory.NO_DIRECTION)) (and (rawequal fromRow goRow) (rawequal fromColumn goColumn))
    (do
      (error ((. (require "java.lang.Exception") "new") self.MESSAGE_pGeographicMapDirectionUtil) 0)))
  (if jf_ret_24 jf_val_24
    (do
    directionFactory.NOT_BORDERED_WITH)))
(fn GeographicMapDirectionUtil.getEightDirectionFromCellPositionToAdjacentCellPosition [self fromGeographicMapCellPosition toGeographicMapCellPosition]
  (var jf_ret_25 false)
  (var jf_val_25 nil)
  (var fromColumn (fromGeographicMapCellPosition:getColumn))
  (var fromRow (fromGeographicMapCellPosition:getRow))
  (var goColumn (toGeographicMapCellPosition:getColumn))
  (var goRow (toGeographicMapCellPosition:getRow))
  (var directionFactory (DirectionFactory.getInstance))
  (if (rawequal fromRow goRow)
    (do
      (if (rawequal (- (band (+ (- fromColumn 1) 0x80000000) 0xFFFFFFFF) 0x80000000) goColumn)
        (do
          (set jf_ret_25 true) (set jf_val_25 directionFactory.LEFT)) (rawequal (- (band (+ (+ fromColumn 1) 0x80000000) 0xFFFFFFFF) 0x80000000) goColumn)
        (do
          (set jf_ret_25 true) (set jf_val_25 directionFactory.RIGHT)))) (rawequal (- (band (+ (- fromRow 1) 0x80000000) 0xFFFFFFFF) 0x80000000) goRow)
    (do
      (if (rawequal fromColumn goColumn)
        (do
          (set jf_ret_25 true) (set jf_val_25 directionFactory.UP)))
      (when (not jf_ret_25)
        (if (rawequal (- (band (+ (- fromColumn 1) 0x80000000) 0xFFFFFFFF) 0x80000000) goColumn)
          (do
            (set jf_ret_25 true) (set jf_val_25 directionFactory.UP_LEFT)) (rawequal (- (band (+ (+ fromColumn 1) 0x80000000) 0xFFFFFFFF) 0x80000000) goColumn)
          (do
            (set jf_ret_25 true) (set jf_val_25 directionFactory.UP_RIGHT))))) (rawequal (- (band (+ (+ fromRow 1) 0x80000000) 0xFFFFFFFF) 0x80000000) goRow)
    (do
      (if (rawequal fromColumn goColumn)
        (do
          (set jf_ret_25 true) (set jf_val_25 directionFactory.DOWN)))
      (when (not jf_ret_25)
        (if (rawequal (- (band (+ (- fromColumn 1) 0x80000000) 0xFFFFFFFF) 0x80000000) goColumn)
          (do
            (set jf_ret_25 true) (set jf_val_25 directionFactory.DOWN_LEFT)) (rawequal (- (band (+ (+ fromColumn 1) 0x80000000) 0xFFFFFFFF) 0x80000000) goColumn)
          (do
            (set jf_ret_25 true) (set jf_val_25 directionFactory.DOWN_RIGHT))))) (rawequal fromGeographicMapCellPosition toGeographicMapCellPosition)
    (do
      (set jf_ret_25 true) (set jf_val_25 directionFactory.NO_DIRECTION)) (and (rawequal fromRow goRow) (rawequal fromColumn goColumn))
    (do
      (error ((. (require "java.lang.Exception") "new") self.MESSAGE_pGeographicMapDirectionUtil) 0)))
  (if jf_ret_25 jf_val_25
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
      (var string_ ((. (require "allbinary_java") "to_string") (: (: (stringMaker:append (CellPosition.toStringCellPosition fromGeographicMapCellPosition)) "append" " == ") "append" (CellPosition.toStringCellPosition toGeographicMapCellPosition))))
      (stringMaker:delete 0 (: stringMaker "length"))
      (error ((. (require "java.lang.Exception") "new") ((. (require "allbinary_java") "to_string") (: (stringMaker:append "Error: ") "append" string_))) 0)
      (values))))
(fn GeographicMapDirectionUtil.getEightDirectionFromCellPositionToCellPosition [self fromGeographicMapCellPosition toGeographicMapCellPosition]
  (var jf_ret_27 false)
  (var jf_val_27 nil)
  (var fromColumn (fromGeographicMapCellPosition:getColumn))
  (var fromRow (fromGeographicMapCellPosition:getRow))
  (var goColumn (toGeographicMapCellPosition:getColumn))
  (var goRow (toGeographicMapCellPosition:getRow))
  (var directionFactory (DirectionFactory.getInstance))
  (if (rawequal fromGeographicMapCellPosition toGeographicMapCellPosition)
    (do
      (set jf_ret_27 true) (set jf_val_27 directionFactory.NO_DIRECTION)) (rawequal fromRow goRow)
    (do
      (if (> fromColumn goColumn)
        (do
          (set jf_ret_27 true) (set jf_val_27 directionFactory.LEFT)) (< fromColumn goColumn)
        (do
          (set jf_ret_27 true) (set jf_val_27 directionFactory.RIGHT)))) (> fromRow goRow)
    (do
      (if (> fromColumn goColumn)
        (do
          (set jf_ret_27 true) (set jf_val_27 directionFactory.UP_LEFT)) (< fromColumn goColumn)
        (do
          (set jf_ret_27 true) (set jf_val_27 directionFactory.UP_RIGHT)) (rawequal fromColumn goColumn)
        (do
          (set jf_ret_27 true) (set jf_val_27 directionFactory.UP)))) (< fromRow goRow)
    (do
      (if (> fromColumn goColumn)
        (do
          (set jf_ret_27 true) (set jf_val_27 directionFactory.DOWN_LEFT)) (< fromColumn goColumn)
        (do
          (set jf_ret_27 true) (set jf_val_27 directionFactory.DOWN_RIGHT)) (rawequal fromColumn goColumn)
        (do
          (set jf_ret_27 true) (set jf_val_27 directionFactory.DOWN)))))
  (if jf_ret_27 jf_val_27
    (do
    (var stringBuffer (StringMaker.new))
    (stringBuffer:append self.ERROR_pGeographicMapDirectionUtil)
    (stringBuffer:append (CellPosition.toStringCellPosition fromGeographicMapCellPosition))
    (stringBuffer:append self.EQUAL_pGeographicMapDirectionUtil)
    (stringBuffer:append (CellPosition.toStringCellPosition toGeographicMapCellPosition))
    (error ((. (require "java.lang.Exception") "new") ((. (require "allbinary_java") "to_string") stringBuffer)) 0)
    (values))))
(set GeographicMapDirectionUtil.instance_f (GeographicMapDirectionUtil.new))
GeographicMapDirectionUtil

