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
;; package org.allbinary.graphics.color
(var SmallBasicColorCacheFactory {})
(tset package.loaded "org.allbinary.graphics.color.SmallBasicColorCacheFactory" SmallBasicColorCacheFactory)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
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
(set SmallBasicColorCacheFactory.__index SmallBasicColorCacheFactory)
(set SmallBasicColorCacheFactory.className "SmallBasicColorCacheFactory")
(set SmallBasicColorCacheFactory.javaClassName "org.allbinary.graphics.color.SmallBasicColorCacheFactory")
(fn SmallBasicColorCacheFactory._init_fields [self]
  (set self.SIZE_pSmallBasicColorCacheFactory 255)
  (set self.INDEX_TO_COLOR_pSmallBasicColorCacheFactory (java_typed_array "I" (java_new_array 0 self.SIZE_pSmallBasicColorCacheFactory)))
  (set self.BASIC_COLOR_ARRAY_pSmallBasicColorCacheFactory (java_new_array nil self.SIZE_pSmallBasicColorCacheFactory))
  (set self.colorIndex_pSmallBasicColorCacheFactory 0))
(fn SmallBasicColorCacheFactory.getInstance []
  SmallBasicColorCacheFactory.instance_f)
(fn SmallBasicColorCacheFactory._jinit [self]
  (SmallBasicColorCacheFactory._init_fields self)
  self)
(fn SmallBasicColorCacheFactory.new [...]
  (var self (setmetatable {} SmallBasicColorCacheFactory))
  (SmallBasicColorCacheFactory._jinit self ...)
  self)
(fn SmallBasicColorCacheFactory.add [self basicDefaultColor]
  (tset self.BASIC_COLOR_ARRAY_pSmallBasicColorCacheFactory (+ self.colorIndex_pSmallBasicColorCacheFactory 1) basicDefaultColor)
  (tset self.INDEX_TO_COLOR_pSmallBasicColorCacheFactory (+ self.colorIndex_pSmallBasicColorCacheFactory 1) ((. (require "allbinary_java") "number_value") basicDefaultColor "intValue"))
  (set self.colorIndex_pSmallBasicColorCacheFactory (- (band (+ (+ self.colorIndex_pSmallBasicColorCacheFactory 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
(fn SmallBasicColorCacheFactory.getAndOrCreate [self colorAsInt]
  (var jf_ret_24 false)
  (var jf_val_24 nil)
  (var basicColor nil)
  (for [index 0 (- self.SIZE_pSmallBasicColorCacheFactory 1) &until jf_ret_24]
    (if (rawequal (. self.INDEX_TO_COLOR_pSmallBasicColorCacheFactory (+ index 1)) colorAsInt)
      (do
        (set jf_ret_24 true) (set jf_val_24 (. self.BASIC_COLOR_ARRAY_pSmallBasicColorCacheFactory (+ index 1))))))
  (if jf_ret_24 jf_val_24
    (do
    (var ALPHA_MASK (- 0xFF000000 0x100000000))
    (set basicColor (: (BasicColorFactory.getInstance) "createInstanceAN" (band colorAsInt ALPHA_MASK) (band colorAsInt 0x00FFFFFF) (. (StringUtil.getInstance) "EMPTY_STRING")))
    (self:add basicColor)
    basicColor)))
(set SmallBasicColorCacheFactory.instance_f (SmallBasicColorCacheFactory.new))
SmallBasicColorCacheFactory

