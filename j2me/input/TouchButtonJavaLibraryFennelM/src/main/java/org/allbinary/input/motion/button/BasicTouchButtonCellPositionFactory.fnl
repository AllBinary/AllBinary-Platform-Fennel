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
;; package org.allbinary.input.motion.button
(var BasicTouchButtonCellPositionFactory {})
(tset package.loaded "org.allbinary.input.motion.button.BasicTouchButtonCellPositionFactory" BasicTouchButtonCellPositionFactory)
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
(var CellPosition (java_lazy "org.allbinary.graphics.CellPosition"))
(var CellPositionFactory (java_lazy "org.allbinary.graphics.CellPositionFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var TouchButtonLocationHelper (java_lazy "org.allbinary.input.motion.button.TouchButtonLocationHelper"))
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
(set BasicTouchButtonCellPositionFactory.__index BasicTouchButtonCellPositionFactory)
(set BasicTouchButtonCellPositionFactory.className "BasicTouchButtonCellPositionFactory")
(set BasicTouchButtonCellPositionFactory.javaClassName "org.allbinary.input.motion.button.BasicTouchButtonCellPositionFactory")
(fn BasicTouchButtonCellPositionFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pBasicTouchButtonCellPositionFactory (CommonStrings.getInstance))
  (if (= self.TOP_RIGHT nil)
    (do
      (set self.TOP_RIGHT nil)))
  (if (= self.TOP_LEFT nil)
    (do
      (set self.TOP_LEFT nil)))
  (if (= self.SECOND_FROM_TOP_LEFT nil)
    (do
      (set self.SECOND_FROM_TOP_LEFT nil)))
  (if (= self.SECOND_FROM_TOP_RIGHT nil)
    (do
      (set self.SECOND_FROM_TOP_RIGHT nil)))
  (if (= self.TOP_SECOND_FROM_LEFT nil)
    (do
      (set self.TOP_SECOND_FROM_LEFT nil)))
  (if (= self.TOP_SECOND_FROM_RIGHT nil)
    (do
      (set self.TOP_SECOND_FROM_RIGHT nil)))
  (if (= self.BOTTOM_RIGHT nil)
    (do
      (set self.BOTTOM_RIGHT nil)))
  (if (= self.BOTTOM_SECOND_FROM_RIGHT nil)
    (do
      (set self.BOTTOM_SECOND_FROM_RIGHT nil)))
  (if (= self.SECOND_FROM_BOTTOM_RIGHT nil)
    (do
      (set self.SECOND_FROM_BOTTOM_RIGHT nil)))
  (if (= self.THIRD_FROM_BOTTOM_RIGHT nil)
    (do
      (set self.THIRD_FROM_BOTTOM_RIGHT nil)))
  (if (= self.FOURTH_FROM_BOTTOM_RIGHT nil)
    (do
      (set self.FOURTH_FROM_BOTTOM_RIGHT nil)))
  (if (= self.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT nil)
    (do
      (set self.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT nil)))
  (if (= self.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT nil)
    (do
      (set self.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT nil)))
  (if (= self.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT nil)
    (do
      (set self.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT nil)))
  (if (= self.BOTTOM_THIRD_FROM_RIGHT nil)
    (do
      (set self.BOTTOM_THIRD_FROM_RIGHT nil)))
  (if (= self.BOTTOM_FOURTH_FROM_RIGHT nil)
    (do
      (set self.BOTTOM_FOURTH_FROM_RIGHT nil)))
  (if (= self.BOTTOM_SECOND_FROM_LEFT nil)
    (do
      (set self.BOTTOM_SECOND_FROM_LEFT nil)))
  (if (= self.SECOND_FROM_BOTTOM_LEFT nil)
    (do
      (set self.SECOND_FROM_BOTTOM_LEFT nil)))
  (if (= self.THIRD_FROM_BOTTOM_LEFT nil)
    (do
      (set self.THIRD_FROM_BOTTOM_LEFT nil)))
  (if (= self.BOTTOM_LEFT nil)
    (do
      (set self.BOTTOM_LEFT nil)))
  (if (= self.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT nil)
    (do
      (set self.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT nil))))
(fn BasicTouchButtonCellPositionFactory._jinit [self]
  (BasicTouchButtonCellPositionFactory._init_fields self)
  (self.logUtil:putF self.commonStrings_pBasicTouchButtonCellPositionFactory.START self self.commonStrings_pBasicTouchButtonCellPositionFactory.CONSTRUCTOR)
  (var touchButtonLocationHelper (TouchButtonLocationHelper.new))
  (var cellPositionFactory (CellPositionFactory.getInstance))
  (cellPositionFactory:init (touchButtonLocationHelper:getTotalColumns) (touchButtonLocationHelper:getTotalRows))
  (set self.TOP_LEFT (cellPositionFactory:getInstanceColRow 0 0))
  (set self.TOP_RIGHT (cellPositionFactory:getInstanceColRow (- (band (+ (- (touchButtonLocationHelper:getTotalColumns) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 0))
  (set self.BOTTOM_LEFT (cellPositionFactory:getInstanceColRow 0 (- (band (+ (- (touchButtonLocationHelper:getTotalRows) 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set self.BOTTOM_RIGHT (cellPositionFactory:getInstanceColRow (- (band (+ (- (touchButtonLocationHelper:getTotalColumns) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (touchButtonLocationHelper:getTotalRows) 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set self.BOTTOM_SECOND_FROM_RIGHT (cellPositionFactory:getInstanceColRow (- (band (+ (- (touchButtonLocationHelper:getTotalColumns) 2) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (touchButtonLocationHelper:getTotalRows) 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set self.SECOND_FROM_BOTTOM_RIGHT (cellPositionFactory:getInstanceColRow (- (band (+ (- (touchButtonLocationHelper:getTotalColumns) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (touchButtonLocationHelper:getTotalRows) 2) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set self.SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT (cellPositionFactory:getInstanceColRow (- (band (+ (- (touchButtonLocationHelper:getTotalColumns) 2) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (touchButtonLocationHelper:getTotalRows) 2) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set self.BOTTOM_SECOND_FROM_LEFT (cellPositionFactory:getInstanceColRow 1 (- (band (+ (- (touchButtonLocationHelper:getTotalRows) 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set self.SECOND_FROM_BOTTOM_LEFT (cellPositionFactory:getInstanceColRow 0 (- (band (+ (- (touchButtonLocationHelper:getTotalRows) 2) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set self.SECOND_FROM_BOTTOM_SECOND_FROM_LEFT (cellPositionFactory:getInstanceColRow 1 (- (band (+ (- (touchButtonLocationHelper:getTotalRows) 2) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (if (> (touchButtonLocationHelper:getTotalRows) 2)
    (do
      (set self.SECOND_FROM_TOP_LEFT (cellPositionFactory:getInstanceColRow 0 1))
      (set self.SECOND_FROM_TOP_RIGHT (cellPositionFactory:getInstanceColRow (- (band (+ (- (touchButtonLocationHelper:getTotalColumns) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 1)))
    (do
      (set self.SECOND_FROM_TOP_LEFT cellPositionFactory.NONE)
      (set self.SECOND_FROM_TOP_RIGHT cellPositionFactory.NONE)))
  (if (>= (touchButtonLocationHelper:getTotalRows) 4)
    (do
      (set self.THIRD_FROM_BOTTOM_RIGHT (cellPositionFactory:getInstanceColRow (- (band (+ (- (touchButtonLocationHelper:getTotalColumns) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (touchButtonLocationHelper:getTotalRows) 3) 0x80000000) 0xFFFFFFFF) 0x80000000)))
      (set self.FOURTH_FROM_BOTTOM_RIGHT (cellPositionFactory:getInstanceColRow (- (band (+ (- (touchButtonLocationHelper:getTotalColumns) 1) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (touchButtonLocationHelper:getTotalRows) 4) 0x80000000) 0xFFFFFFFF) 0x80000000)))
      (set self.THIRD_FROM_BOTTOM_LEFT (cellPositionFactory:getInstanceColRow 0 (- (band (+ (- (touchButtonLocationHelper:getTotalRows) 3) 0x80000000) 0xFFFFFFFF) 0x80000000))))
    (do
      (set self.THIRD_FROM_BOTTOM_RIGHT cellPositionFactory.NONE)
      (set self.FOURTH_FROM_BOTTOM_RIGHT cellPositionFactory.NONE)
      (set self.THIRD_FROM_BOTTOM_LEFT cellPositionFactory.NONE)))
  (if (>= (touchButtonLocationHelper:getTotalColumns) 4)
    (do
      (set self.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT (cellPositionFactory:getInstanceColRow (- (band (+ (- (touchButtonLocationHelper:getTotalColumns) 3) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (touchButtonLocationHelper:getTotalRows) 2) 0x80000000) 0xFFFFFFFF) 0x80000000)))
      (set self.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT (cellPositionFactory:getInstanceColRow (- (band (+ (- (touchButtonLocationHelper:getTotalColumns) 4) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (touchButtonLocationHelper:getTotalRows) 2) 0x80000000) 0xFFFFFFFF) 0x80000000)))
      (set self.BOTTOM_THIRD_FROM_RIGHT (cellPositionFactory:getInstanceColRow (- (band (+ (- (touchButtonLocationHelper:getTotalColumns) 3) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (touchButtonLocationHelper:getTotalRows) 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
      (set self.BOTTOM_FOURTH_FROM_RIGHT (cellPositionFactory:getInstanceColRow (- (band (+ (- (touchButtonLocationHelper:getTotalColumns) 4) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (touchButtonLocationHelper:getTotalRows) 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
      (set self.TOP_SECOND_FROM_LEFT (cellPositionFactory:getInstanceColRow 1 0))
      (set self.TOP_SECOND_FROM_RIGHT (cellPositionFactory:getInstanceColRow (- (band (+ (- (touchButtonLocationHelper:getTotalColumns) 2) 0x80000000) 0xFFFFFFFF) 0x80000000) 0)))
    (do
      (set self.SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT cellPositionFactory.NONE)
      (set self.SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT cellPositionFactory.NONE)
      (set self.BOTTOM_THIRD_FROM_RIGHT cellPositionFactory.NONE)
      (set self.BOTTOM_FOURTH_FROM_RIGHT cellPositionFactory.NONE)
      (set self.TOP_SECOND_FROM_LEFT cellPositionFactory.NONE)
      (set self.TOP_SECOND_FROM_RIGHT cellPositionFactory.NONE)))
  self)
(fn BasicTouchButtonCellPositionFactory.new [...]
  (var self (setmetatable {} BasicTouchButtonCellPositionFactory))
  (BasicTouchButtonCellPositionFactory._jinit self ...)
  self)
BasicTouchButtonCellPositionFactory

