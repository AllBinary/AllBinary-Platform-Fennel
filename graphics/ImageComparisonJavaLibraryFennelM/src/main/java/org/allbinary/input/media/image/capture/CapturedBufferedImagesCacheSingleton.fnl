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
;; package org.allbinary.input.media.image.capture
(var CapturedBufferedImagesCacheSingleton {})
(tset package.loaded "org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton" CapturedBufferedImagesCacheSingleton)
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
(var AutomaticCacheInterface (java_lazy "org.allbinary.logic.util.cache.AutomaticCacheInterface"))
(var CacheInterface (java_lazy "org.allbinary.logic.util.cache.CacheInterface"))
(var CacheInterfaceFactory (java_lazy "org.allbinary.logic.util.cache.CacheInterfaceFactory"))
(var CachePolicyFactory (java_lazy "org.allbinary.logic.util.cache.CachePolicyFactory"))
(var CacheTypeFactory (java_lazy "org.allbinary.logic.util.cache.CacheTypeFactory"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set CapturedBufferedImagesCacheSingleton.__index CapturedBufferedImagesCacheSingleton)
(set CapturedBufferedImagesCacheSingleton.className "CapturedBufferedImagesCacheSingleton")
(set CapturedBufferedImagesCacheSingleton.javaClassName "org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton")
(fn CapturedBufferedImagesCacheSingleton._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn CapturedBufferedImagesCacheSingleton._jinit [self]
  (CapturedBufferedImagesCacheSingleton._init_fields self)
  self)
(fn CapturedBufferedImagesCacheSingleton.new [...]
  (var self (setmetatable {} CapturedBufferedImagesCacheSingleton))
  (CapturedBufferedImagesCacheSingleton._jinit self ...)
  self)
(fn CapturedBufferedImagesCacheSingleton.getInstance []
  CapturedBufferedImagesCacheSingleton.cacheInterface)
(set CapturedBufferedImagesCacheSingleton.cacheInterface nil)
(do
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (var STATIC_BLOCK "Static Block")
  (var instance "CapturedBufferedImagesCacheSingleton")
  (var (try_ok try_error try_value) (pcall (fn []
      (logUtil:putF commonStrings.START instance STATIC_BLOCK)
      (set CapturedBufferedImagesCacheSingleton.cacheInterface (CacheInterfaceFactory.getInstance (. (CacheTypeFactory.getInstance) "SET") (. (CachePolicyFactory.getInstance) "ONE_MINUTE_FIVE_MAX")))
      (logUtil:putF commonStrings.END instance STATIC_BLOCK)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (logUtil:put commonStrings.EXCEPTION instance STATIC_BLOCK e))))
CapturedBufferedImagesCacheSingleton

