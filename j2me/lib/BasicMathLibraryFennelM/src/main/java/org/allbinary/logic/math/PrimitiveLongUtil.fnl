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
;; package org.allbinary.logic.math
(var PrimitiveLongUtil {})
(tset package.loaded "org.allbinary.logic.math.PrimitiveLongUtil" PrimitiveLongUtil)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var MathUtil (java_lazy "org.allbinary.logic.math.MathUtil"))
(var PrimitiveLongSingleton (java_lazy "org.allbinary.logic.math.PrimitiveLongSingleton"))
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
(set PrimitiveLongUtil.__index PrimitiveLongUtil)
(set PrimitiveLongUtil.className "PrimitiveLongUtil")
(set PrimitiveLongUtil.javaClassName "org.allbinary.logic.math.PrimitiveLongUtil")
(fn PrimitiveLongUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.powerOfTen_pPrimitiveLongUtil nil)
    (do
      (set self.powerOfTen_pPrimitiveLongUtil 0)))
  (if (= self.maxValue_pPrimitiveLongUtil nil)
    (do
      (set self.maxValue_pPrimitiveLongUtil 0)))
  (if (= self.maxDigits_pPrimitiveLongUtil nil)
    (do
      (set self.maxDigits_pPrimitiveLongUtil 0)))
  (if (= self.charArray_pPrimitiveLongUtil nil)
    (do
      (set self.charArray_pPrimitiveLongUtil nil)))
  (if (= self.currentTotalDigits_pPrimitiveLongUtil nil)
    (do
      (set self.currentTotalDigits_pPrimitiveLongUtil 0)))
  (set self.primitiveLongSingleton_pPrimitiveLongUtil (PrimitiveLongSingleton.getInstance)))
(fn PrimitiveLongUtil.createPowerOfTen [powerOfTen]
  (var primitiveLongUtil (PrimitiveLongUtil.new powerOfTen (. (NullUtil.getInstance) "NULL_OBJECT")))
  (if (not (rawequal (java_fmod powerOfTen 10) 0))
    (do
      (var logUtil (LogUtil.getInstance))
      (var commonStrings (CommonStrings.getInstance))
      (logUtil:put commonStrings.EXCEPTION primitiveLongUtil commonStrings.CONSTRUCTOR ((. (require "java.lang.Exception") "new") "Max must be power of 10"))))
  primitiveLongUtil)
(fn PrimitiveLongUtil._jinit [self powerOfTen unused]
  (PrimitiveLongUtil._init_fields self)
  (set self.maxDigits_pPrimitiveLongUtil (: (MathUtil.getInstance) "getTotalDigits" powerOfTen))
  (set self.powerOfTen_pPrimitiveLongUtil powerOfTen)
  (set self.maxValue_pPrimitiveLongUtil (- (band (+ (- (* powerOfTen 10) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.charArray_pPrimitiveLongUtil (java_new_array "\0" self.maxDigits_pPrimitiveLongUtil))
  self)
(fn PrimitiveLongUtil.new [...]
  (var self (setmetatable {} PrimitiveLongUtil))
  (PrimitiveLongUtil._jinit self ...)
  self)
(fn PrimitiveLongUtil.getCharArray [self value]
  (if (< value 10)
    (do
      (self:setCurrentTotalDigits 1)
      (. self.primitiveLongSingleton_pPrimitiveLongUtil.NUMBER_CHAR_ARRAYS (+ value 1)))
    (do
      (if (> value self.maxValue_pPrimitiveLongUtil)
        (do
          (self:setCurrentTotalDigits 3)
          self.primitiveLongSingleton_pPrimitiveLongUtil.UNK)
        (do
          (var index 0)
          (var div self.powerOfTen_pPrimitiveLongUtil)
          (var lastValue 0)
          (while (>= div 1)
            (var digit (java_idiv (- (band (+ (- value lastValue) 0x80000000) 0xFFFFFFFF) 0x80000000) div))
            (if (and (>= digit 0) (< digit 10))
              (do
                (if (and (rawequal digit 0) (rawequal index 0))
                  nil
                  (do
                    (do
                      (var (java_a java_i) (values self.charArray_pPrimitiveLongUtil ((fn []
      (var java_v index)
      (set index (- (band (+ (+ java_v 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      java_v))))
                      (tset java_a (+ java_i 1) (. self.primitiveLongSingleton_pPrimitiveLongUtil.NUMBER_CHAR_ARRAY (+ digit 1))))))
                (set lastValue (- (band (+ (+ lastValue (* digit div)) 0x80000000) 0xFFFFFFFF) 0x80000000))))
            (set div (java_idiv div 10)))
          (self:setCurrentTotalDigits index)
          self.charArray_pPrimitiveLongUtil)))))
(fn PrimitiveLongUtil.setCurrentTotalDigits [self currentTotalDigits]
  (set self.currentTotalDigits_pPrimitiveLongUtil currentTotalDigits))
(fn PrimitiveLongUtil.getCurrentTotalDigits [self]
  self.currentTotalDigits_pPrimitiveLongUtil)
(fn PrimitiveLongUtil.getMaxDigits [self]
  self.maxDigits_pPrimitiveLongUtil)
PrimitiveLongUtil

