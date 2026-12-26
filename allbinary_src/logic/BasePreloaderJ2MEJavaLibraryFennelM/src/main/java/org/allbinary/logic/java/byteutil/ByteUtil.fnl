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
;; package org.allbinary.logic.java.byteutil
(var ByteUtil {})
(tset package.loaded "org.allbinary.logic.java.byteutil.ByteUtil" ByteUtil)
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
(set ByteUtil.__index ByteUtil)
(set ByteUtil.className "ByteUtil")
(set ByteUtil.javaClassName "org.allbinary.logic.java.byteutil.ByteUtil")
(fn ByteUtil.getInstance []
  ByteUtil.instance_f)
(fn ByteUtil._jinit [self]
  self)
(fn ByteUtil.new [...]
  (var self (setmetatable {} ByteUtil))
  (ByteUtil._jinit self ...)
  self)
(fn ByteUtil.xor [self array mask]
  (var bytes (java_typed_array "B" (java_new_array 0 (or array.n (length array)))))
  (var size (or array.n (length array)))
  (var index 0)
  (var currentByte 0)
  (while (< index size)
    (set currentByte (. array (+ index 1)))
    (tset bytes (+ index 1) (- (band (+ (bxor currentByte mask) 0x80) 0xFF) 0x80))
    (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  bytes)
(fn ByteUtil.not_ [self array]
  (var bytes (java_typed_array "B" (java_new_array 0 (or array.n (length array)))))
  (var size (or array.n (length array)))
  (var index 0)
  (while (< index size)
    (tset bytes (+ index 1) (- (band (+ (bnot (. array (+ index 1))) 0x80) 0xFF) 0x80))
    (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  bytes)
(fn ByteUtil.xorByte [self array index]
  (var mask 0)
  (if (rawequal index 0)
    (do
      (set mask 1)))
  (if (rawequal index 1)
    (do
      (set mask 2)))
  (if (rawequal index 2)
    (do
      (set mask 4)))
  (if (rawequal index 3)
    (do
      (set mask 8)))
  (if (rawequal index 4)
    (do
      (set mask 16)))
  (if (rawequal index 5)
    (do
      (set mask 32)))
  (if (rawequal index 6)
    (do
      (set mask 64)))
  (if (rawequal index 7)
    (do
      (set mask (- (band (+ (- 127) 0x80) 0xFF) 0x80))))
  (self:xor array mask))
(fn ByteUtil.compare [self newByteArray oldByteArray]
  (var jf_ret_27 false)
  (var jf_val_27 nil)
  (if (not (rawequal (or newByteArray.n (length newByteArray)) (or oldByteArray.n (length oldByteArray))))
    (do
      false)
    (do
      (var size (or newByteArray.n (length newByteArray)))
      (for [index 0 (- size 1) &until jf_ret_27]
        (if (not (rawequal (. newByteArray (+ index 1)) (. oldByteArray (+ index 1))))
          (do
            (set jf_ret_27 true) (set jf_val_27 false))))
      (if jf_ret_27 jf_val_27
        (do
        true)))))
(fn ByteUtil.compareWithStats [self newByteArray newSize oldByteArray stats]
  (var jf_ret_29 false)
  (var jf_val_29 nil)
  (if (not (rawequal newSize (or oldByteArray.n (length oldByteArray))))
    (do
      (tset stats 1 (- 1))
      (tset stats 3 newSize)
      (tset stats 4 (or oldByteArray.n (length oldByteArray)))
      false)
    (do
      (tset stats 1 newSize)
      (tset stats 2 0)
      (var size newSize)
      (for [index 0 (- size 1) &until jf_ret_29]
        (if (not (rawequal (. newByteArray (+ index 1)) (. oldByteArray (+ index 1))))
          (do
            (set jf_ret_29 true) (set jf_val_29 false)))
        (when (not jf_ret_29)
          (tset stats 2 (- (band (+ (+ (. stats 2) 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
      (if jf_ret_29 jf_val_29
        (do
        true)))))
(set ByteUtil.instance_f (ByteUtil.new))
ByteUtil

