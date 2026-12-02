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
;; package org.allbinary.util
(var CircularIndexUtil {})
(tset package.loaded "org.allbinary.util.CircularIndexUtil" CircularIndexUtil)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var JsMethod (java_lazy "jsinterop.annotations.JsMethod"))
(var JsConstructor (java_lazy "jsinterop.annotations.JsConstructor"))
(var JsProperty (java_lazy "jsinterop.annotations.JsProperty"))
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
(set CircularIndexUtil.__index CircularIndexUtil)
(set CircularIndexUtil.className "CircularIndexUtil")
(set CircularIndexUtil.javaClassName "org.allbinary.util.CircularIndexUtil")
(fn CircularIndexUtil._init_fields [self]
  (set self.index 0)
  (set self.lastIndex 0)
  (set self.size_f 0))
(fn CircularIndexUtil._jinit [self index size]
  (CircularIndexUtil._init_fields self)
  (self:setSize size)
  (self:setIndex index)
  self)
(fn CircularIndexUtil.new [...]
  (var self (setmetatable {} CircularIndexUtil))
  (CircularIndexUtil._jinit self ...)
  self)
(fn CircularIndexUtil.next [self]
  (if (>= self.index self.lastIndex)
    (do
      (set self.index 0))
    (do
      (set self.index (+ self.index 1))))
  self.index)
(fn CircularIndexUtil.previous [self]
  (if (< self.index 1)
    (do
      (set self.index self.lastIndex))
    (do
      (set self.index (- self.index 1))))
  self.index)
(fn CircularIndexUtil.setIndex [self index]
  (if (> index self.lastIndex)
    (do
      (values))
    (do
      (set self.index index))))
(fn CircularIndexUtil.getIndex [self]
  self.index)
(fn CircularIndexUtil.createInstance [max]
  (CircularIndexUtil.new 0 max))
(fn CircularIndexUtil.createInstanceAt [index max]
  (CircularIndexUtil.new index max))
(fn CircularIndexUtil.setSize [self size]
  (set self.size_f size)
  (set self.lastIndex (- size 1))
  (set self.index 0))
(fn CircularIndexUtil.getSize [self]
  self.size_f)
(fn CircularIndexUtil.toString [self]
  (tostring (: (: (: (: (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "INDEX_LABEL")) "appendint" self.index) "append" "lastIndex: ") "appendint" self.lastIndex) "append" "size: ") "appendint" self.size_f)))
(do
  (set CircularIndexUtil.__tostring (fn [self]
      (self:toString))))
(set CircularIndexUtil.NULL_CIRCULAR_INDEX_UTIL (CircularIndexUtil.new 0 0))
CircularIndexUtil

