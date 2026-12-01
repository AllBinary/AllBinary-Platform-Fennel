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
(var StringUtil {})
(tset package.loaded "org.allbinary.logic.string.StringUtil" StringUtil)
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
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsConstructor (java_lazy "jsinterop.annotations.JsConstructor"))
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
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
(set StringUtil.__index StringUtil)
(set StringUtil.className "StringUtil")
(set StringUtil.javaClassName "org.allbinary.logic.string.StringUtil")
(fn StringUtil._init_fields [self]
  (set self.INIT_STRING (tostring ""))
  (set self.NULL_STRING "null")
  (set self.EMPTY_STRING "")
  (set self.ONE_EMPTY_STRING_ARRAY [self.EMPTY_STRING])
  (set self.ONE_EMPTY_STRING_ARRAY_OF_ARRAYS (java_new_array nil 0 0))
  (set self.stringArray (java_new_array nil 0)))
(fn StringUtil.getInstance []
  StringUtil.instance_f)
(fn StringUtil._jinit [self]
  (StringUtil._init_fields self)
  self)
(fn StringUtil.new [...]
  (var self (setmetatable {} StringUtil))
  (StringUtil._jinit self ...)
  self)
(fn StringUtil.getNonNull [self string_]
  string_)
(fn StringUtil.getArrayInstance [self]
  self.stringArray)
(fn StringUtil.count [self string_ aChar]
  (var count 0)
  (var size (length string_))
  (for [index 0 (- size 1)]
    (if (rawequal (string.sub string_ (+ index 1) (+ index 1)) aChar)
      (do
        (set count (+ count 1)))))
  count)
(fn StringUtil.toString [self anyType]
  (if (not (rawequal anyType nil))
    (do
      (tostring anyType))
    (do
      self.NULL_STRING)))
(set StringUtil.instance_f (StringUtil.new))
StringUtil

