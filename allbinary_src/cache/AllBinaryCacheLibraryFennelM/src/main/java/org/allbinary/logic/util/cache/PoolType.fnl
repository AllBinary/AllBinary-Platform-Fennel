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
(var PoolType {})
(tset package.loaded "org.allbinary.logic.util.cache.PoolType" PoolType)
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
(var CacheType (java_lazy "org.allbinary.logic.util.cache.CacheType"))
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
(set PoolType.__index PoolType)
(set PoolType.className "PoolType")
(set PoolType.javaClassName "org.allbinary.logic.util.cache.PoolType")
(fn PoolType._init_fields [self]
  (if (= self.cacheType nil)
    (do
      (set self.cacheType nil))))
(fn PoolType._jinit [self cacheType]
  (PoolType._init_fields self)
  (set self.cacheType cacheType)
  self)
(fn PoolType.new [...]
  (var self (setmetatable {} PoolType))
  (PoolType._jinit self ...)
  self)
(fn PoolType.getCacheType [self]
  self.cacheType)
(fn PoolType.toString [self]
  (var POOL_TYPE "PoolType: ")
  (.. ((. (require "allbinary_java") "to_string") POOL_TYPE) ((. (require "allbinary_java") "to_string") (tostring (self:getCacheType)))))
(do
  (set PoolType.__tostring (fn [self]
      (self:toString))))
PoolType

