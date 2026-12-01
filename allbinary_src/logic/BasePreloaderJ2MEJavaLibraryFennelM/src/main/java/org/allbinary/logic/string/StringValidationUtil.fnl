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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var StringValidationUtil {})
(tset package.loaded "org.allbinary.logic.string.StringValidationUtil" StringValidationUtil)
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
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set StringValidationUtil.__index StringValidationUtil)
(set StringValidationUtil.className "StringValidationUtil")
(set StringValidationUtil.javaClassName "org.allbinary.logic.string.StringValidationUtil")
(fn StringValidationUtil._init_fields [self]
  (set self.stringUtil (StringUtil.getInstance))
  (set self.tsUtil (TsUtil.getInstance)))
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
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var numberOfDecimalPoints 0)
  (for [index 0 (- (length value) 1) &until jf_ret_13]
    (var digit (string.sub value (+ index 1) (+ index 1)))
    (if (and (not (pick-values 1 (self:isNumberFromChar digit))) (not (rawequal digit ".")))
      (do
        (set jf_ret_13 true) (set jf_val_13 false)))
    (when (not jf_ret_13)
      (if (rawequal digit ".")
        (do
          (set numberOfDecimalPoints (+ numberOfDecimalPoints 1))
          (if (> numberOfDecimalPoints 1)
            (do
              (set jf_ret_13 true) (set jf_val_13 false)))))))
  (if jf_ret_13 jf_val_13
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
  (var jf_ret_18 false)
  (var jf_val_18 nil)
  (if (> (length value) 0)
    (do
      (if (or (< (length value) min) (> (length value) max))
        (do
          (set jf_ret_18 true) (set jf_val_18 false)))))
  (if jf_ret_18 jf_val_18
    (do
    true)))
(fn StringValidationUtil.isValidNotRequiredNumber [self value min max]
  (var jf_ret_19 false)
  (var jf_val_19 nil)
  (if (> (length value) 0)
    (do
      (if (or (or (rawequal (self.tsUtil:compareTo value self.stringUtil.NULL_STRING) 0) (< (length value) min)) (> (length value) max))
        (do
          (set jf_ret_19 true) (set jf_val_19 false)))
      (when (not jf_ret_19)
        (if (not (pick-values 1 (self:isNumber value)))
          (do
            (set jf_ret_19 true) (set jf_val_19 false))))))
  (if jf_ret_19 jf_val_19
    (do
    true)))
(fn StringValidationUtil.isEmpty [self string_]
  (if (and (not (rawequal (self.tsUtil:compareTo string_ self.stringUtil.NULL_STRING) 0)) (not (rawequal (self.tsUtil:compareTo string_ self.stringUtil.EMPTY_STRING) 0)))
    (do
      false)
    (do
      true)))
(set StringValidationUtil.instance_f (StringValidationUtil.new))
StringValidationUtil

