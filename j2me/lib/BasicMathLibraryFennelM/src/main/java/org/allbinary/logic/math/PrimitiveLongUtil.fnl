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
(set PrimitiveLongUtil.__index PrimitiveLongUtil)
(set PrimitiveLongUtil.className "PrimitiveLongUtil")
(set PrimitiveLongUtil.javaClassName "org.allbinary.logic.math.PrimitiveLongUtil")
(fn PrimitiveLongUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.powerOfTen nil)
    (do
      (set self.powerOfTen 0)))
  (if (= self.maxValue nil)
    (do
      (set self.maxValue 0)))
  (if (= self.maxDigits nil)
    (do
      (set self.maxDigits 0)))
  (if (= self.charArray nil)
    (do
      (set self.charArray nil)))
  (if (= self.currentTotalDigits nil)
    (do
      (set self.currentTotalDigits 0)))
  (set self.primitiveLongSingleton (PrimitiveLongSingleton.getInstance)))
(fn PrimitiveLongUtil.createPowerOfTen [powerOfTen]
  (var primitiveLongUtil (PrimitiveLongUtil.new powerOfTen (. (NullUtil.getInstance) "NULL_OBJECT")))
  (if (not (rawequal (math.fmod powerOfTen 10) 0))
    (do
      (var logUtil (LogUtil.getInstance))
      (var commonStrings (CommonStrings.getInstance))
      (logUtil:put commonStrings.EXCEPTION primitiveLongUtil commonStrings.CONSTRUCTOR ((. (require "java.lang.Exception") "new") "Max must be power of 10"))))
  primitiveLongUtil)
(fn PrimitiveLongUtil._jinit [self powerOfTen unused]
  (PrimitiveLongUtil._init_fields self)
  (set self.maxDigits (: (MathUtil.getInstance) "getTotalDigits" powerOfTen))
  (set self.powerOfTen powerOfTen)
  (set self.maxValue (- (* powerOfTen 10) 1))
  (set self.charArray (java_new_array "\0" self.maxDigits))
  self)
(fn PrimitiveLongUtil.new [...]
  (var self (setmetatable {} PrimitiveLongUtil))
  (PrimitiveLongUtil._jinit self ...)
  self)
(fn PrimitiveLongUtil.getCharArray [self value]
  (if (< value 10)
    (do
      (self:setCurrentTotalDigits 1)
      (. self.primitiveLongSingleton.NUMBER_CHAR_ARRAYS (+ value 1)))
    (do
      (if (> value self.maxValue)
        (do
          (self:setCurrentTotalDigits 3)
          self.primitiveLongSingleton.UNK)
        (do
          (var index 0)
          (var div self.powerOfTen)
          (var lastValue 0)
          (while (>= div 1)
            (var digit (java_idiv (- value lastValue) div))
            (if (and (>= digit 0) (< digit 10))
              (do
                (if (and (rawequal digit 0) (rawequal index 0))
                  nil
                  (do
                    (tset self.charArray (+ ((fn []
      (var value index)
      (set index (+ value 1))
      value)) 1) (. self.primitiveLongSingleton.NUMBER_CHAR_ARRAY (+ digit 1)))))
                (set lastValue (+ lastValue (* digit div)))))
            (set div (java_idiv div 10)))
          (self:setCurrentTotalDigits index)
          self.charArray)))))
(fn PrimitiveLongUtil.setCurrentTotalDigits [self currentTotalDigits]
  (set self.currentTotalDigits currentTotalDigits))
(fn PrimitiveLongUtil.getCurrentTotalDigits [self]
  self.currentTotalDigits)
(fn PrimitiveLongUtil.getMaxDigits [self]
  self.maxDigits)
PrimitiveLongUtil

