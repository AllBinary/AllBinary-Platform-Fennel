;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2007 AllBinary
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
(var CacheType {})
(tset package.loaded "org.allbinary.logic.util.cache.CacheType" CacheType)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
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
(set CacheType.__index CacheType)
(set CacheType.className "CacheType")
(set CacheType.javaClassName "org.allbinary.logic.util.cache.CacheType")
(fn CacheType._init_fields [self]
  (if (= self.vendor nil)
    (do
      (set self.vendor nil)))
  (if (= self.type nil)
    (do
      (set self.type nil))))
(fn CacheType._jinit [self vendor type]
  (CacheType._init_fields self)
  (set self.vendor vendor)
  (set self.type type)
  self)
(fn CacheType.new [...]
  (var self (setmetatable {} CacheType))
  (CacheType._jinit self ...)
  self)
(fn CacheType.getVendor [self]
  self.vendor)
(fn CacheType.getType [self]
  self.type)
(fn CacheType.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "CacheType: Vendor: ")
  (stringBuffer:append (self:getVendor))
  (stringBuffer:append " Type: ")
  (stringBuffer:append (self:getType))
  (tostring stringBuffer))
(do
  (set CacheType.__tostring (fn [self]
      (self:toString))))
CacheType

