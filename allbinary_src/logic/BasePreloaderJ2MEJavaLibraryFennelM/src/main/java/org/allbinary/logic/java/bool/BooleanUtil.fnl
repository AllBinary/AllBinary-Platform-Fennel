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
;; package org.allbinary.logic.java.bool
(var BooleanUtil {})
(tset package.loaded "org.allbinary.logic.java.bool.BooleanUtil" BooleanUtil)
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
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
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
(set BooleanUtil.__index BooleanUtil)
(set BooleanUtil.className "BooleanUtil")
(set BooleanUtil.javaClassName "org.allbinary.logic.java.bool.BooleanUtil")
(fn BooleanUtil._init_fields [self]
  (set self.tsUtil_pBooleanUtil (TsUtil.getInstance)))
(fn BooleanUtil.getInstance []
  BooleanUtil.instance_f)
(fn BooleanUtil._jinit [self]
  (BooleanUtil._init_fields self)
  self)
(fn BooleanUtil.new [...]
  (var self (setmetatable {} BooleanUtil))
  (BooleanUtil._jinit self ...)
  self)
(fn BooleanUtil.getFromString [self booleanString]
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (var booleanFactory (BooleanFactory.getInstance))
  (if (stringValidationUtil:isEmpty booleanString)
    (do
      false)
    (do
      (var booleanStringLowerCase (string.lower booleanString))
      (if (rawequal (self.tsUtil_pBooleanUtil:compareTo booleanStringLowerCase booleanFactory.TRUE_STRING) 0)
        (do
          true) (rawequal (self.tsUtil_pBooleanUtil:compareTo booleanStringLowerCase booleanFactory.FALSE_STRING) 0)
        (do
          false)
        (do
          (error ((. (require "java.lang.Exception") "new") "Invalid booleanString - Must be true or false") 0)
          (values))))))
(fn BooleanUtil.isStringBoolean [self booleanString]
  (var booleanFactory (BooleanFactory.getInstance))
  (var booleanStringLowerCase (string.lower booleanString))
  (if (or (rawequal (or (or (and (< booleanStringLowerCase booleanFactory.TRUE_STRING) (- 1)) (and (> booleanStringLowerCase booleanFactory.TRUE_STRING) 1)) 0) 0) (rawequal (or (or (and (< booleanStringLowerCase booleanFactory.FALSE_STRING) (- 1)) (and (> booleanStringLowerCase booleanFactory.FALSE_STRING) 1)) 0) 0))
    (do
      true)
    (do
      false)))
(fn BooleanUtil.toStringFromBooleanArray [self booleanArray]
  (var stringMaker (StringMaker.new))
  (var size (or booleanArray.n (length booleanArray)))
  (for [index 0 (- size 1)]
    (stringMaker:appendboolean (. booleanArray (+ index 1))))
  ((. (require "allbinary_java") "to_string") stringMaker))
(set BooleanUtil.instance_f (BooleanUtil.new))
BooleanUtil

