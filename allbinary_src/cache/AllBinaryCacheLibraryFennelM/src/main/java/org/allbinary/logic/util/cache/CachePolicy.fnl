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
(var CachePolicy {})
(tset package.loaded "org.allbinary.logic.util.cache.CachePolicy" CachePolicy)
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
(set CachePolicy.__index CachePolicy)
(set CachePolicy.className "CachePolicy")
(set CachePolicy.javaClassName "org.allbinary.logic.util.cache.CachePolicy")
(fn CachePolicy._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.maxTime nil)
    (do
      (set self.maxTime 0)))
  (if (= self.maxSize nil)
    (do
      (set self.maxSize 0))))
(fn CachePolicy._jinit [self name maxTime maxSize]
  (CachePolicy._init_fields self)
  (set self.name_f name)
  (self:setMaxTime maxTime)
  (self:setMaxSize maxSize)
  self)
(fn CachePolicy.new [...]
  (var self (setmetatable {} CachePolicy))
  (CachePolicy._jinit self ...)
  self)
(fn CachePolicy.getMaxTime [self]
  self.maxTime)
(fn CachePolicy.setMaxTime [self maxTime]
  (set self.maxTime maxTime))
(fn CachePolicy.getMaxSize [self]
  self.maxSize)
(fn CachePolicy.setMaxSize [self maxSize]
  (set self.maxSize maxSize))
(fn CachePolicy.getName [self]
  self.name_f)
CachePolicy

