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
(var CachePolicyFactory {})
(tset package.loaded "org.allbinary.logic.util.cache.CachePolicyFactory" CachePolicyFactory)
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
(var CachePolicy (java_lazy "org.allbinary.logic.util.cache.CachePolicy"))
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
(set CachePolicyFactory.__index CachePolicyFactory)
(set CachePolicyFactory.className "CachePolicyFactory")
(set CachePolicyFactory.javaClassName "org.allbinary.logic.util.cache.CachePolicyFactory")
(fn CachePolicyFactory._init_fields [self]
  (set self.NAME "lru")
  (set self.MAX_TIME_THOUSAND_MAX (CachePolicy.new self.NAME (. (require "java.lang.Long") "MAX_VALUE") 1000))
  (set self.THIRTY_MINUTES_TEN_THOUSAND_MAX (CachePolicy.new self.NAME (* (* 1000 60) 30) 10000))
  (set self.THIRTY_MINUTES_FIFTY_THOUSAND_MAX (CachePolicy.new self.NAME (* (* 1000 60) 30) 100000))
  (set self.ONE_MINUTE_FIVE_MAX (CachePolicy.new self.NAME (* (* 1000 60) 1) 5))
  (set self.ONE_MINUTE_TEN_MAX (CachePolicy.new self.NAME (* (* 1000 60) 1) 10))
  (set self.ONE_MINUTE_ONE_HUNDRED_MAX (CachePolicy.new self.NAME (* (* 1000 60) 1) 100)))
(fn CachePolicyFactory._jinit [self]
  (CachePolicyFactory._init_fields self)
  self)
(fn CachePolicyFactory.new []
  (CachePolicyFactory._jinit (setmetatable {} CachePolicyFactory)))
(fn CachePolicyFactory.getInstance []
  CachePolicyFactory.instance_f)
(set CachePolicyFactory.instance_f (CachePolicyFactory.new))
CachePolicyFactory

