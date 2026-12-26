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
;; package org.allbinary.logic.string
(var StringValidationUtil {})
(tset package.loaded "org.allbinary.logic.string.StringValidationUtil" StringValidationUtil)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set StringValidationUtil.__index StringValidationUtil)
(set StringValidationUtil.className "StringValidationUtil")
(set StringValidationUtil.javaClassName "org.allbinary.logic.string.StringValidationUtil")
(fn StringValidationUtil._init_fields [self]
  (set self.stringUtil_pStringValidationUtil (StringUtil.getInstance))
  (set self.tsUtil_pStringValidationUtil (TsUtil.getInstance)))
(fn StringValidationUtil.getInstance []
  StringValidationUtil.instance_f)
(fn StringValidationUtil._jinit [self]
  (StringValidationUtil._init_fields self)
  self)
(fn StringValidationUtil.new [...]
  (var self (setmetatable {} StringValidationUtil))
  (StringValidationUtil._jinit self ...)
  self)
(fn StringValidationUtil.containsSpaces [self value]
  (if (>= (- (or (string.find value " " 1 true) 0) 1) 0)
    (do
      true)
    (do
      false)))
(fn StringValidationUtil.isNumber [self value]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var numberOfDecimalPoints 0)
  (for [index 0 (- (length value) 1) &until jf_ret_20]
    (var digit (string.sub value (+ index 1) (+ index 1)))
    (if (and (not (pick-values 1 (self:isNumberFromChar digit))) (not (rawequal digit ".")))
      (do
        (set jf_ret_20 true) (set jf_val_20 false)))
    (when (not jf_ret_20)
      (if (rawequal digit ".")
        (do
          (set numberOfDecimalPoints (- (band (+ (+ numberOfDecimalPoints 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
          (if (> numberOfDecimalPoints 1)
            (do
              (set jf_ret_20 true) (set jf_val_20 false)))))))
  (if jf_ret_20 jf_val_20
    (do
    true)))
(fn StringValidationUtil.isNumberFromChar [self digit]
  (if (and (and (and (and (and (and (and (and (and (not (rawequal digit "0")) (not (rawequal digit "1"))) (not (rawequal digit "2"))) (not (rawequal digit "3"))) (not (rawequal digit "4"))) (not (rawequal digit "5"))) (not (rawequal digit "6"))) (not (rawequal digit "7"))) (not (rawequal digit "8"))) (not (rawequal digit "9")))
    (do
      false)
    (do
      true)))
(fn StringValidationUtil.isValidRequired [self value min max]
  (if (or (< (length value) min) (> (length value) max))
    (do
      false)
    (do
      true)))
(fn StringValidationUtil.isValidRequiredNumber [self value min max]
  (if (or (or (self:isEmpty value) (< (length value) min)) (> (length value) max))
    (do
      false)
    (do
      (if (not (pick-values 1 (self:isNumber value)))
        (do
          false)
        (do
          true)))))
(fn StringValidationUtil.isValidNotRequired [self value min max]
  (var jf_ret_25 false)
  (var jf_val_25 nil)
  (if (> (length value) 0)
    (do
      (if (or (< (length value) min) (> (length value) max))
        (do
          (set jf_ret_25 true) (set jf_val_25 false)))))
  (if jf_ret_25 jf_val_25
    (do
    true)))
(fn StringValidationUtil.isValidNotRequiredNumber [self value min max]
  (var jf_ret_26 false)
  (var jf_val_26 nil)
  (if (> (length value) 0)
    (do
      (if (or (or (rawequal (self.tsUtil_pStringValidationUtil:compareTo value self.stringUtil_pStringValidationUtil.NULL_STRING) 0) (< (length value) min)) (> (length value) max))
        (do
          (set jf_ret_26 true) (set jf_val_26 false)))
      (when (not jf_ret_26)
        (if (not (pick-values 1 (self:isNumber value)))
          (do
            (set jf_ret_26 true) (set jf_val_26 false))))))
  (if jf_ret_26 jf_val_26
    (do
    true)))
(fn StringValidationUtil.isEmpty [self string_]
  (if (and (not (rawequal (self.tsUtil_pStringValidationUtil:compareTo string_ self.stringUtil_pStringValidationUtil.NULL_STRING) 0)) (not (rawequal (self.tsUtil_pStringValidationUtil:compareTo string_ self.stringUtil_pStringValidationUtil.EMPTY_STRING) 0)))
    (do
      false)
    (do
      true)))
(set StringValidationUtil.instance_f (StringValidationUtil.new))
StringValidationUtil

