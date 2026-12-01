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
;; package org.allbinary.media.image.cache
(var BufferedImagePoolSingleton {})
(tset package.loaded "org.allbinary.media.image.cache.BufferedImagePoolSingleton" BufferedImagePoolSingleton)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CachePolicyFactory (java_lazy "org.allbinary.logic.util.cache.CachePolicyFactory"))
(var PoolInterface (java_lazy "org.allbinary.logic.util.cache.PoolInterface"))
(var PoolInterfaceFactory (java_lazy "org.allbinary.logic.util.cache.PoolInterfaceFactory"))
(var PoolTypeFactory (java_lazy "org.allbinary.logic.util.cache.PoolTypeFactory"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BufferedImageCacheableFactory (java_lazy "org.allbinary.media.image.cache.BufferedImageCacheableFactory"))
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
(set BufferedImagePoolSingleton.__index BufferedImagePoolSingleton)
(set BufferedImagePoolSingleton.className "BufferedImagePoolSingleton")
(set BufferedImagePoolSingleton.javaClassName "org.allbinary.media.image.cache.BufferedImagePoolSingleton")
(fn BufferedImagePoolSingleton._jinit [self]
  self)
(fn BufferedImagePoolSingleton.new [...]
  (var self (setmetatable {} BufferedImagePoolSingleton))
  (BufferedImagePoolSingleton._jinit self ...)
  self)
(fn BufferedImagePoolSingleton.getInstance []
  BufferedImagePoolSingleton.poolInterface)
(set BufferedImagePoolSingleton.poolInterface nil)
(do
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (var STATIC_BLOCK "Static Block")
  (var instance "BufferedImagePoolSingleton")
  (var (try_ok try_error try_value) (pcall (fn []
      (logUtil:putF commonStrings.START instance STATIC_BLOCK)
      (set BufferedImagePoolSingleton.poolInterface (PoolInterfaceFactory.getInstance (BufferedImageCacheableFactory.new) (. (PoolTypeFactory.getInstance) "VECTOR_POOL") (. (CachePolicyFactory.getInstance) "MAX_TIME_THOUSAND_MAX")))
      (logUtil:putF commonStrings.END instance STATIC_BLOCK)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (logUtil:put commonStrings.EXCEPTION instance STATIC_BLOCK e))))
BufferedImagePoolSingleton

