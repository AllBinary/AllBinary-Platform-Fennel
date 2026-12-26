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
(var SmallLongFactory {})
(tset package.loaded "org.allbinary.logic.math.SmallLongFactory" SmallLongFactory)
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
(set SmallLongFactory.__index SmallLongFactory)
(set SmallLongFactory.className "SmallLongFactory")
(set SmallLongFactory.javaClassName "org.allbinary.logic.math.SmallLongFactory")
(fn SmallLongFactory._init_fields [self]
  (set self.NEGATIVE_MAX 500)
  (set self.POSITIVE_MAX 0x2D1)
  (set self.INTEGER_ARRAY_pSmallLongFactory (java_new_array nil (- (band (+ (+ self.NEGATIVE_MAX self.POSITIVE_MAX) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set self.STRING_ARRAY_pSmallLongFactory (java_new_array nil (- (band (+ (+ self.NEGATIVE_MAX self.POSITIVE_MAX) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set self.MIN 0)
  (set self.lastMin 0)
  (set self.lastNegativeMin 0))
(fn SmallLongFactory.getInstance []
  SmallLongFactory.instance_f)
(fn SmallLongFactory.initWithRange [self value negativeValue]
  (for [index (- (band (+ (- value 1) 0x80000000) 0xFFFFFFFF) 0x80000000) self.lastMin (- 1)]
    (tset self.INTEGER_ARRAY_pSmallLongFactory (+ (+ index self.NEGATIVE_MAX) 1) index))
  (for [index (- (band (+ (- negativeValue 1) 0x80000000) 0xFFFFFFFF) 0x80000000) self.lastNegativeMin (- 1)]
    (tset self.INTEGER_ARRAY_pSmallLongFactory (+ index 1) (- (band (+ (- index) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (if (< self.lastMin value)
    (do
      (set self.lastMin value)
      (set self.MIN value)))
  (if (< self.lastNegativeMin negativeValue)
    (do
      (set self.lastNegativeMin negativeValue))))
(fn SmallLongFactory.init [self]
  (if (rawequal (. self.INTEGER_ARRAY_pSmallLongFactory 1) nil)
    (do
      (if (or (< self.lastMin self.POSITIVE_MAX) (< self.lastNegativeMin self.NEGATIVE_MAX))
        (do
          (for [index (- (band (+ (- self.POSITIVE_MAX 1) 0x80000000) 0xFFFFFFFF) 0x80000000) self.lastMin (- 1)]
            (tset self.INTEGER_ARRAY_pSmallLongFactory (+ (+ index self.NEGATIVE_MAX) 1) index))
          (for [index (- (band (+ (- self.NEGATIVE_MAX 1) 0x80000000) 0xFFFFFFFF) 0x80000000) self.lastNegativeMin (- 1)]
            (tset self.INTEGER_ARRAY_pSmallLongFactory (+ index 1) (- (band (+ (- index) 0x80000000) 0xFFFFFFFF) 0x80000000)))
          (set self.lastMin self.POSITIVE_MAX)
          (set self.lastNegativeMin self.NEGATIVE_MAX))))))
(fn SmallLongFactory._jinit [self]
  (SmallLongFactory._init_fields self)
  self)
(fn SmallLongFactory.new [...]
  (var self (setmetatable {} SmallLongFactory))
  (SmallLongFactory._jinit self ...)
  self)
(fn SmallLongFactory.getInstanceNoThrow [self index]
  (if (> (+ index self.NEGATIVE_MAX) (- (or self.INTEGER_ARRAY_pSmallLongFactory.n (length self.INTEGER_ARRAY_pSmallLongFactory)) 1))
    (do
      (. self.INTEGER_ARRAY_pSmallLongFactory (+ (+ (- 1) self.NEGATIVE_MAX) 1)))
    (do
      (. self.INTEGER_ARRAY_pSmallLongFactory (+ (+ (- (band (+ index 0x80000000) 0xFFFFFFFF) 0x80000000) self.NEGATIVE_MAX) 1)))))
(fn SmallLongFactory.getString [self index]
  (var i (- (band (+ (+ index self.NEGATIVE_MAX) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (rawequal (. self.STRING_ARRAY_pSmallLongFactory (+ i 1)) nil)
    (do
      (tset self.STRING_ARRAY_pSmallLongFactory (+ i 1) ((. (require "allbinary_java") "to_string") (. self.INTEGER_ARRAY_pSmallLongFactory (+ i 1))))))
  (. self.STRING_ARRAY_pSmallLongFactory (+ i 1)))
(set SmallLongFactory.instance_f (SmallLongFactory.new))
SmallLongFactory

