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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ByteUtil {})
(tset package.loaded "org.allbinary.logic.java.byteutil.ByteUtil" ByteUtil)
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
    (tset bytes (+ index 1) (bxor currentByte mask))
    (set index (+ index 1)))
  bytes)
(fn ByteUtil.not_ [self array]
  (var bytes (java_typed_array "B" (java_new_array 0 (or array.n (length array)))))
  (var size (or array.n (length array)))
  (var index 0)
  (while (< index size)
    (tset bytes (+ index 1) (bnot (. array (+ index 1))))
    (set index (+ index 1)))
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
      (set mask (- 127))))
  (self:xor array mask))
(fn ByteUtil.compare [self newByteArray oldByteArray]
  (var jf_ret_19 false)
  (var jf_val_19 nil)
  (if (not (rawequal (or newByteArray.n (length newByteArray)) (or oldByteArray.n (length oldByteArray))))
    (do
      false)
    (do
      (var size (or newByteArray.n (length newByteArray)))
      (for [index 0 (- size 1) &until jf_ret_19]
        (if (not (rawequal (. newByteArray (+ index 1)) (. oldByteArray (+ index 1))))
          (do
            (set jf_ret_19 true) (set jf_val_19 false))))
      (if jf_ret_19 jf_val_19
        (do
        true)))))
(fn ByteUtil.compareWithStats [self newByteArray newSize oldByteArray stats]
  (var jf_ret_21 false)
  (var jf_val_21 nil)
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
      (for [index 0 (- size 1) &until jf_ret_21]
        (if (not (rawequal (. newByteArray (+ index 1)) (. oldByteArray (+ index 1))))
          (do
            (set jf_ret_21 true) (set jf_val_21 false)))
        (when (not jf_ret_21)
          (tset stats 2 (+ (. stats 2) 1))))
      (if jf_ret_21 jf_val_21
        (do
        true)))))
(set ByteUtil.instance_f (ByteUtil.new))
ByteUtil

