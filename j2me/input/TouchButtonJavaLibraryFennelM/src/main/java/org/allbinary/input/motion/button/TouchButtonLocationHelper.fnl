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
(var TouchButtonLocationHelper {})
(tset package.loaded "org.allbinary.input.motion.button.TouchButtonLocationHelper" TouchButtonLocationHelper)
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
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonButtons (java_lazy "org.allbinary.input.motion.button.CommonButtons"))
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
(fn java_round_i [value]
  (var value value)
  (set value (+ value 0.5))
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
              (bor (// value 1) 0))))))))
(fn java_round_l [value]
  (var value value)
  (set value (+ value 0.5))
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
              (bor (// value 1) 0))))))))
(set TouchButtonLocationHelper.__index TouchButtonLocationHelper)
(set TouchButtonLocationHelper.className "TouchButtonLocationHelper")
(set TouchButtonLocationHelper.javaClassName "org.allbinary.input.motion.button.TouchButtonLocationHelper")
(fn TouchButtonLocationHelper._init_fields [self]
  (if (= self.totalColumns_pTouchButtonLocationHelper nil)
    (do
      (set self.totalColumns_pTouchButtonLocationHelper 0)))
  (if (= self.totalRows_pTouchButtonLocationHelper nil)
    (do
      (set self.totalRows_pTouchButtonLocationHelper 0)))
  (if (= self.columnsRemainder_pTouchButtonLocationHelper nil)
    (do
      (set self.columnsRemainder_pTouchButtonLocationHelper 0)))
  (if (= self.rowsRemainder_pTouchButtonLocationHelper nil)
    (do
      (set self.rowsRemainder_pTouchButtonLocationHelper 0)))
  (if (= self.columnsRemainderHalf_pTouchButtonLocationHelper nil)
    (do
      (set self.columnsRemainderHalf_pTouchButtonLocationHelper 0)))
  (if (= self.rowsRemainderHalf_pTouchButtonLocationHelper nil)
    (do
      (set self.rowsRemainderHalf_pTouchButtonLocationHelper 0))))
(fn TouchButtonLocationHelper._jinit [self]
  (TouchButtonLocationHelper._init_fields self)
  (var buttonSize (. (CommonButtons.getInstance) "STANDARD_BUTTON_SIZE"))
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (set self.totalColumns_pTouchButtonLocationHelper (java_round_i (/ (+ (displayInfo:getLastWidth) 0.0) (+ buttonSize 0.0))))
  (set self.totalRows_pTouchButtonLocationHelper (java_round_i (/ (+ (displayInfo:getLastHeight) 0.0) (+ buttonSize 0.0))))
  (set self.columnsRemainder_pTouchButtonLocationHelper (java_irem (displayInfo:getLastWidth) buttonSize))
  (set self.columnsRemainderHalf_pTouchButtonLocationHelper (// self.columnsRemainder_pTouchButtonLocationHelper (lshift 1 (band 1 31))))
  (set self.rowsRemainder_pTouchButtonLocationHelper (java_irem (displayInfo:getLastHeight) buttonSize))
  (set self.rowsRemainderHalf_pTouchButtonLocationHelper (// self.rowsRemainder_pTouchButtonLocationHelper (lshift 1 (band 1 31))))
  self)
(fn TouchButtonLocationHelper.new [...]
  (var self (setmetatable {} TouchButtonLocationHelper))
  (TouchButtonLocationHelper._jinit self ...)
  self)
(fn TouchButtonLocationHelper.getTotalColumns [self]
  self.totalColumns_pTouchButtonLocationHelper)
(fn TouchButtonLocationHelper.getTotalRows [self]
  self.totalRows_pTouchButtonLocationHelper)
(fn TouchButtonLocationHelper.getColumnsRemainder [self]
  self.columnsRemainder_pTouchButtonLocationHelper)
(fn TouchButtonLocationHelper.getRowsRemainder [self]
  self.rowsRemainder_pTouchButtonLocationHelper)
(fn TouchButtonLocationHelper.getColumnsRemainderHalf [self]
  self.columnsRemainderHalf_pTouchButtonLocationHelper)
(fn TouchButtonLocationHelper.getRowsRemainderHalf [self]
  self.rowsRemainderHalf_pTouchButtonLocationHelper)
(fn TouchButtonLocationHelper.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "totalColumns: ")
  (stringBuffer:appendint self.totalColumns_pTouchButtonLocationHelper)
  (stringBuffer:append " totalRows: ")
  (stringBuffer:appendint self.totalRows_pTouchButtonLocationHelper)
  (stringBuffer:append " columnsRemainder: ")
  (stringBuffer:appendint self.columnsRemainder_pTouchButtonLocationHelper)
  (stringBuffer:append " rowsRemainder: ")
  (stringBuffer:appendint self.rowsRemainder_pTouchButtonLocationHelper)
  (stringBuffer:append " columnsRemainderHalf: ")
  (stringBuffer:appendint self.columnsRemainderHalf_pTouchButtonLocationHelper)
  (stringBuffer:append " rowsRemainderHalf: ")
  (stringBuffer:appendint self.rowsRemainderHalf_pTouchButtonLocationHelper)
  ((. (require "allbinary_java") "to_string") stringBuffer))
(do
  (set TouchButtonLocationHelper.__tostring (fn [self]
      (self:toString))))
TouchButtonLocationHelper

