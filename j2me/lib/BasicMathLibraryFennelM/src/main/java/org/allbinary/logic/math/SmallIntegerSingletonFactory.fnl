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
(var SmallIntegerSingletonFactory {})
(tset package.loaded "org.allbinary.logic.math.SmallIntegerSingletonFactory" SmallIntegerSingletonFactory)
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
(var AndroidUtil (java_lazy "org.allbinary.AndroidUtil"))
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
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
(set SmallIntegerSingletonFactory.__index SmallIntegerSingletonFactory)
(set SmallIntegerSingletonFactory.className "SmallIntegerSingletonFactory")
(set SmallIntegerSingletonFactory.javaClassName "org.allbinary.logic.math.SmallIntegerSingletonFactory")
(fn SmallIntegerSingletonFactory._init_fields [self]
  (set self.NEGATIVE_MAX 500)
  (set self.POSITIVE_MAX 0x2D1)
  (set self.INTEGER_ARRAY_pSmallIntegerSingletonFactory (java_new_array nil (- (band (+ (+ self.NEGATIVE_MAX self.POSITIVE_MAX) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set self.STRING_ARRAY_pSmallIntegerSingletonFactory (java_new_array nil (- (band (+ (+ self.NEGATIVE_MAX self.POSITIVE_MAX) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set self.MIN_pSmallIntegerSingletonFactory 0)
  (set self.lastMin_pSmallIntegerSingletonFactory 0)
  (set self.lastNegativeMin_pSmallIntegerSingletonFactory 0))
(fn SmallIntegerSingletonFactory.getInstance []
  SmallIntegerSingletonFactory.instance_f)
(fn SmallIntegerSingletonFactory.getMin [self]
  (var minAllowed (self:getMinAllowed))
  (if (<= self.MIN_pSmallIntegerSingletonFactory minAllowed)
    (do
      (if (J2MEUtil.isJ2ME)
        nil (AndroidUtil.isAndroid)
        (do
          (var logUtil (LogUtil.getInstance))
          (logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Android InputFactory was initialized before GameMidlet: ") "appendint" self.MIN_pSmallIntegerSingletonFactory)) self "getMin")
          (self:initWithRange 0x291 6))
        (do
          (var logUtil (LogUtil.getInstance))
          (logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: ") "appendint" self.MIN_pSmallIntegerSingletonFactory)) self "getMin")
          (self:initWithRange 0x2D0 6)))))
  (if (<= self.MIN_pSmallIntegerSingletonFactory minAllowed)
    (do
      (var logUtil (LogUtil.getInstance))
      (logUtil:put "This means you loaded the InputFactory before determining the platform input size requirements." self "getMin" ((. (require "java.lang.Exception") "new")))))
  self.MIN_pSmallIntegerSingletonFactory)
(fn SmallIntegerSingletonFactory.getMinAllowed [self]
  (if (J2MEUtil.isJ2ME)
    (do
      0)
    (do
      (if (AndroidUtil.isAndroid)
        (do
          0x101)
        (do
          23)))))
(fn SmallIntegerSingletonFactory.initWithRange [self value negativeValue]
  (for [index (- (band (+ (- value 1) 0x80000000) 0xFFFFFFFF) 0x80000000) self.lastMin_pSmallIntegerSingletonFactory (- 1)]
    (tset self.INTEGER_ARRAY_pSmallIntegerSingletonFactory (+ (+ index self.NEGATIVE_MAX) 1) index))
  (for [index (- (band (+ (- negativeValue 1) 0x80000000) 0xFFFFFFFF) 0x80000000) self.lastNegativeMin_pSmallIntegerSingletonFactory (- 1)]
    (tset self.INTEGER_ARRAY_pSmallIntegerSingletonFactory (+ index 1) (- (band (+ (- index) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (if (< self.lastMin_pSmallIntegerSingletonFactory value)
    (do
      (set self.lastMin_pSmallIntegerSingletonFactory value)
      (set self.MIN_pSmallIntegerSingletonFactory value)))
  (if (< self.lastNegativeMin_pSmallIntegerSingletonFactory negativeValue)
    (do
      (set self.lastNegativeMin_pSmallIntegerSingletonFactory negativeValue))))
(fn SmallIntegerSingletonFactory.init [self]
  (if (or (< self.lastMin_pSmallIntegerSingletonFactory self.POSITIVE_MAX) (< self.lastNegativeMin_pSmallIntegerSingletonFactory self.NEGATIVE_MAX))
    (do
      (for [index (- (band (+ (- self.POSITIVE_MAX 1) 0x80000000) 0xFFFFFFFF) 0x80000000) self.lastMin_pSmallIntegerSingletonFactory (- 1)]
        (tset self.INTEGER_ARRAY_pSmallIntegerSingletonFactory (+ (+ index self.NEGATIVE_MAX) 1) index))
      (for [index (- (band (+ (- self.NEGATIVE_MAX 1) 0x80000000) 0xFFFFFFFF) 0x80000000) self.lastNegativeMin_pSmallIntegerSingletonFactory (- 1)]
        (tset self.INTEGER_ARRAY_pSmallIntegerSingletonFactory (+ index 1) (- (band (+ (- index) 0x80000000) 0xFFFFFFFF) 0x80000000)))
      (set self.lastMin_pSmallIntegerSingletonFactory self.POSITIVE_MAX)
      (set self.MIN_pSmallIntegerSingletonFactory self.lastMin_pSmallIntegerSingletonFactory)
      (set self.lastNegativeMin_pSmallIntegerSingletonFactory self.NEGATIVE_MAX))))
(fn SmallIntegerSingletonFactory._jinit [self]
  (SmallIntegerSingletonFactory._init_fields self)
  (self:initWithRange 23 0)
  self)
(fn SmallIntegerSingletonFactory.new [...]
  (var self (setmetatable {} SmallIntegerSingletonFactory))
  (SmallIntegerSingletonFactory._jinit self ...)
  self)
(fn SmallIntegerSingletonFactory.getAt [self index]
  (. self.INTEGER_ARRAY_pSmallIntegerSingletonFactory (+ (+ index self.NEGATIVE_MAX) 1)))
(fn SmallIntegerSingletonFactory.getAtNoThrow [self index]
  (if (> (- (band (+ (+ index self.NEGATIVE_MAX) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (or self.INTEGER_ARRAY_pSmallIntegerSingletonFactory.n (length self.INTEGER_ARRAY_pSmallIntegerSingletonFactory)) 1))
    (do
      (. self.INTEGER_ARRAY_pSmallIntegerSingletonFactory (+ (+ (- 1) self.NEGATIVE_MAX) 1)))
    (do
      (. self.INTEGER_ARRAY_pSmallIntegerSingletonFactory (+ (+ index self.NEGATIVE_MAX) 1)))))
(fn SmallIntegerSingletonFactory.createInstance [self index]
  (var integer (self:getAt index))
  (if (rawequal integer nil)
    (do
      (set integer index)))
  integer)
(fn SmallIntegerSingletonFactory.getString [self index]
  (var i (- (band (+ (+ index self.NEGATIVE_MAX) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (rawequal (. self.STRING_ARRAY_pSmallIntegerSingletonFactory (+ i 1)) nil)
    (do
      (tset self.STRING_ARRAY_pSmallIntegerSingletonFactory (+ i 1) ((. (require "allbinary_java") "to_string") (. self.INTEGER_ARRAY_pSmallIntegerSingletonFactory (+ i 1))))))
  (. self.STRING_ARRAY_pSmallIntegerSingletonFactory (+ i 1)))
(set SmallIntegerSingletonFactory.instance_f (SmallIntegerSingletonFactory.new))
SmallIntegerSingletonFactory

