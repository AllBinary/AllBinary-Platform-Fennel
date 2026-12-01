;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.logic
(var NullUtil {})
(tset package.loaded "org.allbinary.logic.NullUtil" NullUtil)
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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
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
(set NullUtil.__index NullUtil)
(set NullUtil.className "NullUtil")
(set NullUtil.javaClassName "org.allbinary.logic.NullUtil")
(fn NullUtil._init_fields [self]
  (set self.NULL_OBJECT {})
  (set self.NULL_CLASS (getmetatable self.NULL_OBJECT))
  (set self.NULL_OBJECT_ARRAY (java_new_array nil 0))
  (set self.NULL_CHAR_ARRAY (java_new_array "\0" 0))
  (set self.NULL_BYTE_ARRAY (java_typed_array "B" (java_new_array 0 0)))
  (set self.NULL_SHORT_ARRAY_ARRAY (java_new_array 0 0 0))
  (set self.NULL_INT_ARRAY (java_typed_array "I" (java_new_array 0 0)))
  (set self.NULL_INT_ARRAY_ARRAY (java_new_array 0 0 0))
  (set self.NULL_INT_ARRAY_ARRAY_ARRAY (java_new_array 0 0 0 0))
  (set self.NULL_FLOAT_ARRAY (java_typed_array "F" (java_new_array 0.0 0))))
(fn NullUtil._jinit [self]
  (NullUtil._init_fields self)
  self)
(fn NullUtil.new []
  (NullUtil._jinit (setmetatable {} NullUtil)))
(fn NullUtil.getInstance []
  NullUtil.instance_f)
(set NullUtil.instance_f (NullUtil.new))
NullUtil

