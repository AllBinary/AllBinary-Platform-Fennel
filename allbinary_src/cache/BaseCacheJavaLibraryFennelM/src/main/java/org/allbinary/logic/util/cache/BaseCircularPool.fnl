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
;; package org.allbinary.logic.util.cache
(var BaseCircularPool {})
(tset package.loaded "org.allbinary.logic.util.cache.BaseCircularPool" BaseCircularPool)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var CircularIndexUtil (java_lazy "org.allbinary.util.CircularIndexUtil"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
(var AllBinaryObjectFactoryInterface (java_lazy "org.allbinary.logic.util.cache.AllBinaryObjectFactoryInterface"))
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
(set BaseCircularPool.__index BaseCircularPool)
(set BaseCircularPool.className "BaseCircularPool")
(set BaseCircularPool.javaClassName "org.allbinary.logic.util.cache.BaseCircularPool")
(fn BaseCircularPool._init_fields [self]
  (set self.circularIndexUtil CircularIndexUtil.NULL_CIRCULAR_INDEX_UTIL)
  (set self.OBJECT_ARRAY (. (NullUtil.getInstance) "NULL_OBJECT_ARRAY")))
(fn BaseCircularPool._jinit [self]
  (BaseCircularPool._init_fields self)
  self)
(fn BaseCircularPool.new []
  (BaseCircularPool._jinit (setmetatable {} BaseCircularPool)))
(fn BaseCircularPool.getNextInstance [self]
  (var anyType (. self.OBJECT_ARRAY (+ (self.circularIndexUtil:getIndex) 1)))
  (self.circularIndexUtil:next)
  anyType)
(fn BaseCircularPool.init [self allBinaryObjectFactoryInterface]
  (self.circularIndexUtil:setIndex 0)
  (var size (self.circularIndexUtil:getSize))
  (for [index 0 (- size 1)]
    (tset self.OBJECT_ARRAY (+ index 1) (allBinaryObjectFactoryInterface:getInstance))))
(fn BaseCircularPool.getInstance [self index]
  (. self.OBJECT_ARRAY (+ index 1)))
BaseCircularPool

