;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2026 AllBinary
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
(var VectorUtil {})
(tset package.loaded "org.allbinary.logic.VectorUtil" VectorUtil)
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
(var Vector (java_lazy "java.util.Vector"))
(var JsType (java_lazy "jsinterop.annotations.JsType"))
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
(set VectorUtil.__index VectorUtil)
(set VectorUtil.className "VectorUtil")
(set VectorUtil.javaClassName "org.allbinary.logic.VectorUtil")
(fn VectorUtil._jinit [self]
  self)
(fn VectorUtil.new []
  (VectorUtil._jinit (setmetatable {} VectorUtil)))
(fn VectorUtil.getInstance []
  VectorUtil.instance_f)
(fn VectorUtil.getSize [self anyType]
  (var vector anyType)
  (vector:size))
(fn VectorUtil.elementAt [self anyType index]
  (var vector anyType)
  (vector:elementAt index))
(set VectorUtil.instance_f (VectorUtil.new))
VectorUtil

